// This file has been completely decompiled.
package pow;

import libs.Cooldown;
import libs.Cooldown.CdInst;

class Hook extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Hook);

    public var chains: Array<tool.HookChain>;
    public var hookedEntity: Entity;
    public var hasReachedSomething: Bool;

    public function new(owner: Entity, i: tool.InventItem) {
        this.hasReachedSomething = false;
        super(owner, i);
        this.chains = ([] : Array<tool.HookChain>);
        if (this.item.hasAffix("Octavio")) {
            this.launchChain(-owner.dir);
        }
        this.launchChain(owner.dir);
    }

    public function launchChain(dir: Int): Void {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var12: String = "";
        var hookSource: pow.Hook.HookSource = new pow.Hook.HookSource(this.owner);
        hookSource.init();
        if (this.item == null) {
            var6 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                dataItem9 = Data.item;
                kind10 = item11.kind;
                switch (kind10) {
                    case Weapon(enumParam89):
                        var12 = enumParam89;
                    case Active(enumParam90):
                        var12 = enumParam90;
                    case Talisman(enumParam91):
                        var12 = enumParam91;
                    case BagItem(enumParam92):
                        var12 = enumParam92;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam93):
                        var12 = enumParam93;
                    case PreciousLoot(enumParam94):
                        var12 = enumParam94;
                    case Meta(enumParam95):
                        var12 = enumParam95;
                    case Perk(enumParam96):
                        var12 = enumParam96;
                    case Skin(enumParam97):
                        var12 = enumParam97;
                    case Head(enumParam98):
                        var12 = enumParam98;
                    case Aspect(enumParam99):
                        var12 = enumParam99;
                    case BossRushStatueUnlock(enumParam100):
                        var12 = enumParam100;
                }
                item11._itemData = dataItem9.byId.get(var12);
            }
            var6 = item11._itemData;
        }
        var chain: tool.HookChain = new tool.HookChain(hookSource, "hookChain", "kunai", (cast(var6.props.distance, Float) + 1.0) * 24.0, this.listOfHookableEntities);
        chain.item = this.item;
        (cast this.owner : en.Hero).lockControlsS(3.0);
        super.setDurationS(3.0);
        (cast this.owner : en.Hero).spr.get_anim().play("throw", null, null);
        (cast this.owner : en.Hero).cancelVelocities();
        (cast this.owner : en.Hero).airControl();
        this.owner.setAffectS(4, 0.4, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 1, this.owner.getRelevantTierFor(this.item));
        a.useItemAffixes(this.item);
        a.addTag(14);
        a.addTag(12);
        chain.onHook = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var30: String = "";
        var item11: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var cdInst2: tool.Cooldown.CdInst;
        var var206: CdInst;
        var var224: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var252: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var47: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var bonus: Float;
        var var49: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var54: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        this.hookedEntity = this_;
        this.hasReachedSomething = true;
        var r: Float = this_.getDiminishingFactor(20, 4, 8, null);
        if (r > 0.0) {
            var stunDuration: Float = 0.2 * this_.getDiminishingFactor(37, 1, 3, null);
            var this_Cd: tool.Cooldown = this_.cd;
            var var67: Float = Math.ffloor(stunDuration * this_.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = this_Cd.fastCheck.get(1717567488);
            if (get2 == null || var67 >= get2.frames || !false) {
                if (var67 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        this_Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        this_Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var67;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1717567488, var67);
                        this_Cd.fastCheck.set(1717567488, cdInst);
                        this_Cd.cdList.push(cdInst);
                    }
                }
            }
            this_.cancelVelocities();
            var var85: Float = chain.dir * 0.2;
            this_.bump(var85, 0.0, null);
            if (this.item == null) {
                var25 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam414):
                            var30 = enumParam414;
                        case Active(enumParam415):
                            var30 = enumParam415;
                        case Talisman(enumParam416):
                            var30 = enumParam416;
                        case BagItem(enumParam417):
                            var30 = enumParam417;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam418):
                            var30 = enumParam418;
                        case PreciousLoot(enumParam419):
                            var30 = enumParam419;
                        case Meta(enumParam420):
                            var30 = enumParam420;
                        case Perk(enumParam421):
                            var30 = enumParam421;
                        case Skin(enumParam422):
                            var30 = enumParam422;
                        case Head(enumParam423):
                            var30 = enumParam423;
                        case Aspect(enumParam424):
                            var30 = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            var30 = enumParam425;
                    }
                    item3._itemData = dataItem.byId.get(var30);
                }
                var25 = item3._itemData;
            }
            var var113: Float = cast(var25.props.duration, Float) * this_.getDiminishingFactor(21, 1, 5, null);
            this_.setAffectS(9, var113, 0.0, null);
            this_.setAffectS(8, stunDuration, 0.0, null);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            if (this.item == null) {
                item11 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam426):
                            var30 = enumParam426;
                        case Active(enumParam427):
                            var30 = enumParam427;
                        case Talisman(enumParam428):
                            var30 = enumParam428;
                        case BagItem(enumParam429):
                            var30 = enumParam429;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam430):
                            var30 = enumParam430;
                        case PreciousLoot(enumParam431):
                            var30 = enumParam431;
                        case Meta(enumParam432):
                            var30 = enumParam432;
                        case Perk(enumParam433):
                            var30 = enumParam433;
                        case Skin(enumParam434):
                            var30 = enumParam434;
                        case Head(enumParam435):
                            var30 = enumParam435;
                        case Aspect(enumParam436):
                            var30 = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            var30 = enumParam437;
                    }
                    item4._itemData = dataItem2.byId.get(var30);
                }
                item11 = item4._itemData;
            }
            var var156: Float = Math.ffloor(cast(item11.props.castTime, Float) * cd4.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1977614336);
            if (get3 == null || var156 >= get3.frames || !false) {
                if (var156 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var156;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1977614336, var156);
                        cd3.fastCheck.set(-1977614336, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        } else {
            var cd2: Cooldown = chain.cd;
            var var185: Float = Math.ffloor(0.1 * chain.cd.baseFps * 1000.0) / 1000.0;
            var var39: CdInst = cd2._getCdObject(637534208);
            if (var39 == null || var185 >= var39.frames || !false) {
                if (var185 <= 0.0) {
                    if (var39 != null) {
                        cd2.cdList.remove(var39);
                        var39.frames = 0.0;
                        var39.cb = null;
                        cd2.fastCheck.remove(var39.k);
                    }
                } else {
                    cd2.fastCheck.set(637534208, true);
                    if (var39 != null) {
                        var39.frames = var185;
                    } else {
                        cd2.cdList.push(new CdInst(637534208, var185));
                    }
                }
                if (null != null) {
                    if (var185 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var206 = cd2._getCdObject(637534208);
                        if (var206 == null) {
                            throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                        }
                        var206.cb = null;
                    }
                }
            }
        }
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        if (this.item == null) {
            var224 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam438):
                        var30 = enumParam438;
                    case Active(enumParam439):
                        var30 = enumParam439;
                    case Talisman(enumParam440):
                        var30 = enumParam440;
                    case BagItem(enumParam441):
                        var30 = enumParam441;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam442):
                        var30 = enumParam442;
                    case PreciousLoot(enumParam443):
                        var30 = enumParam443;
                    case Meta(enumParam444):
                        var30 = enumParam444;
                    case Perk(enumParam445):
                        var30 = enumParam445;
                    case Skin(enumParam446):
                        var30 = enumParam446;
                    case Head(enumParam447):
                        var30 = enumParam447;
                    case Aspect(enumParam448):
                        var30 = enumParam448;
                    case BossRushStatueUnlock(enumParam449):
                        var30 = enumParam449;
                }
                item5._itemData = dataItem3.byId.get(var30);
            }
            var224 = item5._itemData;
        }
        var propsPrct: Null<Float> = var224.props.prct;
        if (this.item == null) {
            var252 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam450):
                        var30 = enumParam450;
                    case Active(enumParam451):
                        var30 = enumParam451;
                    case Talisman(enumParam452):
                        var30 = enumParam452;
                    case BagItem(enumParam453):
                        var30 = enumParam453;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam454):
                        var30 = enumParam454;
                    case PreciousLoot(enumParam455):
                        var30 = enumParam455;
                    case Meta(enumParam456):
                        var30 = enumParam456;
                    case Perk(enumParam457):
                        var30 = enumParam457;
                    case Skin(enumParam458):
                        var30 = enumParam458;
                    case Head(enumParam459):
                        var30 = enumParam459;
                    case Aspect(enumParam460):
                        var30 = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        var30 = enumParam461;
                }
                item6._itemData = dataItem4.byId.get(var30);
            }
            var252 = item6._itemData;
        }
        var var282: Float = cast(propsPrct, Float) + cast(var252.commonProps.customScaling, Float) * (tier - 1);
        if (this.item == null) {
            var46 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam462):
                        var30 = enumParam462;
                    case Active(enumParam463):
                        var30 = enumParam463;
                    case Talisman(enumParam464):
                        var30 = enumParam464;
                    case BagItem(enumParam465):
                        var30 = enumParam465;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam466):
                        var30 = enumParam466;
                    case PreciousLoot(enumParam467):
                        var30 = enumParam467;
                    case Meta(enumParam468):
                        var30 = enumParam468;
                    case Perk(enumParam469):
                        var30 = enumParam469;
                    case Skin(enumParam470):
                        var30 = enumParam470;
                    case Head(enumParam471):
                        var30 = enumParam471;
                    case Aspect(enumParam472):
                        var30 = enumParam472;
                    case BossRushStatueUnlock(enumParam473):
                        var30 = enumParam473;
                }
                item7._itemData = dataItem5.byId.get(var30);
            }
            var46 = item7._itemData;
        }
        var propsPrct2: Float = cast(var46.props.prct, Float);
        if (this.item == null) {
            var47 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                dataItem6 = Data.item;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam474):
                        var30 = enumParam474;
                    case Active(enumParam475):
                        var30 = enumParam475;
                    case Talisman(enumParam476):
                        var30 = enumParam476;
                    case BagItem(enumParam477):
                        var30 = enumParam477;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam478):
                        var30 = enumParam478;
                    case PreciousLoot(enumParam479):
                        var30 = enumParam479;
                    case Meta(enumParam480):
                        var30 = enumParam480;
                    case Perk(enumParam481):
                        var30 = enumParam481;
                    case Skin(enumParam482):
                        var30 = enumParam482;
                    case Head(enumParam483):
                        var30 = enumParam483;
                    case Aspect(enumParam484):
                        var30 = enumParam484;
                    case BossRushStatueUnlock(enumParam485):
                        var30 = enumParam485;
                }
                item8._itemData = dataItem6.byId.get(var30);
            }
            var47 = item8._itemData;
        }
        var commonPropsScaledValueCap: Float = cast(var47.commonProps.scaledValueCap, Float);
        if (var282 < propsPrct2) {
            bonus = propsPrct2;
        } else {
            if (commonPropsScaledValueCap < var282) {
                bonus = commonPropsScaledValueCap;
            } else {
                bonus = var282;
            }
        }
        if (this.item == null) {
            var49 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                dataItem7 = Data.item;
                kind8 = item9.kind;
                switch (kind8) {
                    case Weapon(enumParam486):
                        var30 = enumParam486;
                    case Active(enumParam487):
                        var30 = enumParam487;
                    case Talisman(enumParam488):
                        var30 = enumParam488;
                    case BagItem(enumParam489):
                        var30 = enumParam489;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam490):
                        var30 = enumParam490;
                    case PreciousLoot(enumParam491):
                        var30 = enumParam491;
                    case Meta(enumParam492):
                        var30 = enumParam492;
                    case Perk(enumParam493):
                        var30 = enumParam493;
                    case Skin(enumParam494):
                        var30 = enumParam494;
                    case Head(enumParam495):
                        var30 = enumParam495;
                    case Aspect(enumParam496):
                        var30 = enumParam496;
                    case BossRushStatueUnlock(enumParam497):
                        var30 = enumParam497;
                }
                item9._itemData = dataItem7.byId.get(var30);
            }
            var49 = item9._itemData;
        }
        this_.setAffectS(113, cast(var49.props.duration2, Float), bonus, null);
        if (Std.is(this_.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
            (cast this_.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(113, cast this.item.affixes);
        }
        if (this.item == null) {
            var54 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                dataItem8 = Data.item;
                kind9 = item10.kind;
                switch (kind9) {
                    case Weapon(enumParam498):
                        var30 = enumParam498;
                    case Active(enumParam499):
                        var30 = enumParam499;
                    case Talisman(enumParam500):
                        var30 = enumParam500;
                    case BagItem(enumParam501):
                        var30 = enumParam501;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam502):
                        var30 = enumParam502;
                    case PreciousLoot(enumParam503):
                        var30 = enumParam503;
                    case Meta(enumParam504):
                        var30 = enumParam504;
                    case Perk(enumParam505):
                        var30 = enumParam505;
                    case Skin(enumParam506):
                        var30 = enumParam506;
                    case Head(enumParam507):
                        var30 = enumParam507;
                    case Aspect(enumParam508):
                        var30 = enumParam508;
                    case BossRushStatueUnlock(enumParam509):
                        var30 = enumParam509;
                }
                item10._itemData = dataItem8.byId.get(var30);
            }
            var54 = item10._itemData;
        }
        var var407: Float = cast(var54.props.lock, Float) * this_.getDiminishingFactor(21, 3, 10, null);
        this_.setAffectS(9, var407, 0.0, null);
        return;
    };
        chain.onRetractComplete = (this_) -> {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String = "";
        if (this_ && this.hookedEntity != null) {
            var hookedEntity2: Entity = this.hookedEntity;
            if (this.item == null) {
                var6 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam53):
                            var12 = enumParam53;
                        case Active(enumParam54):
                            var12 = enumParam54;
                        case Talisman(enumParam55):
                            var12 = enumParam55;
                        case BagItem(enumParam56):
                            var12 = enumParam56;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam57):
                            var12 = enumParam57;
                        case PreciousLoot(enumParam58):
                            var12 = enumParam58;
                        case Meta(enumParam59):
                            var12 = enumParam59;
                        case Perk(enumParam60):
                            var12 = enumParam60;
                        case Skin(enumParam61):
                            var12 = enumParam61;
                        case Head(enumParam62):
                            var12 = enumParam62;
                        case Aspect(enumParam63):
                            var12 = enumParam63;
                        case BossRushStatueUnlock(enumParam64):
                            var12 = enumParam64;
                    }
                    item3._itemData = dataItem.byId.get(var12);
                }
                var6 = item3._itemData;
            }
            hookedEntity2.setAffectS(8, cast(var6.props.duration, Float) * this.hookedEntity.getDiminishingFactor(4, 1, 5, null), 0.0, null);
        }
        this.hookedEntity = null;
        this.destroyChain(chain);
        return;
    };
        chain.onRetractStart = () -> {
        if (chain.hooked == null) {
            this.destroyChain(chain);
        }
        return;
    };
        chain.onUpdateCb = () -> {
        var var6: Float;
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (hookSource == null) {
            var6 = 99999.0;
        } else {
            var var20: Float = (owner2.cx + owner2.xr) * 24.0;
            var var28: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
            var var36: Float = (hookSource.cx + hookSource.xr) * 24.0;
            var var47: Float = (hookSource.cy + hookSource.yr) * 24.0 - hookSource.hei * 0.5;
            var6 = Math.sqrt((var20 - var36) * (var20 - var36) + (var28 - var47) * (var28 - var47));
        }
        if (var6 > 36.0) {
            chain.visible = false;
        }
        return;
    };
        chain.onReachWall = () -> {
        var var15: Bool;
        var var70: Bool;
        var entityCx: Int;
        var var24: tool.HookChain;
        var owner3: Entity;
        var shootX: Float;
        var var78: tool.HookChain;
        var dir3: Int;
        var dir2: Float;
        var var80: tool.HookChain;
        var maxChainLength2: Float;
        var var81: Float;
        var var82: tool.HookChain;
        var ratio2: Float;
        var var28: Bool;
        var closeDir: Int;
        var nearEntityCx: Int;
        var var124: tool.HookChain;
        var owner4: Entity;
        var ownerShootX: Float;
        var var126: tool.HookChain;
        var dir4: Int;
        var dir5: Float;
        var var129: tool.HookChain;
        var maxChainLength3: Float;
        var var130: Float;
        var var131: tool.HookChain;
        var ratio3: Float;
        this.hasReachedSomething = true;
        var owner2: Entity = this.owner;
        if (owner2._level != null) {
            var kind10: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var15 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var15 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (kind10 != null) {
                        var15 = infosFlagsProps.gameplayFlags & 1 << cast(kind10, Int) != 0;
                    } else {
                        if (null != null) {
                            var15 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var15 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var70 = !var15;
        } else {
            var70 = true;
        }
        if (var70) {
            return;
        }
        for (entity in this.owner._level.listCurrentQuadElements) {
            entityCx = entity.cx;
            var24 = chain;
            owner3 = var24.owner;
            shootX = var24.owner.get_shootX();
            var78 = chain;
            dir3 = var78.dir;
            dir2 = var78.dir;
            var80 = chain;
            maxChainLength2 = var80.maxChainLength;
            var81 = dir2 * var80.maxChainLength;
            var82 = chain;
            ratio2 = var82.ratio;
            var28 = entityCx == Std.int((shootX + var81 * var82.ratio) / 24.0) && entity.cy == Std.int(chain.owner.get_shootY() / 24.0);
            if (var28) {
                tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), 1, null, entity);
                closeDir = ((chain.owner.get_shootY() * 0.041666666666666664) % 1.0 <= 0.3 ? -1 : ((chain.owner.get_shootY() * 0.041666666666666664) % 1.0 >= 0.7 ? 1 : 0));
                if (closeDir != 0) {
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        nearEntityCx = nearEntity.cx;
                        var124 = chain;
                        owner4 = var124.owner;
                        ownerShootX = var124.owner.get_shootX();
                        var126 = chain;
                        dir4 = var126.dir;
                        dir5 = var126.dir;
                        var129 = chain;
                        maxChainLength3 = var129.maxChainLength;
                        var130 = dir5 * var129.maxChainLength;
                        var131 = chain;
                        ratio3 = var131.ratio;
                        if (nearEntityCx == Std.int((ownerShootX + var130 * var131.ratio) / 24.0) && nearEntity.cy == Std.int(chain.owner.get_shootY() / 24.0) + closeDir) {
                            tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), 1, null, nearEntity);
                            break;
                        }
                    }
                }
                break;
            }
        }
        return;
    };
        chain.onReachNothing = function() {
        if (!this.hasReachedSomething) {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        }
    };
        chain.launch(a, dir);
        this.chains.push(chain);
    }

    public function destroyChain(chain: tool.HookChain): Void {
        chain.destroyed = true;
        for (c in this.chains) {
            if (!c.destroyed) {
                return;
            }
        }
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function listOfHookableEntities(): Array<en.Mob> {
        var var2: Array<en.Mob> = ([] : Array<en.Mob>);
        for (var13 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (var13._team != (cast this.owner : en.Hero)._team) {
                var2.push(var13);
            }
        }
        return var2;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "unlock") {
            (cast this.owner : en.Hero).unlockControls();
        }
    }

    public override function onDispose(): Void {
        var owner2: Entity = this.owner;
        if (owner2.life > 0 && !owner2.destroyed) {
            (cast this.owner : en.Hero).unlockControls();
        }
        super.onDispose();
        for (chain in this.chains) {
            if (chain != null && !chain.destroyed) {
                chain.destroyed = true;
            }
        }
        this.chains = null;
    }

    public override function getCLID(): Int {
        return pow.Hook.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasReachedSomething = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}

class HookSource extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Hook.HookSource);
    public static var __eclids: Array<Int> = [55318, 38538];

    public function new(source: Entity) {
        super(source._level, source.cx, source.cy);
        var var12: Int = (source.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var12) {
            this.onDirChange(var12);
        }
        this.dir = var12;
        this.hei = source.hei;
        this.radius = source.radius;
        super.set_targetable(false);
        this.bumpResistance = 1.0;
        super.disableAllPhysics();
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getCLID(): Int {
        return pow.Hook.HookSource.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return pow.Hook.HookSource.__eclids;
    }
}
