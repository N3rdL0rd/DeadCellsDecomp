// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetAudio;
import libs.data.SoundType;

class Indulgence extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Indulgence);

    public var nbExecute: Int;
    public var target: Entity;

    public function new(o: Entity, i: tool.InventItem) {
        this.nbExecute = 1;
        super(o, i);
        var var8;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam39):
                        var13 = enumParam39;
                    case Active(enumParam40):
                        var13 = enumParam40;
                    case Talisman(enumParam41):
                        var13 = enumParam41;
                    case BagItem(enumParam42):
                        var13 = enumParam42;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam43):
                        var13 = enumParam43;
                    case PreciousLoot(enumParam44):
                        var13 = enumParam44;
                    case Meta(enumParam45):
                        var13 = enumParam45;
                    case Perk(enumParam46):
                        var13 = enumParam46;
                    case Skin(enumParam47):
                        var13 = enumParam47;
                    case Head(enumParam48):
                        var13 = enumParam48;
                    case Aspect(enumParam49):
                        var13 = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        var13 = enumParam50;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var8 = item3._itemData;
        }
        owner2.setAffectS(63, cast(var8.props.duration, Float));
        this.start();
    }

    public function start(): Void {
        var curseCounter2: Int = (cast this.owner : en.Hero).curseCounter;
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var12: String;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam218):
                        var12 = enumParam218;
                    case Active(enumParam219):
                        var12 = enumParam219;
                    case Talisman(enumParam220):
                        var12 = enumParam220;
                    case BagItem(enumParam221):
                        var12 = enumParam221;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam222):
                        var12 = enumParam222;
                    case PreciousLoot(enumParam223):
                        var12 = enumParam223;
                    case Meta(enumParam224):
                        var12 = enumParam224;
                    case Perk(enumParam225):
                        var12 = enumParam225;
                    case Skin(enumParam226):
                        var12 = enumParam226;
                    case Head(enumParam227):
                        var12 = enumParam227;
                    case Aspect(enumParam228):
                        var12 = enumParam228;
                    case BossRushStatueUnlock(enumParam229):
                        var12 = enumParam229;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        var var67: Int = 1 + Std.int(curseCounter2 / cast(var6.props.bonus, Float));
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var20 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam230):
                        var12 = enumParam230;
                    case Active(enumParam231):
                        var12 = enumParam231;
                    case Talisman(enumParam232):
                        var12 = enumParam232;
                    case BagItem(enumParam233):
                        var12 = enumParam233;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam234):
                        var12 = enumParam234;
                    case PreciousLoot(enumParam235):
                        var12 = enumParam235;
                    case Meta(enumParam236):
                        var12 = enumParam236;
                    case Perk(enumParam237):
                        var12 = enumParam237;
                    case Skin(enumParam238):
                        var12 = enumParam238;
                    case Head(enumParam239):
                        var12 = enumParam239;
                    case Aspect(enumParam240):
                        var12 = enumParam240;
                    case BossRushStatueUnlock(enumParam241):
                        var12 = enumParam241;
                }
                item4._itemData = dataItem2.byId.get(var12);
            }
            var20 = item4._itemData;
        }
        var propsLimit: Int = Std.int(cast(var20.props.limit, Float));
        var var22: Int;
        if (var67 < propsLimit) {
            var22 = var67;
        } else {
            var22 = propsLimit;
        }
        this.nbExecute = var22;
        this.target = this.getTarget();
        if (this.target == null) {
            this.fail();
            return;
        }
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var25 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam242):
                        var12 = enumParam242;
                    case Active(enumParam243):
                        var12 = enumParam243;
                    case Talisman(enumParam244):
                        var12 = enumParam244;
                    case BagItem(enumParam245):
                        var12 = enumParam245;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam246):
                        var12 = enumParam246;
                    case PreciousLoot(enumParam247):
                        var12 = enumParam247;
                    case Meta(enumParam248):
                        var12 = enumParam248;
                    case Perk(enumParam249):
                        var12 = enumParam249;
                    case Skin(enumParam250):
                        var12 = enumParam250;
                    case Head(enumParam251):
                        var12 = enumParam251;
                    case Aspect(enumParam252):
                        var12 = enumParam252;
                    case BossRushStatueUnlock(enumParam253):
                        var12 = enumParam253;
                }
                item5._itemData = dataItem3.byId.get(var12);
            }
            var25 = item5._itemData;
        }
        super.setDurationS(cast(var25.props.duration, Float));
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var26 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam254):
                        var12 = enumParam254;
                    case Active(enumParam255):
                        var12 = enumParam255;
                    case Talisman(enumParam256):
                        var12 = enumParam256;
                    case BagItem(enumParam257):
                        var12 = enumParam257;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam258):
                        var12 = enumParam258;
                    case PreciousLoot(enumParam259):
                        var12 = enumParam259;
                    case Meta(enumParam260):
                        var12 = enumParam260;
                    case Perk(enumParam261):
                        var12 = enumParam261;
                    case Skin(enumParam262):
                        var12 = enumParam262;
                    case Head(enumParam263):
                        var12 = enumParam263;
                    case Aspect(enumParam264):
                        var12 = enumParam264;
                    case BossRushStatueUnlock(enumParam265):
                        var12 = enumParam265;
                }
                item6._itemData = dataItem4.byId.get(var12);
            }
            var26 = item6._itemData;
        }
        owner2.lockControlsS(cast(var26.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var30 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam266):
                        var12 = enumParam266;
                    case Active(enumParam267):
                        var12 = enumParam267;
                    case Talisman(enumParam268):
                        var12 = enumParam268;
                    case BagItem(enumParam269):
                        var12 = enumParam269;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam270):
                        var12 = enumParam270;
                    case PreciousLoot(enumParam271):
                        var12 = enumParam271;
                    case Meta(enumParam272):
                        var12 = enumParam272;
                    case Perk(enumParam273):
                        var12 = enumParam273;
                    case Skin(enumParam274):
                        var12 = enumParam274;
                    case Head(enumParam275):
                        var12 = enumParam275;
                    case Aspect(enumParam276):
                        var12 = enumParam276;
                    case BossRushStatueUnlock(enumParam277):
                        var12 = enumParam277;
                }
                item7._itemData = dataItem5.byId.get(var12);
            }
            var30 = item7._itemData;
        }
        var var179: Float = Math.ffloor(cast(var30.props.duration2, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2017460224);
        if (get2 != null && var179 < get2.frames && false) {
        } else {
            if (var179 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var179;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(-2017460224, var179);
                    cd2.fastCheck.set(-2017460224, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (cast this.owner : en.Hero).spr.get_anim().play("AtkIndulgence", null, null);
        this.owner._level.fx.playWeaponFx(this.owner, "fxIndulgence", 1.0, null, null, null);
        var targetMob: en.Mob = (cast this.target : en.Mob);
        targetMob.interruptSkills();
        if (targetMob._infos == null) {
            targetMob._infos = Data.mob.byId.get(targetMob.type);
        }
        if (targetMob._infos.genTags & 1 << 2 == 0 && !Std.is(targetMob, en.mob.AmazonBase)) {
            targetMob.lockAiS(0.3);
        }
    }

    public function execute(): Void {
        if (this.target != null && this.target.life > 0) {
            (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.item.posID);
            this.hitTarget();
            return;
        }
        this.fail();
    }

    public function hitTarget(): Void {
        this.owner._level.fx.indulgenceRay(this.target);
        var owner4: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var13: String;
        if (this.item == null) {
            var7 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam385):
                        var13 = enumParam385;
                    case Active(enumParam386):
                        var13 = enumParam386;
                    case Talisman(enumParam387):
                        var13 = enumParam387;
                    case BagItem(enumParam388):
                        var13 = enumParam388;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam389):
                        var13 = enumParam389;
                    case PreciousLoot(enumParam390):
                        var13 = enumParam390;
                    case Meta(enumParam391):
                        var13 = enumParam391;
                    case Perk(enumParam392):
                        var13 = enumParam392;
                    case Skin(enumParam393):
                        var13 = enumParam393;
                    case Head(enumParam394):
                        var13 = enumParam394;
                    case Aspect(enumParam395):
                        var13 = enumParam395;
                    case BossRushStatueUnlock(enumParam396):
                        var13 = enumParam396;
                }
                item4._itemData = dataItem.byId.get(var13);
            }
            var7 = item4._itemData;
        }
        var propsPower: Dynamic = var7.props.power;
        var var20: Float;
        if (propsPower == null) {
            var20 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var20 = cast(propsPower, Float);
                case TBool:
                    var20 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var26):
                    if (var26 != hl.types.ArrayBase) {
                        if (var26 != String) {
                            var20 = 0.0;
                        } else {
                            var var192: String;
                            if (propsPower == null) {
                                var192 = null;
                            } else {
                                var192 = Std.string(propsPower);
                            }
                            var13 = var192.substr(1, 999);
                            var20 = cast(Std.parseInt("0x" + var13), Int);
                        }
                    } else {
                        var var29: Array<Float>;
                        var29 = propsPower;
                        if (var29.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var96: Float;
                                var96 = var29[0];
                                var var33: Float;
                                if (null == null) {
                                    var33 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var106: Float;
                                    var106 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var106;
                                    var33 = 0.9 + ((Std.int(var106) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var118: Float;
                                var118 = var96 * var33;
                                var var131: Float;
                                if (Type.typeof(var29[0]) == Type.ValueType.TInt) {
                                    var131 = Std.int((var118 > 0.0 ? var118 + 0.5 : (var118 < 0.0 ? var118 - 0.5 : 0.0)));
                                } else {
                                    var131 = var118;
                                }
                                var20 = var131;
                            } else {
                                var20 = var29[0];
                            }
                        } else {
                            if (false) {
                                var20 = (var29[0] + var29[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var149: Float;
                                    var149 = var29[0];
                                    var20 = var149 + Math.random() * (var29[1] - var149);
                                } else {
                                    var var165: Float;
                                    var165 = var29[0];
                                    var var173: Float;
                                    var173 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var173;
                                    var20 = var165 + ((Std.int(var173) & 1073741823) : Int) % 10007 / 10007.0 * (var29[1] - var165);
                                }
                            }
                        }
                    }
                default:
                    var20 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner4, item3, var20);
        a.addTag(14);
        a.addTag(7);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        a.setTag(2, !(owner2.affects[32].length > 0 || owner2.hasWeaponEquipped("EvilSword") || owner2.hasWeaponEquippedInBackpack("EvilSword")));
        tool.atk.AttackUtils.hit(a, this.target);
        var targetCd: tool.Cooldown = this.target.cd;
        var var222: Float = Math.ffloor(this.target.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = targetCd.fastCheck.get(-1962934272);
        if (get2 != null && var222 < get2.frames && false) {
        } else {
            if (var222 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    targetCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    targetCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var222;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(-1962934272, var222);
                    targetCd.fastCheck.set(-1962934272, cdInst);
                    targetCd.cdList.push(cdInst);
                }
            }
        }
        this.nbExecute--;
        var targetMob: en.Mob = (cast this.target : en.Mob);
        if (a.isSuccess() && this.target.life <= 0 && !targetMob.isTrashMob()) {
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var var53: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var53 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam397):
                            var13 = enumParam397;
                        case Active(enumParam398):
                            var13 = enumParam398;
                        case Talisman(enumParam399):
                            var13 = enumParam399;
                        case BagItem(enumParam400):
                            var13 = enumParam400;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam401):
                            var13 = enumParam401;
                        case PreciousLoot(enumParam402):
                            var13 = enumParam402;
                        case Meta(enumParam403):
                            var13 = enumParam403;
                        case Perk(enumParam404):
                            var13 = enumParam404;
                        case Skin(enumParam405):
                            var13 = enumParam405;
                        case Head(enumParam406):
                            var13 = enumParam406;
                        case Aspect(enumParam407):
                            var13 = enumParam407;
                        case BossRushStatueUnlock(enumParam408):
                            var13 = enumParam408;
                    }
                    item5._itemData = dataItem2.byId.get(var13);
                }
                var53 = item5._itemData;
            }
            owner3.reduceCurse((cast(var53.props.count, Int) : Int) - 1);
            if (this.item.hasAffix("PureHeart")) {
                var var286: Int;
                var286 = 1 + Std.int((cast this.owner : en.Hero).curseCounter / 5.0);
                this.nbExecute = (var286 < 5 ? var286 : 5);
            }
        }
        this.owner._level.lAudio.playEvent(GetAudio.inlineL62(Audio.a, "indulgence_trigger", SoundType.Active), null, null, null);
        if (this.nbExecute > 0) {
            var var296: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var296 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item6.kind;
                    switch (kind4) {
                        case Weapon(enumParam409):
                            var13 = enumParam409;
                        case Active(enumParam410):
                            var13 = enumParam410;
                        case Talisman(enumParam411):
                            var13 = enumParam411;
                        case BagItem(enumParam412):
                            var13 = enumParam412;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam413):
                            var13 = enumParam413;
                        case PreciousLoot(enumParam414):
                            var13 = enumParam414;
                        case Meta(enumParam415):
                            var13 = enumParam415;
                        case Perk(enumParam416):
                            var13 = enumParam416;
                        case Skin(enumParam417):
                            var13 = enumParam417;
                        case Head(enumParam418):
                            var13 = enumParam418;
                        case Aspect(enumParam419):
                            var13 = enumParam419;
                        case BossRushStatueUnlock(enumParam420):
                            var13 = enumParam420;
                    }
                    item6._itemData = dataItem3.byId.get(var13);
                }
                var296 = item6._itemData;
            }
            super.setDurationS(cast(var296.props.duration3, Float) + 0.1);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var63: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var63 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam421):
                            var13 = enumParam421;
                        case Active(enumParam422):
                            var13 = enumParam422;
                        case Talisman(enumParam423):
                            var13 = enumParam423;
                        case BagItem(enumParam424):
                            var13 = enumParam424;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam425):
                            var13 = enumParam425;
                        case PreciousLoot(enumParam426):
                            var13 = enumParam426;
                        case Meta(enumParam427):
                            var13 = enumParam427;
                        case Perk(enumParam428):
                            var13 = enumParam428;
                        case Skin(enumParam429):
                            var13 = enumParam429;
                        case Head(enumParam430):
                            var13 = enumParam430;
                        case Aspect(enumParam431):
                            var13 = enumParam431;
                        case BossRushStatueUnlock(enumParam432):
                            var13 = enumParam432;
                    }
                    item7._itemData = dataItem4.byId.get(var13);
                }
                var63 = item7._itemData;
            }
            var var358: Float = Math.ffloor(cast(var63.props.duration3, Float) * cd3.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(-1956642816);
            if (get3 != null && var358 < get3.frames && false) {
            } else {
                if (var358 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var358;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(-1956642816, var358);
                        cd2.fastCheck.set(-1956642816, cdInst2);
                        cd2.cdList.push(cdInst2);
                    }
                }
            }
        } else {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    super.onEnd();
                }
            }
        }
    }

    public function fail(): Void {
        (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function getTarget(): en.Mob {
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var12 in 0...dhElementsCount) {
            var dhAll: Array<tool.DecisionHelper.DecisionElement>;
            dhAll = cast dh.all;
            var var730: Bool;
            if (!dh.all[var12].out) {
                var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                dhAll2 = cast dh.all;
                var var81: tool.DecisionHelper.DecisionElement;
                var81 = dh.all[var12];
                var item3: Dynamic;
                item3 = var81.item;
                var item2: en.Mob;
                item2 = var81.item;
                var var683: Bool;
                if (item2.life > 0 && !item2.destroyed && item2._targetable && this.owner.isOpponent(item2)) {
                    var owner2: Entity;
                    owner2 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(item2, en.inter.Door);
                    var var24: Bool;
                    if (!is2 && !Std.is(item2, en.active.EtheralDoorSocle)) {
                        var24 = false;
                    } else {
                        var var23: LevelMap;
                        if (owner2._level == null) {
                            var23 = null;
                        } else {
                            var23 = owner2._level.map;
                        }
                        var cx3: Int;
                        cx3 = item2.cx;
                        var cy2: Int;
                        cy2 = item2.cy;
                        if (cx3 >= 0 && cx3 < var23.wid && cy2 >= 0 && cy2 < var23.hei) {
                            var wid2: Int;
                            wid2 = var23.wid;
                            var24 = var23.collisions[cx3 + cy2 * var23.wid] & 1 != 0;
                        } else {
                            var24 = true;
                        }
                    }
                    var var120: Bool;
                    if (var24) {
                        var cx4: Int;
                        cx4 = item2.cx;
                        var var110: Int;
                        var110 = item2.cx - 1;
                        var cy3: Int;
                        cy3 = item2.cy;
                        var120 = owner2.sightCheckCase(var110, item2.cy, false, null) || owner2.sightCheckCase(item2.cx + 1, item2.cy, false, null);
                    } else {
                        var cx5: Int;
                        cx5 = owner2.cx;
                        var cx2: Float;
                        cx2 = owner2.cx;
                        var xr2: Float;
                        xr2 = owner2.xr;
                        var var127: Int;
                        var127 = Std.int((cx2 + owner2.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = owner2.cy;
                        var cy5: Float;
                        cy5 = owner2.cy;
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var132: Float;
                        var132 = (cy5 + owner2.yr) * 24.0;
                        var hei4: Float;
                        hei4 = owner2.hei;
                        var var138: Int;
                        var138 = Std.int((var132 - owner2.hei * 0.5) / 24.0);
                        var cx6: Int;
                        cx6 = item2.cx;
                        var cx7: Float;
                        cx7 = item2.cx;
                        var xr4: Float;
                        xr4 = item2.xr;
                        var var147: Int;
                        var147 = Std.int((cx7 + item2.xr) * 24.0 / 24.0);
                        var cy6: Int;
                        cy6 = item2.cy;
                        var cy7: Float;
                        cy7 = item2.cy;
                        var yr3: Float;
                        yr3 = item2.yr;
                        var var152: Float;
                        var152 = (cy7 + item2.yr) * 24.0;
                        var hei5: Float;
                        hei5 = item2.hei;
                        var var158: Int;
                        var158 = Std.int((var152 - item2.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var159: Int;
                            var159 = var127;
                            var var40: Int;
                            var40 = var138;
                            var var41: Int;
                            var41 = var147;
                            var var42: Int;
                            var42 = var158;
                            var var161: LevelMap;
                            if (owner2._level == null) {
                                var161 = null;
                            } else {
                                var161 = owner2._level.map;
                            }
                            var var27: LevelMap;
                            var var199: Array<Int>;
                            var var200: Int;
                            var var202: Int;
                            var var204: Int;
                            var var48: Bool;
                            if (var127 >= 0 && var127 < var161.wid && var138 >= 0 && var138 < var161.hei) {
                                var var180: Bool;
                                if (var127 >= 0 && var127 < var161.wid && var138 >= 0 && var138 < var161.hei) {
                                    var wid3: Int;
                                    wid3 = var161.wid;
                                    var180 = var161.collisions[var127 + var138 * var161.wid] & 1 != 0;
                                } else {
                                    var180 = true;
                                }
                                if (var180) {
                                    var wid5: Int;
                                    wid5 = var161.wid;
                                    if (var161.collisions[var127 + var138 * var161.wid] & 4 == 0) {
                                        if (owner2._level == null) {
                                            var27 = null;
                                        } else {
                                            var27 = owner2._level.map;
                                        }
                                        if (var127 >= 0 && var127 < var27.wid && var138 >= 0 && var138 < var27.hei) {
                                            var199 = var27.collisions;
                                            var200 = var27.wid;
                                            var202 = var127 + var138 * var200;
                                            var204 = var199[var202];
                                            if (var204 & 8 != 0) {
                                                if (var127 < 0 || var127 >= var27.wid || var138 + 1 < 0 || var138 + 1 >= var27.hei || var27.collisions[var127 + (var138 + 1) * var27.wid] & 1 != 0) {
                                                    var48 = var127 >= 0 && var127 < var27.wid && var138 - 1 >= 0 && var138 - 1 < var27.hei && var27.collisions[var127 + (var138 - 1) * var27.wid] & 512 != 0;
                                                } else {
                                                    var48 = true;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = true;
                                }
                            } else {
                                if (owner2._level == null) {
                                    var27 = null;
                                } else {
                                    var27 = owner2._level.map;
                                }
                                if (var127 >= 0 && var127 < var27.wid && var138 >= 0 && var138 < var27.hei) {
                                    var199 = var27.collisions;
                                    var200 = var27.wid;
                                    var202 = var127 + var138 * var200;
                                    var204 = var199[var202];
                                    if (var204 & 8 != 0) {
                                        if (var127 < 0 || var127 >= var27.wid || var138 + 1 < 0 || var138 + 1 >= var27.hei || var27.collisions[var127 + (var138 + 1) * var27.wid] & 1 != 0) {
                                            var48 = var127 >= 0 && var127 < var27.wid && var138 - 1 >= 0 && var138 - 1 < var27.hei && var27.collisions[var127 + (var138 - 1) * var27.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            }
                            var var50: Bool;
                            if (!var48) {
                                var var247: LevelMap;
                                if (owner2._level == null) {
                                    var247 = null;
                                } else {
                                    var247 = owner2._level.map;
                                }
                                var var249: Int;
                                var249 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var247.wid;
                                var var252: Int;
                                var252 = var127 + var138 * var247.wid;
                                if (var252 >= var247.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var247.fastSpots;
                                    var var51: SpotFlags;
                                    var51 = var247.fastSpots[var252];
                                    if (var51 != null) {
                                        var var260: Int;
                                        if (var249 > 31) {
                                            var260 = var51.high;
                                        } else {
                                            var260 = var51.low;
                                        }
                                        var50 = var260 & 1 << var249 != 0;
                                    } else {
                                        var50 = false;
                                    }
                                }
                            } else {
                                var50 = true;
                            }
                            var var376: Bool;
                            if (var50) {
                                var var266: LevelMap;
                                if (owner2._level == null) {
                                    var266 = null;
                                } else {
                                    var266 = owner2._level.map;
                                }
                                var var46: LevelMap;
                                var var307: Array<Int>;
                                var var308: Int;
                                var var310: Int;
                                var var312: Int;
                                var var52: Bool;
                                if (var147 >= 0 && var147 < var266.wid && var158 >= 0 && var158 < var266.hei) {
                                    var var288: Bool;
                                    if (var147 >= 0 && var147 < var266.wid && var158 >= 0 && var158 < var266.hei) {
                                        var wid7: Int;
                                        wid7 = var266.wid;
                                        var288 = var266.collisions[var147 + var158 * var266.wid] & 1 != 0;
                                    } else {
                                        var288 = true;
                                    }
                                    if (var288) {
                                        var wid8: Int;
                                        wid8 = var266.wid;
                                        if (var266.collisions[var147 + var158 * var266.wid] & 4 == 0) {
                                            if (owner2._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = owner2._level.map;
                                            }
                                            if (var147 >= 0 && var147 < var46.wid && var158 >= 0 && var158 < var46.hei) {
                                                var307 = var46.collisions;
                                                var308 = var46.wid;
                                                var310 = var147 + var158 * var308;
                                                var312 = var307[var310];
                                                if (var312 & 8 != 0) {
                                                    if (var147 < 0 || var147 >= var46.wid || var158 + 1 < 0 || var158 + 1 >= var46.hei || var46.collisions[var147 + (var158 + 1) * var46.wid] & 1 != 0) {
                                                        var52 = var147 >= 0 && var147 < var46.wid && var158 - 1 >= 0 && var158 - 1 < var46.hei && var46.collisions[var147 + (var158 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    if (owner2._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = owner2._level.map;
                                    }
                                    if (var147 >= 0 && var147 < var46.wid && var158 >= 0 && var158 < var46.hei) {
                                        var307 = var46.collisions;
                                        var308 = var46.wid;
                                        var310 = var147 + var158 * var308;
                                        var312 = var307[var310];
                                        if (var312 & 8 != 0) {
                                            if (var147 < 0 || var147 >= var46.wid || var158 + 1 < 0 || var158 + 1 >= var46.hei || var46.collisions[var147 + (var158 + 1) * var46.wid] & 1 != 0) {
                                                var52 = var147 >= 0 && var147 < var46.wid && var158 - 1 >= 0 && var158 - 1 < var46.hei && var46.collisions[var147 + (var158 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                }
                                var var53: Bool;
                                if (!var52) {
                                    var var357: LevelMap;
                                    if (owner2._level == null) {
                                        var357 = null;
                                    } else {
                                        var357 = owner2._level.map;
                                    }
                                    var var359: Int;
                                    var359 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var357.wid;
                                    var var362: Int;
                                    var362 = var147 + var158 * var357.wid;
                                    if (var362 >= var357.fastSpots.length) {
                                        var53 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var357.fastSpots;
                                        var var367: SpotFlags;
                                        var367 = var357.fastSpots[var362];
                                        if (var367 != null) {
                                            var var371: Int;
                                            if (var359 > 31) {
                                                var371 = var367.high;
                                            } else {
                                                var371 = var367.low;
                                            }
                                            var53 = var371 & 1 << var359 != 0;
                                        } else {
                                            var53 = false;
                                        }
                                    }
                                } else {
                                    var53 = true;
                                }
                                var376 = !var53;
                            } else {
                                var376 = true;
                            }
                            if (var376) {
                                var120 = false;
                            } else {
                                var var379: Int;
                                var379 = var158 - var138;
                                var var380: Int;
                                var380 = var147 - var127;
                                var var382: Int;
                                var382 = (var379 < 0 ? -var379 : var379);
                                var var384: Int;
                                var384 = (var380 < 0 ? -var380 : var380);
                                var var385: Bool;
                                var385 = var382 > var384;
                                if (var382 > var384) {
                                    var159 = var138;
                                    var40 = var127;
                                    var41 = var158;
                                    var42 = var147;
                                }
                                if (var41 < var159) {
                                    var var386: Int;
                                    var386 = var159;
                                    var159 = var41;
                                    var41 = var386;
                                    var var387: Int;
                                    var387 = var40;
                                    var40 = var42;
                                    var42 = var387;
                                }
                                var var388: Int;
                                var388 = var41 - var159;
                                var var389: Int;
                                var389 = var42 - var40;
                                var var391: Int;
                                var391 = Math.floor((var42 - var40 < 0 ? -var389 : var389));
                                var var395: Int;
                                var395 = Math.floor(var388 / 2.0);
                                var var57: Int;
                                var57 = var40;
                                var var58: Int;
                                var58 = (var40 < var42 ? 1 : -1);
                                var var396: Bool;
                                var396 = true;
                                if (var385) {
                                    var var60: Int;
                                    var60 = var41 + 1;
                                    for (var397 in var159...var60) {
                                        var var399: LevelMap;
                                        if (owner2._level == null) {
                                            var399 = null;
                                        } else {
                                            var399 = owner2._level.map;
                                        }
                                        var var432: LevelMap;
                                        var var438: Array<Int>;
                                        var var439: Int;
                                        var var441: Int;
                                        var var443: Int;
                                        var var66: Bool;
                                        if (var57 >= 0 && var57 < var399.wid && var397 >= 0 && var397 < var399.hei) {
                                            var var418: Bool;
                                            if (var57 >= 0 && var57 < var399.wid && var397 >= 0 && var397 < var399.hei) {
                                                var wid4: Int;
                                                wid4 = var399.wid;
                                                var418 = var399.collisions[var57 + var397 * var399.wid] & 1 != 0;
                                            } else {
                                                var418 = true;
                                            }
                                            if (var418) {
                                                var wid10: Int;
                                                wid10 = var399.wid;
                                                if (var399.collisions[var57 + var397 * var399.wid] & 4 == 0) {
                                                    if (owner2._level == null) {
                                                        var432 = null;
                                                    } else {
                                                        var432 = owner2._level.map;
                                                    }
                                                    if (var57 >= 0 && var57 < var432.wid && var397 >= 0 && var397 < var432.hei) {
                                                        var438 = var432.collisions;
                                                        var439 = var432.wid;
                                                        var441 = var57 + var397 * var439;
                                                        var443 = var438[var441];
                                                        if (var443 & 8 != 0) {
                                                            if (var57 < 0 || var57 >= var432.wid || var397 + 1 < 0 || var397 + 1 >= var432.hei || var432.collisions[var57 + (var397 + 1) * var432.wid] & 1 != 0) {
                                                                var66 = var57 >= 0 && var57 < var432.wid && var397 - 1 >= 0 && var397 - 1 < var432.hei && var432.collisions[var57 + (var397 - 1) * var432.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            if (owner2._level == null) {
                                                var432 = null;
                                            } else {
                                                var432 = owner2._level.map;
                                            }
                                            if (var57 >= 0 && var57 < var432.wid && var397 >= 0 && var397 < var432.hei) {
                                                var438 = var432.collisions;
                                                var439 = var432.wid;
                                                var441 = var57 + var397 * var439;
                                                var443 = var438[var441];
                                                if (var443 & 8 != 0) {
                                                    if (var57 < 0 || var57 >= var432.wid || var397 + 1 < 0 || var397 + 1 >= var432.hei || var432.collisions[var57 + (var397 + 1) * var432.wid] & 1 != 0) {
                                                        var66 = var57 >= 0 && var57 < var432.wid && var397 - 1 >= 0 && var397 - 1 < var432.hei && var432.collisions[var57 + (var397 - 1) * var432.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        }
                                        var var68: Bool;
                                        if (!var66) {
                                            var var486: LevelMap;
                                            if (owner2._level == null) {
                                                var486 = null;
                                            } else {
                                                var486 = owner2._level.map;
                                            }
                                            var var488: Int;
                                            var488 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var486.wid;
                                            var var491: Int;
                                            var491 = var57 + var397 * var486.wid;
                                            if (var491 >= var486.fastSpots.length) {
                                                var68 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var486.fastSpots;
                                                var var496: SpotFlags;
                                                var496 = var486.fastSpots[var491];
                                                if (var496 != null) {
                                                    var var500: Int;
                                                    if (var488 > 31) {
                                                        var500 = var496.high;
                                                    } else {
                                                        var500 = var496.low;
                                                    }
                                                    var68 = var500 & 1 << var488 != 0;
                                                } else {
                                                    var68 = false;
                                                }
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                        if (!var68) {
                                            var396 = false;
                                            break;
                                        }
                                        var var506: Int;
                                        var506 = var395 - var391;
                                        var395 = var506;
                                        if (var506 < 0) {
                                            var57 += var58;
                                            var395 += var388;
                                        }
                                    }
                                } else {
                                    var var512: Int;
                                    var512 = var41 + 1;
                                    for (var513 in var159...var512) {
                                        var var515: LevelMap;
                                        if (owner2._level == null) {
                                            var515 = null;
                                        } else {
                                            var515 = owner2._level.map;
                                        }
                                        var var551: LevelMap;
                                        var var557: Array<Int>;
                                        var var558: Int;
                                        var var560: Int;
                                        var var562: Int;
                                        var var606: Bool;
                                        if (var513 >= 0 && var513 < var515.wid && var57 >= 0 && var57 < var515.hei) {
                                            var var537: Bool;
                                            if (var513 >= 0 && var513 < var515.wid && var57 >= 0 && var57 < var515.hei) {
                                                var wid12: Int;
                                                wid12 = var515.wid;
                                                var537 = var515.collisions[var513 + var57 * var515.wid] & 1 != 0;
                                            } else {
                                                var537 = true;
                                            }
                                            if (var537) {
                                                var wid13: Int;
                                                wid13 = var515.wid;
                                                if (var515.collisions[var513 + var57 * var515.wid] & 4 == 0) {
                                                    if (owner2._level == null) {
                                                        var551 = null;
                                                    } else {
                                                        var551 = owner2._level.map;
                                                    }
                                                    if (var513 >= 0 && var513 < var551.wid && var57 >= 0 && var57 < var551.hei) {
                                                        var557 = var551.collisions;
                                                        var558 = var551.wid;
                                                        var560 = var513 + var57 * var558;
                                                        var562 = var557[var560];
                                                        if (var562 & 8 != 0) {
                                                            if (var513 < 0 || var513 >= var551.wid || var57 + 1 < 0 || var57 + 1 >= var551.hei || var551.collisions[var513 + (var57 + 1) * var551.wid] & 1 != 0) {
                                                                var606 = var513 >= 0 && var513 < var551.wid && var57 - 1 >= 0 && var57 - 1 < var551.hei && var551.collisions[var513 + (var57 - 1) * var551.wid] & 512 != 0;
                                                            } else {
                                                                var606 = true;
                                                            }
                                                        } else {
                                                            var606 = false;
                                                        }
                                                    } else {
                                                        var606 = false;
                                                    }
                                                } else {
                                                    var606 = true;
                                                }
                                            } else {
                                                var606 = true;
                                            }
                                        } else {
                                            if (owner2._level == null) {
                                                var551 = null;
                                            } else {
                                                var551 = owner2._level.map;
                                            }
                                            if (var513 >= 0 && var513 < var551.wid && var57 >= 0 && var57 < var551.hei) {
                                                var557 = var551.collisions;
                                                var558 = var551.wid;
                                                var560 = var513 + var57 * var558;
                                                var562 = var557[var560];
                                                if (var562 & 8 != 0) {
                                                    if (var513 < 0 || var513 >= var551.wid || var57 + 1 < 0 || var57 + 1 >= var551.hei || var551.collisions[var513 + (var57 + 1) * var551.wid] & 1 != 0) {
                                                        var606 = var513 >= 0 && var513 < var551.wid && var57 - 1 >= 0 && var57 - 1 < var551.hei && var551.collisions[var513 + (var57 - 1) * var551.wid] & 512 != 0;
                                                    } else {
                                                        var606 = true;
                                                    }
                                                } else {
                                                    var606 = false;
                                                }
                                            } else {
                                                var606 = false;
                                            }
                                        }
                                        var var616: Bool;
                                        if (!var606) {
                                            var var608: LevelMap;
                                            if (owner2._level == null) {
                                                var608 = null;
                                            } else {
                                                var608 = owner2._level.map;
                                            }
                                            var var610: Int;
                                            var610 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var608.wid;
                                            var var613: Int;
                                            var613 = var513 + var57 * var608.wid;
                                            if (var613 >= var608.fastSpots.length) {
                                                var616 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var608.fastSpots;
                                                var var619: SpotFlags;
                                                var619 = var608.fastSpots[var613];
                                                if (var619 != null) {
                                                    var var623: Int;
                                                    if (var610 > 31) {
                                                        var623 = var619.high;
                                                    } else {
                                                        var623 = var619.low;
                                                    }
                                                    var616 = var623 & 1 << var610 != 0;
                                                } else {
                                                    var616 = false;
                                                }
                                            }
                                        } else {
                                            var616 = true;
                                        }
                                        if (!var616) {
                                            var396 = false;
                                            break;
                                        }
                                        var var629: Int;
                                        var629 = var395 - var391;
                                        var395 = var629;
                                        if (var629 < 0) {
                                            var57 += var58;
                                            var395 += var388;
                                        }
                                    }
                                }
                                var120 = var396;
                            }
                        } else {
                            var var633: Int;
                            var633 = var127;
                            var var634: Int;
                            var634 = var138;
                            var var635: Int;
                            var635 = var147;
                            var var636: Int;
                            var636 = var158;
                            var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
                            isPositionEmptyWithoutOneWay2 = owner2.isPositionEmptyWithoutOneWay;
                            if (isPositionEmptyWithoutOneWay2(var127, var138) && isPositionEmptyWithoutOneWay2(var147, var158)) {
                                var var640: Int;
                                var640 = var158 - var138;
                                var var641: Int;
                                var641 = var147 - var127;
                                var var643: Int;
                                var643 = (var640 < 0 ? -var640 : var640);
                                var var645: Int;
                                var645 = (var641 < 0 ? -var641 : var641);
                                var var646: Bool;
                                var646 = var643 > var645;
                                if (var643 > var645) {
                                    var633 = var138;
                                    var634 = var127;
                                    var635 = var158;
                                    var636 = var147;
                                }
                                if (var635 < var633) {
                                    var var647: Int;
                                    var647 = var633;
                                    var633 = var635;
                                    var635 = var647;
                                    var var648: Int;
                                    var648 = var634;
                                    var634 = var636;
                                    var636 = var648;
                                }
                                var var649: Int;
                                var649 = var635 - var633;
                                var var650: Int;
                                var650 = var636 - var634;
                                var var654: Int;
                                var654 = Math.floor((var636 - var634 < 0 ? -var650 : var650));
                                var var658: Int;
                                var658 = Math.floor(var649 / 2.0);
                                var var659: Int;
                                var659 = var634;
                                var var660: Int;
                                var660 = (var634 < var636 ? 1 : -1);
                                var var661: Bool;
                                var661 = true;
                                if (var646) {
                                    var var664: Int;
                                    var664 = var635 + 1;
                                    for (var665 in var633...var664) {
                                        var var666: Bool;
                                        var666 = isPositionEmptyWithoutOneWay2(var659, var665);
                                        if (!var666) {
                                            var661 = false;
                                            break;
                                        }
                                        var var668: Int;
                                        var668 = var658 - var654;
                                        var658 = var668;
                                        if (var668 < 0) {
                                            var659 += var660;
                                            var658 += var649;
                                        }
                                    }
                                } else {
                                    var var674: Int;
                                    var674 = var635 + 1;
                                    for (var675 in var633...var674) {
                                        var var676: Bool;
                                        var676 = isPositionEmptyWithoutOneWay2(var675, var659);
                                        if (!var676) {
                                            var661 = false;
                                            break;
                                        }
                                        var var678: Int;
                                        var678 = var658 - var654;
                                        var658 = var678;
                                        if (var678 < 0) {
                                            var659 += var660;
                                            var658 += var649;
                                        }
                                    }
                                }
                                var120 = var661;
                            } else {
                                var120 = false;
                            }
                        }
                    }
                    var683 = !var120;
                } else {
                    var683 = true;
                }
                var var722: Bool;
                if (!var683 && item2.canBeDetected()) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    var viewport2: Viewport;
                    viewport2 = this.owner._level.viewport;
                    var cx8: Int;
                    cx8 = item2.cx;
                    var cx9: Float;
                    cx9 = item2.cx;
                    var xr5: Float;
                    xr5 = item2.xr;
                    var var693: Float;
                    var693 = (cx9 + item2.xr) * 24.0;
                    var x2: Float;
                    x2 = viewport2.x;
                    var var695: Float;
                    var695 = var693 - viewport2.x;
                    var var697: Float;
                    var697 = (var695 < 0.0 ? -var695 : var695);
                    var wid15: Int;
                    wid15 = viewport2.wid;
                    var var720: Bool;
                    if (viewport2.wid >> 1 >= var697) {
                        var cy8: Int;
                        cy8 = item2.cy;
                        var cy9: Float;
                        cy9 = item2.cy;
                        var yr4: Float;
                        yr4 = item2.yr;
                        var var707: Float;
                        var707 = (cy9 + item2.yr) * 24.0;
                        var hei6: Float;
                        hei6 = item2.hei;
                        var var711: Float;
                        var711 = var707 - item2.hei * 0.5;
                        var y2: Float;
                        y2 = viewport2.y;
                        var var713: Float;
                        var713 = var711 - viewport2.y;
                        var var715: Float;
                        var715 = (var713 < 0.0 ? -var713 : var713);
                        var hei7: Int;
                        hei7 = viewport2.hei;
                        var720 = var715 <= viewport2.hei >> 1;
                    } else {
                        var720 = false;
                    }
                    var722 = !var720;
                } else {
                    var722 = true;
                }
                var730 = var722 || !item2.canBeHitBy(this.owner) || item2.cd.fastCheck.exists(-1962934272);
            } else {
                var730 = false;
            }
            if (var730) {
                var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                dhAll3 = cast dh.all;
                dh.all[var12].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var740 in 0...dhElementsCount2) {
            var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
            dhAll4 = cast dh.all;
            if (!dh.all[var740].out) {
                var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                dhAll5 = cast dh.all;
                var var749: tool.DecisionHelper.DecisionElement;
                var749 = dh.all[var740];
                var item4: Dynamic;
                item4 = var749.item;
                var item5: en.Mob;
                item5 = var749.item;
                var owner4: Entity;
                owner4 = this.owner;
                var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                dhAll6 = cast dh.all;
                var var757: tool.DecisionHelper.DecisionElement;
                var757 = dh.all[var740];
                var score2: Float;
                score2 = var757.score;
                var dir2: Int;
                dir2 = owner4.dir;
                var var762: Int;
                if (item5 == null) {
                    var762 = owner4.dir;
                } else {
                    var cx10: Int;
                    cx10 = owner4.cx;
                    var cx11: Float;
                    cx11 = owner4.cx;
                    var xr6: Float;
                    xr6 = owner4.xr;
                    var var766: Float;
                    var766 = cx11 + owner4.xr;
                    var cx12: Int;
                    cx12 = item5.cx;
                    var cx13: Float;
                    cx13 = item5.cx;
                    var xr7: Float;
                    xr7 = item5.xr;
                    var762 = ((cx13 + item5.xr) * 24.0 < var766 * 24.0 ? -1 : 1);
                }
                var757.score = score2 + (dir2 == var762 ? 5.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var779 in 0...dhElementsCount3) {
            var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
            dhAll7 = cast dh.all;
            if (!dh.all[var779].out) {
                var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                dhAll8 = cast dh.all;
                var var788: tool.DecisionHelper.DecisionElement;
                var788 = dh.all[var779];
                var item6: Dynamic;
                item6 = var788.item;
                var item7: en.Mob;
                item7 = var788.item;
                var owner5: Entity;
                owner5 = this.owner;
                var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                dhAll9 = cast dh.all;
                var var796: tool.DecisionHelper.DecisionElement;
                var796 = dh.all[var779];
                var score3: Float;
                score3 = var796.score;
                var dir3: Int;
                dir3 = item7.dir;
                var var801: Int;
                if (owner5 == null) {
                    var801 = item7.dir;
                } else {
                    var cx14: Int;
                    cx14 = item7.cx;
                    var cx15: Float;
                    cx15 = item7.cx;
                    var xr8: Float;
                    xr8 = item7.xr;
                    var var805: Float;
                    var805 = cx15 + item7.xr;
                    var cx16: Int;
                    cx16 = owner5.cx;
                    var cx17: Float;
                    cx17 = owner5.cx;
                    var xr9: Float;
                    xr9 = owner5.xr;
                    var801 = ((cx17 + owner5.xr) * 24.0 < var805 * 24.0 ? -1 : 1);
                }
                var796.score = score3 + (dir3 == var801 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var818 in 0...dhElementsCount4) {
            var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
            dhAll10 = cast dh.all;
            if (!dh.all[var818].out) {
                var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
                dhAll11 = cast dh.all;
                var var827: tool.DecisionHelper.DecisionElement;
                var827 = dh.all[var818];
                var score4: Float;
                score4 = var827.score;
                var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
                dhAll12 = cast dh.all;
                var var72: tool.DecisionHelper.DecisionElement;
                var72 = dh.all[var818];
                var item8: Dynamic;
                item8 = var72.item;
                var827.score = score4 + ((var72.item : en.Mob).isSideKick() ? -10.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var842 in 0...dhElementsCount5) {
            var dhAll13: Array<tool.DecisionHelper.DecisionElement>;
            dhAll13 = cast dh.all;
            if (!dh.all[var842].out) {
                var dhAll14: Array<tool.DecisionHelper.DecisionElement>;
                dhAll14 = cast dh.all;
                var var851: tool.DecisionHelper.DecisionElement;
                var851 = dh.all[var842];
                var score5: Float;
                score5 = var851.score;
                var dhAll15: Array<tool.DecisionHelper.DecisionElement>;
                dhAll15 = cast dh.all;
                var var857: tool.DecisionHelper.DecisionElement;
                var857 = dh.all[var842];
                var item9: Dynamic;
                item9 = var857.item;
                var851.score = score5 + ((var857.item : en.Mob).elite ? 10.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var867 in 0...dhElementsCount6) {
            var dhAll16: Array<tool.DecisionHelper.DecisionElement>;
            dhAll16 = cast dh.all;
            if (!dh.all[var867].out) {
                var dhAll17: Array<tool.DecisionHelper.DecisionElement>;
                dhAll17 = cast dh.all;
                var var876: tool.DecisionHelper.DecisionElement;
                var876 = dh.all[var867];
                var score6: Float;
                score6 = var876.score;
                var dhAll18: Array<tool.DecisionHelper.DecisionElement>;
                dhAll18 = cast dh.all;
                var var882: tool.DecisionHelper.DecisionElement;
                var882 = dh.all[var867];
                var item10: Dynamic;
                item10 = var882.item;
                var876.score = score6 + ((var882.item : en.Mob).aTarget == this.owner ? 5.0 : 0.0);
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var893 in 0...dhElementsCount7) {
            var dhAll19: Array<tool.DecisionHelper.DecisionElement>;
            dhAll19 = cast dh.all;
            if (!dh.all[var893].out) {
                var dhAll20: Array<tool.DecisionHelper.DecisionElement>;
                dhAll20 = cast dh.all;
                var var902: tool.DecisionHelper.DecisionElement;
                var902 = dh.all[var893];
                var score7: Float;
                score7 = var902.score;
                var dhAll21: Array<tool.DecisionHelper.DecisionElement>;
                dhAll21 = cast dh.all;
                var var908: tool.DecisionHelper.DecisionElement;
                var908 = dh.all[var893];
                var item11: Dynamic;
                item11 = var908.item;
                var item12: en.Mob;
                item12 = var908.item;
                var owner6: Entity;
                owner6 = this.owner;
                var var915: Float;
                if (owner6 == null) {
                    var915 = 99999.0;
                } else {
                    var var917: Float;
                    if (owner6 == null) {
                        var917 = 99999.0;
                    } else {
                        var cx18: Int;
                        cx18 = item12.cx;
                        var cx19: Float;
                        cx19 = item12.cx;
                        var xr10: Float;
                        xr10 = item12.xr;
                        var var922: Float;
                        var922 = cx19 + item12.xr;
                        var cx20: Int;
                        cx20 = owner6.cx;
                        var cx21: Float;
                        cx21 = owner6.cx;
                        var xr3: Float;
                        xr3 = owner6.xr;
                        var var926: Float;
                        var926 = var922 - (cx21 + owner6.xr);
                        var cy10: Int;
                        cy10 = item12.cy;
                        var cy11: Float;
                        cy11 = item12.cy;
                        var yr5: Float;
                        yr5 = item12.yr;
                        var var930: Float;
                        var930 = cy11 + item12.yr;
                        var hei2: Float;
                        hei2 = item12.hei;
                        var var932: Float;
                        var932 = var930 - 0.020833333333333332 * item12.hei;
                        var cy12: Int;
                        cy12 = owner6.cy;
                        var cy13: Float;
                        cy13 = owner6.cy;
                        var yr6: Float;
                        yr6 = owner6.yr;
                        var var936: Float;
                        var936 = cy13 + owner6.yr;
                        var hei3: Float;
                        hei3 = owner6.hei;
                        var var938: Float;
                        var938 = var936 - 0.020833333333333332 * owner6.hei;
                        var917 = var926 * var926 + (var932 - var938) * (var932 - var938);
                    }
                    var915 = Math.sqrt(var917);
                }
                var902.score = score7 + -var915 / 2.0;
            }
        }
        var dhElementsCount8: Int = dh.elementsCount;
        for (var950 in 0...dhElementsCount8) {
            var dhAll22: Array<tool.DecisionHelper.DecisionElement>;
            dhAll22 = cast dh.all;
            if (!dh.all[var950].out) {
                var dhAll23: Array<tool.DecisionHelper.DecisionElement>;
                dhAll23 = cast dh.all;
                var var959: tool.DecisionHelper.DecisionElement;
                var959 = dh.all[var950];
                var item13: Dynamic;
                item13 = var959.item;
                var item14: en.Mob;
                item14 = var959.item;
                var dhAll24: Array<tool.DecisionHelper.DecisionElement>;
                dhAll24 = cast dh.all;
                var var966: tool.DecisionHelper.DecisionElement;
                var966 = dh.all[var950];
                var score8: Float;
                score8 = var966.score;
                var affects2: Array<Dynamic>;
                affects2 = item14.affects;
                var var986: Float;
                if (item14.affects[28].length <= 0) {
                    var affects3: Array<Dynamic>;
                    affects3 = item14.affects;
                    var986 = (item14.affects[5].length > 0 ? -100.0 : 0.0);
                } else {
                    var986 = -100.0;
                }
                var966.score = score8 + var986;
            }
        }
        var dhElementsCount9: Int = dh.elementsCount;
        for (var990 in 0...dhElementsCount9) {
            var dhAll25: Array<tool.DecisionHelper.DecisionElement>;
            dhAll25 = cast dh.all;
            if (!dh.all[var990].out) {
                var dhAll26: Array<tool.DecisionHelper.DecisionElement>;
                dhAll26 = cast dh.all;
                var var999: tool.DecisionHelper.DecisionElement;
                var999 = dh.all[var990];
                var item15: Dynamic;
                item15 = var999.item;
                var item16: en.Mob;
                item16 = var999.item;
                var dhAll27: Array<tool.DecisionHelper.DecisionElement>;
                dhAll27 = cast dh.all;
                var var1006: tool.DecisionHelper.DecisionElement;
                var1006 = dh.all[var990];
                var score9: Float;
                score9 = var1006.score;
                var affects4: Array<Dynamic>;
                affects4 = item16.affects;
                var var1026: Float;
                if (item16.affects[23].length <= 0) {
                    var affects5: Array<Dynamic>;
                    affects5 = item16.affects;
                    var1026 = (item16.affects[8].length > 0 ? -2.0 : 0.0);
                } else {
                    var1026 = -2.0;
                }
                var1006.score = score9 + var1026;
            }
        }
        return dh.getBest();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "hitAgain":
                this.target = this.getTarget();
                if (this.target == null) {
                    if (!this.destroyed) {
                        this.destroyed = true;
                        if (!this.owner.destroyed && this.owner._level != null) {
                            super.onEnd();
                        }
                    }
                    return;
                }
                this.hitTarget();
            case "prepare":
                this.execute();
        }
    }

    public override function getCLID(): Int {
        return pow.Indulgence.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.Indulgence.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.nbExecute = 1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }
}
