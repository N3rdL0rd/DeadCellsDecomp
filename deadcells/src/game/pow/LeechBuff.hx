// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;
class LeechBuff extends PassivePower {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.LeechBuff);

    public var color: Int;

    public function new(o: Entity, i: tool.InventItem) {
        this.color = 11281982;
        super(o, i);
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function doActive(): Void {
        var spd: Float = 3.0;
        var play2: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        var var56: Float = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(257949696);
        if (get2 != null && var56 < get2.frames && false) {
        } else {
            if (var56 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var56;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(257949696, var56);
                    cd2.fastCheck.set(257949696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var prctOfLifeToReduce: Float;
        var newLife: Int;
        var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var41: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var45: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var var290: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var322: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, idx);
        var var6: String = "casting";
        if (k == "casting") {
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            if (this.item == null) {
                var9 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam402):
                            var6 = enumParam402;
                        case Active(enumParam403):
                            var6 = enumParam403;
                        case Talisman(enumParam404):
                            var6 = enumParam404;
                        case BagItem(enumParam405):
                            var6 = enumParam405;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam406):
                            var6 = enumParam406;
                        case PreciousLoot(enumParam407):
                            var6 = enumParam407;
                        case Meta(enumParam408):
                            var6 = enumParam408;
                        case Perk(enumParam409):
                            var6 = enumParam409;
                        case Skin(enumParam410):
                            var6 = enumParam410;
                        case Head(enumParam411):
                            var6 = enumParam411;
                        case Aspect(enumParam412):
                            var6 = enumParam412;
                        case BossRushStatueUnlock(enumParam413):
                            var6 = enumParam413;
                    }
                    item3._itemData = dataItem.byId.get(var6);
                }
                var9 = item3._itemData;
            }
            var propsPrct: Null<Float> = var9.props.prct;
            if (this.item == null) {
                var18 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam414):
                            var6 = enumParam414;
                        case Active(enumParam415):
                            var6 = enumParam415;
                        case Talisman(enumParam416):
                            var6 = enumParam416;
                        case BagItem(enumParam417):
                            var6 = enumParam417;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam418):
                            var6 = enumParam418;
                        case PreciousLoot(enumParam419):
                            var6 = enumParam419;
                        case Meta(enumParam420):
                            var6 = enumParam420;
                        case Perk(enumParam421):
                            var6 = enumParam421;
                        case Skin(enumParam422):
                            var6 = enumParam422;
                        case Head(enumParam423):
                            var6 = enumParam423;
                        case Aspect(enumParam424):
                            var6 = enumParam424;
                        case BossRushStatueUnlock(enumParam425):
                            var6 = enumParam425;
                    }
                    item4._itemData = dataItem2.byId.get(var6);
                }
                var18 = item4._itemData;
            }
            var var109: Float = cast(propsPrct, Float) - cast(var18.commonProps.customScaling, Float) * (tier - 1);
            if (this.item == null) {
                var25 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam426):
                            var6 = enumParam426;
                        case Active(enumParam427):
                            var6 = enumParam427;
                        case Talisman(enumParam428):
                            var6 = enumParam428;
                        case BagItem(enumParam429):
                            var6 = enumParam429;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam430):
                            var6 = enumParam430;
                        case PreciousLoot(enumParam431):
                            var6 = enumParam431;
                        case Meta(enumParam432):
                            var6 = enumParam432;
                        case Perk(enumParam433):
                            var6 = enumParam433;
                        case Skin(enumParam434):
                            var6 = enumParam434;
                        case Head(enumParam435):
                            var6 = enumParam435;
                        case Aspect(enumParam436):
                            var6 = enumParam436;
                        case BossRushStatueUnlock(enumParam437):
                            var6 = enumParam437;
                    }
                    item5._itemData = dataItem3.byId.get(var6);
                }
                var25 = item5._itemData;
            }
            var commonPropsScaledValueCap: Float = cast(var25.commonProps.scaledValueCap, Float);
            if (this.item == null) {
                var26 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam438):
                            var6 = enumParam438;
                        case Active(enumParam439):
                            var6 = enumParam439;
                        case Talisman(enumParam440):
                            var6 = enumParam440;
                        case BagItem(enumParam441):
                            var6 = enumParam441;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam442):
                            var6 = enumParam442;
                        case PreciousLoot(enumParam443):
                            var6 = enumParam443;
                        case Meta(enumParam444):
                            var6 = enumParam444;
                        case Perk(enumParam445):
                            var6 = enumParam445;
                        case Skin(enumParam446):
                            var6 = enumParam446;
                        case Head(enumParam447):
                            var6 = enumParam447;
                        case Aspect(enumParam448):
                            var6 = enumParam448;
                        case BossRushStatueUnlock(enumParam449):
                            var6 = enumParam449;
                    }
                    item6._itemData = dataItem4.byId.get(var6);
                }
                var26 = item6._itemData;
            }
            var propsPrct2: Float = cast(var26.props.prct, Float);
            if (var109 < commonPropsScaledValueCap) {
                prctOfLifeToReduce = commonPropsScaledValueCap;
            } else {
                if (propsPrct2 < var109) {
                    prctOfLifeToReduce = propsPrct2;
                } else {
                    prctOfLifeToReduce = var109;
                }
            }
            var var168: Int = Std.int(this.owner.life - this.owner.maxLife * prctOfLifeToReduce);
            var ownerMaxLife: Int = this.owner.maxLife;
            if (var168 < 1) {
                newLife = 1;
            } else {
                if (ownerMaxLife < var168) {
                    newLife = ownerMaxLife;
                } else {
                    newLife = var168;
                }
            }
            (cast this.owner : en.Hero).setLifeAndRally(newLife, newLife);
            var owner4: Entity = this.owner;
            owner4.customStatuses.remove("affectLeech");
            owner4.refreshIcons();
            owner4.customStatuses.push("affectLeech");
            owner4.refreshIcons();
            var owner5: Entity = this.owner;
            if (this.item == null) {
                var38 = null;
            } else {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam450):
                            var6 = enumParam450;
                        case Active(enumParam451):
                            var6 = enumParam451;
                        case Talisman(enumParam452):
                            var6 = enumParam452;
                        case BagItem(enumParam453):
                            var6 = enumParam453;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam454):
                            var6 = enumParam454;
                        case PreciousLoot(enumParam455):
                            var6 = enumParam455;
                        case Meta(enumParam456):
                            var6 = enumParam456;
                        case Perk(enumParam457):
                            var6 = enumParam457;
                        case Skin(enumParam458):
                            var6 = enumParam458;
                        case Head(enumParam459):
                            var6 = enumParam459;
                        case Aspect(enumParam460):
                            var6 = enumParam460;
                        case BossRushStatueUnlock(enumParam461):
                            var6 = enumParam461;
                    }
                    item7._itemData = dataItem5.byId.get(var6);
                }
                var38 = item7._itemData;
            }
            owner5.setAffectS(28, cast(var38.props.duration, Float));
            var owner2: Entity = this.owner;
            if (this.item == null) {
                var41 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam462):
                            var6 = enumParam462;
                        case Active(enumParam463):
                            var6 = enumParam463;
                        case Talisman(enumParam464):
                            var6 = enumParam464;
                        case BagItem(enumParam465):
                            var6 = enumParam465;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam466):
                            var6 = enumParam466;
                        case PreciousLoot(enumParam467):
                            var6 = enumParam467;
                        case Meta(enumParam468):
                            var6 = enumParam468;
                        case Perk(enumParam469):
                            var6 = enumParam469;
                        case Skin(enumParam470):
                            var6 = enumParam470;
                        case Head(enumParam471):
                            var6 = enumParam471;
                        case Aspect(enumParam472):
                            var6 = enumParam472;
                        case BossRushStatueUnlock(enumParam473):
                            var6 = enumParam473;
                    }
                    item8._itemData = dataItem6.byId.get(var6);
                }
                var41 = item8._itemData;
            }
            owner2.setAffectS(78, cast(var41.props.duration2, Float));
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            if (this.item == null) {
                var45 = null;
            } else {
                item9 = this.item;
                if (item9._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item9.kind;
                    switch (kind8) {
                        case Weapon(enumParam474):
                            var6 = enumParam474;
                        case Active(enumParam475):
                            var6 = enumParam475;
                        case Talisman(enumParam476):
                            var6 = enumParam476;
                        case BagItem(enumParam477):
                            var6 = enumParam477;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam478):
                            var6 = enumParam478;
                        case PreciousLoot(enumParam479):
                            var6 = enumParam479;
                        case Meta(enumParam480):
                            var6 = enumParam480;
                        case Perk(enumParam481):
                            var6 = enumParam481;
                        case Skin(enumParam482):
                            var6 = enumParam482;
                        case Head(enumParam483):
                            var6 = enumParam483;
                        case Aspect(enumParam484):
                            var6 = enumParam484;
                        case BossRushStatueUnlock(enumParam485):
                            var6 = enumParam485;
                    }
                    item9._itemData = dataItem7.byId.get(var6);
                }
                var45 = item9._itemData;
            }
            var var267: Float = Math.ffloor(cast(var45.props.duration2, Float) * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(245366784);
            if (get2 != null && var267 < get2.frames && false) {
            } else {
                if (var267 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var267;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(245366784, var267);
                        cd2.fastCheck.set(245366784, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            if (this.item.hasAffix("EternalHunger")) {
                cd4 = this.cd;
                cd5 = this.cd;
                if (this.item == null) {
                    var290 = null;
                } else {
                    item10 = this.item;
                    if (item10._itemData == null) {
                        dataItem8 = Data.item;
                        kind9 = item10.kind;
                        switch (kind9) {
                            case Weapon(enumParam486):
                                var6 = enumParam486;
                            case Active(enumParam487):
                                var6 = enumParam487;
                            case Talisman(enumParam488):
                                var6 = enumParam488;
                            case BagItem(enumParam489):
                                var6 = enumParam489;
                            case __D_Passive:
                                var6 = null;
                            case Consumable(enumParam490):
                                var6 = enumParam490;
                            case PreciousLoot(enumParam491):
                                var6 = enumParam491;
                            case Meta(enumParam492):
                                var6 = enumParam492;
                            case Perk(enumParam493):
                                var6 = enumParam493;
                            case Skin(enumParam494):
                                var6 = enumParam494;
                            case Head(enumParam495):
                                var6 = enumParam495;
                            case Aspect(enumParam496):
                                var6 = enumParam496;
                            case BossRushStatueUnlock(enumParam497):
                                var6 = enumParam497;
                        }
                        item10._itemData = dataItem8.byId.get(var6);
                    }
                    var290 = item10._itemData;
                }
                var322 = Math.ffloor(cast(var290.props.duration2, Float) * cd5.baseFps * 1000.0) / 1000.0;
                get3 = cd4.fastCheck.get(243269632);
                if (get3 != null && var322 < get3.frames && false) {
                } else {
                    if (var322 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd4.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd4.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var322;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(243269632, var322);
                            cd4.fastCheck.set(243269632, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
            }
            Boot.ME.slowMo(1.0, 0.5, null, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames2: Float = super.secToFrames(0.2);
            if (secToFrames2 > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames2;
                }
            }
            this.owner._level.fx.customMask(this.color, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner6: Entity = this.owner;
            var owner3: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner6.cx + owner6.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.color, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, null, null);
        }
    }

    public function onOwnerAttackResultDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (this.cd.fastCheck.exists(243269632) && this.item.hasAffix("EternalHunger") && target.life <= 0 && Std.is(target, en.Mob) && !(cast target : en.Mob).isTrashMob()) {
            var affInf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("EternalHunger");
            this.owner.setAffectS(78, this.owner.getHighestAffectDurationS(78) + cast(affInf.props.duration, Float));
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var get2: tool.Cooldown.CdInst = (cast this.owner : en.Hero).cd.fastCheck.get(245366784);
            var var59: Float;
            if (get2 == null) {
                var59 = 0.0;
            } else {
                var59 = get2.frames;
            }
            var var74: Float = Math.ffloor((var59 / (cast this.owner : en.Hero).cd.baseFps + cast(affInf.props.duration, Float)) * cd2.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(245366784);
            if (get3 != null && var74 < get3.frames && false) {
            } else {
                if (var74 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var74;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(245366784, var74);
                        cd3.fastCheck.set(245366784, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(243269632);
            var var98: Float;
            if (get4 == null) {
                var98 = 0.0;
            } else {
                var98 = get4.frames;
            }
            var var112: Float = Math.ffloor((var98 / this.cd.baseFps + cast(affInf.props.duration, Float)) * cd5.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(243269632);
            if (get5 != null && var112 < get5.frames && false) {
            } else {
                if (var112 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd4.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var112;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(243269632, var112);
                        cd4.fastCheck.set(243269632, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            var owner2: Entity = this.owner;
            var owner3: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.color, 192.0, 0.5, 0.3, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, false, null);
        }
    }

    public override function kill(onActive: Bool): Void {
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.kill(onActive);
    }

    public override function getCLID(): Int {
        return pow.LeechBuff.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.LeechBuff.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 11281982;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = v;
    }
}
