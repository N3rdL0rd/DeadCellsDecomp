// This file has been completely decompiled.
package pow;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class DiverseDeckElectro extends pow.DiverseDeck.DiverseDeckBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DiverseDeckElectro);

    public var ddLightningBalls: Array<en.DiverseDeckLightningBall>;
    public var endLightningCount: Int;
    public var legMaxOrbs: Int;
    public var posId: Int;

    public function new(o: Entity, i: tool.InventItem) {
        this.endLightningCount = 0;
        this.ddLightningBalls = ([] : Array<en.DiverseDeckLightningBall>);
        super(o, i);
    }

    public override function init(): Void {
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.add(this.onSkillActivated, null, null, null);
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: String;
        if (this.item == null) {
            var12 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam53):
                        var18 = enumParam53;
                    case Active(enumParam54):
                        var18 = enumParam54;
                    case Talisman(enumParam55):
                        var18 = enumParam55;
                    case BagItem(enumParam56):
                        var18 = enumParam56;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam57):
                        var18 = enumParam57;
                    case PreciousLoot(enumParam58):
                        var18 = enumParam58;
                    case Meta(enumParam59):
                        var18 = enumParam59;
                    case Perk(enumParam60):
                        var18 = enumParam60;
                    case Skin(enumParam61):
                        var18 = enumParam61;
                    case Head(enumParam62):
                        var18 = enumParam62;
                    case Aspect(enumParam63):
                        var18 = enumParam63;
                    case BossRushStatueUnlock(enumParam64):
                        var18 = enumParam64;
                }
                item3._itemData = dataItem.byId.get(var18);
            }
            var12 = item3._itemData;
        }
        this.endLightningCount = Std.int(cast(var12.props.count, Int));
        this.legMaxOrbs = Std.int(cast((cast Data.affix.byId.get("Upgraded_Elec") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.count, Int));
        this.initBalls();
    }

    public override function onLevelChanged(lvl: pr.Level): Void {
        super.onLevelChanged(lvl);
        this.initBalls();
    }

    public function initBalls(): Void {
        var ddLightningBalls2: Array<en.DiverseDeckLightningBall>;
        var var48: pr.Level;
        var ownerCx: Int;
        var ownerCy: Int;
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var29: String;
        var diverseDeckLightningBall: en.DiverseDeckLightningBall;
        if (this.ddLightningBalls.length < this.endLightningCount) {
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/orb_slaythespire.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
        for (dd in this.ddLightningBalls) {
            dd.destroy();
        }
        this.ddLightningBalls = ([] : Array<en.DiverseDeckLightningBall>);
        var endLightningCount2: Int = this.endLightningCount;
        for (i in 0...endLightningCount2) {
            ddLightningBalls2 = cast this.ddLightningBalls;
            var48 = this.owner._level;
            ownerCx = this.owner.cx;
            ownerCy = this.owner.cy;
            if (this.item == null) {
                var24 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam77):
                            var29 = enumParam77;
                        case Active(enumParam78):
                            var29 = enumParam78;
                        case Talisman(enumParam79):
                            var29 = enumParam79;
                        case BagItem(enumParam80):
                            var29 = enumParam80;
                        case __D_Passive:
                            var29 = null;
                        case Consumable(enumParam81):
                            var29 = enumParam81;
                        case PreciousLoot(enumParam82):
                            var29 = enumParam82;
                        case Meta(enumParam83):
                            var29 = enumParam83;
                        case Perk(enumParam84):
                            var29 = enumParam84;
                        case Skin(enumParam85):
                            var29 = enumParam85;
                        case Head(enumParam86):
                            var29 = enumParam86;
                        case Aspect(enumParam87):
                            var29 = enumParam87;
                        case BossRushStatueUnlock(enumParam88):
                            var29 = enumParam88;
                    }
                    item3._itemData = dataItem.byId.get(var29);
                }
                var24 = item3._itemData;
            }
            diverseDeckLightningBall = new en.DiverseDeckLightningBall(var48, ownerCx, ownerCy, cast(var24.props.ang, Float) / this.endLightningCount * (i + 1), this);
            diverseDeckLightningBall.init();
            ddLightningBalls2.push(diverseDeckLightningBall);
        }
    }

    public override function doPassive(): Void {
        super.doPassive();
        this.endLightningCount++;
        this.initBalls();
    }

    public override function doActive(): Void {
        var var5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            var5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam59):
                        var11 = enumParam59;
                    case Active(enumParam60):
                        var11 = enumParam60;
                    case Talisman(enumParam61):
                        var11 = enumParam61;
                    case BagItem(enumParam62):
                        var11 = enumParam62;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam63):
                        var11 = enumParam63;
                    case PreciousLoot(enumParam64):
                        var11 = enumParam64;
                    case Meta(enumParam65):
                        var11 = enumParam65;
                    case Perk(enumParam66):
                        var11 = enumParam66;
                    case Skin(enumParam67):
                        var11 = enumParam67;
                    case Head(enumParam68):
                        var11 = enumParam68;
                    case Aspect(enumParam69):
                        var11 = enumParam69;
                    case BossRushStatueUnlock(enumParam70):
                        var11 = enumParam70;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var5 = item3._itemData;
        }
        var var43: Float = Math.ffloor(cast(var5.props.tick, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(480247808);
        if (get2 != null && var43 < get2.frames && false) {
        } else {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(480247808, var43);
                    cd2.fastCheck.set(480247808, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String;
        if (this.item.posID != -1) {
            this.posId = this.item.posID;
        }
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam54):
                        var11 = enumParam54;
                    case Active(enumParam55):
                        var11 = enumParam55;
                    case Talisman(enumParam56):
                        var11 = enumParam56;
                    case BagItem(enumParam57):
                        var11 = enumParam57;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam58):
                        var11 = enumParam58;
                    case PreciousLoot(enumParam59):
                        var11 = enumParam59;
                    case Meta(enumParam60):
                        var11 = enumParam60;
                    case Perk(enumParam61):
                        var11 = enumParam61;
                    case Skin(enumParam62):
                        var11 = enumParam62;
                    case Head(enumParam63):
                        var11 = enumParam63;
                    case Aspect(enumParam64):
                        var11 = enumParam64;
                    case BossRushStatueUnlock(enumParam65):
                        var11 = enumParam65;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var6 = item3._itemData;
        }
        super.setDurationS(cast(var6.props.tick, Float) * (this.endLightningCount + 1));
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.remove(this.onSkillActivated);
        for (dd in this.ddLightningBalls) {
            dd.destroy();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var11: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var5: String = "lightning";
        if (k == "lightning") {
            this.endLightningCount--;
            if (this.endLightningCount > 0) {
                cd2 = this.cd;
                cd3 = this.cd;
                if (this.item == null) {
                    var11 = null;
                } else {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam65):
                                var5 = enumParam65;
                            case Active(enumParam66):
                                var5 = enumParam66;
                            case Talisman(enumParam67):
                                var5 = enumParam67;
                            case BagItem(enumParam68):
                                var5 = enumParam68;
                            case __D_Passive:
                                var5 = null;
                            case Consumable(enumParam69):
                                var5 = enumParam69;
                            case PreciousLoot(enumParam70):
                                var5 = enumParam70;
                            case Meta(enumParam71):
                                var5 = enumParam71;
                            case Perk(enumParam72):
                                var5 = enumParam72;
                            case Skin(enumParam73):
                                var5 = enumParam73;
                            case Head(enumParam74):
                                var5 = enumParam74;
                            case Aspect(enumParam75):
                                var5 = enumParam75;
                            case BossRushStatueUnlock(enumParam76):
                                var5 = enumParam76;
                        }
                        item3._itemData = dataItem.byId.get(var5);
                    }
                    var11 = item3._itemData;
                }
                var49 = Math.ffloor(cast(var11.props.tick, Float) * cd3.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(480247808);
                if (get2 != null && var49 < get2.frames && false) {
                } else {
                    if (var49 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(480247808, var49);
                            cd2.fastCheck.set(480247808, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            this.lightning();
        }
    }

    public function lightning(): Void {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var e: en.Mob = super.getBestClosestTarget();
        if (e != null) {
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                var7 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item4.kind;
                    switch (kind2) {
                        case Weapon(enumParam93):
                            var13 = enumParam93;
                        case Active(enumParam94):
                            var13 = enumParam94;
                        case Talisman(enumParam95):
                            var13 = enumParam95;
                        case BagItem(enumParam96):
                            var13 = enumParam96;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam97):
                            var13 = enumParam97;
                        case PreciousLoot(enumParam98):
                            var13 = enumParam98;
                        case Meta(enumParam99):
                            var13 = enumParam99;
                        case Perk(enumParam100):
                            var13 = enumParam100;
                        case Skin(enumParam101):
                            var13 = enumParam101;
                        case Head(enumParam102):
                            var13 = enumParam102;
                        case Aspect(enumParam103):
                            var13 = enumParam103;
                        case BossRushStatueUnlock(enumParam104):
                            var13 = enumParam104;
                    }
                    item4._itemData = dataItem.byId.get(var13);
                }
                var7 = item4._itemData;
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var7.props.power2);
            atk.dmgType = DamageType.Electricity;
            atk.addTag(7);
            atk.addTag(2);
            atk.addTag(14);
            tool.atk.AttackUtils.hit(atk, e);
            var var20: Null<Int> = 1;
            var var22: Null<Bool> = true;
            if (var22 == null) {
                var22 = false;
            }
            if (var20 == null) {
                var20 = 99999;
            }
            var p: HSprite = new HSprite(Assets.fxWeapon, "fxThunderSTS", 0, null);
            if (null != null) {
                null.addChild(p);
            }
            var pPivot: SpritePivot = p.pivot;
            pPivot.centerFactorX = 0.0;
            pPivot.centerFactorY = 0.0;
            pPivot.usingFactor = true;
            pPivot.isUndefined = false;
            if (null != null) {
                p.smooth = null;
            }
            p.get_anim().play("fxThunderSTS", var20, null);
            if (cast(var22, Bool)) {
                p.get_anim().killAfterPlay();
            }
            var headX: Float = e.get_headX();
            var headY: Float = e.get_headY();
            p.posChanged = true;
            p.x = headX;
            p.posChanged = true;
            p.y = headY;
            var pPivot2: SpritePivot = p.pivot;
            pPivot2.centerFactorX = 0.5;
            pPivot2.centerFactorY = 0.5;
            pPivot2.usingFactor = true;
            pPivot2.isUndefined = false;
            this.owner._level.scroller.addChildAt(p, Const.DP_FOREGROUND);
            (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.posId);
            if (!atk.isSuccess()) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(480247808);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            }
        }
    }

    public function onSkillActivated(k: String, id: Int): Void {
        var var12: Int;
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var19: String;
        var var25: Bool;
        if ((cast this.owner : en.Hero).inventory.getActiveOn(id) != this.item) {
            var endLightningCount2: Int = this.endLightningCount;
            if (this.item.hasAffix("Legendary")) {
                var12 = this.legMaxOrbs;
            } else {
                if (this.item == null) {
                    var15 = null;
                } else {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam53):
                                var19 = enumParam53;
                            case Active(enumParam54):
                                var19 = enumParam54;
                            case Talisman(enumParam55):
                                var19 = enumParam55;
                            case BagItem(enumParam56):
                                var19 = enumParam56;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam57):
                                var19 = enumParam57;
                            case PreciousLoot(enumParam58):
                                var19 = enumParam58;
                            case Meta(enumParam59):
                                var19 = enumParam59;
                            case Perk(enumParam60):
                                var19 = enumParam60;
                            case Skin(enumParam61):
                                var19 = enumParam61;
                            case Head(enumParam62):
                                var19 = enumParam62;
                            case Aspect(enumParam63):
                                var19 = enumParam63;
                            case BossRushStatueUnlock(enumParam64):
                                var19 = enumParam64;
                        }
                        item3._itemData = dataItem.byId.get(var19);
                    }
                    var15 = item3._itemData;
                }
                var12 = Std.int(cast(var15.props.limit, Float));
            }
            var25 = endLightningCount2 < var12;
        } else {
            var25 = false;
        }
        if (var25 && !Cdb.itemHasTag(Data.item.byId.get(k), "ShortCooldown")) {
            this.doPassive();
        }
    }

    public override function onDispose(): Void {
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.remove(this.onSkillActivated);
    }

    public override function getCLID(): Int {
        return pow.DiverseDeckElectro.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ddLightningBalls = ([] : Array<en.DiverseDeckLightningBall>);
        this.endLightningCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
