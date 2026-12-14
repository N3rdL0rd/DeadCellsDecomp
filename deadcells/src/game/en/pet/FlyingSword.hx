// This file has been completely decompiled.
package en.pet;

import cine.FlyingSwordJealous;
import cine.dlcp.FlyingSwordJealousCat;
import level.LevelAudio;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_15583 {
    Ctx(arg0: OldSkill, arg1: Array<Float>, arg2: Array<Float>, arg3: en.pet.FlyingSword);
}

enum __ClosureCtx_15585 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: Int, arg2: OldSkill, arg3: Array<Float>, arg4: en.pet.FlyingSword);
}

class FlyingSword extends en.Pet {
    public static var __eclids: Array<Int> = [43084, 48197, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.pet.FlyingSword);

    public var fxColor: Int;
    public var onFront: Bool;
    public var move: tool.mv.MvFly;
    public var offsetX: Float;
    public var offsetY: Float;
    public var backOrForth: Bool;
    public var weaponInfos: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<Dynamic>; };
    public var currentPetToKill: Entity;
    public var attackList: Array<OldSkill>;
    public var currentAttackId: Int;
    public var nextAttackId: Int;
    public var compositeAreas: Array<Array<Dynamic>>;
    public var replacedWeaponItem: tool.InventItem;
    public var replacedWeapon: tool.Cooldown.Weapon;
    public var weaponItem: tool.InventItem;
    public var appearDeck: Array<String>;
    public var killedPetDeck: Array<String>;
    public var smallTalkDeck: Array<String>;
    public var impatientDeck: Array<String>;
    public var disappearDeck: Array<String>;
    public var grabDeck: Array<String>;
    public var releaseDeck: Array<String>;
    public var attackUnmarkedDeck: Array<String>;
    public var attackConsumeDeck: Array<String>;
    public var attackFullMarkedDeck: Array<String>;
    public var parentHitMarkedDeck: Array<String>;
    public var parentHitNoMarkedDeck: Array<String>;
    public var parentHitFullMarkDeck: Array<String>;
    public var petCount: Int;
    public var savedDepopCd: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var cdInst: tool.Cooldown.CdInst;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        this.savedDepopCd = 0.0;
        this.offsetY = -24.0;
        this.offsetX = 72.0;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam101):
                        var16 = enumParam101;
                    case Active(enumParam102):
                        var16 = enumParam102;
                    case Talisman(enumParam103):
                        var16 = enumParam103;
                    case BagItem(enumParam104):
                        var16 = enumParam104;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam105):
                        var16 = enumParam105;
                    case PreciousLoot(enumParam106):
                        var16 = enumParam106;
                    case Meta(enumParam107):
                        var16 = enumParam107;
                    case Perk(enumParam108):
                        var16 = enumParam108;
                    case Skin(enumParam109):
                        var16 = enumParam109;
                    case Head(enumParam110):
                        var16 = enumParam110;
                    case Aspect(enumParam111):
                        var16 = enumParam111;
                    case BossRushStatueUnlock(enumParam112):
                        var16 = enumParam112;
                }
                item3._itemData = dataItem.byId.get(var16);
            }
            var19 = item3._itemData;
            this._baseInfCache = var19;
        } else {
            var19 = this._baseInfCache;
        }
        var propsFrict: Null<Float> = var19.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        var var54: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(689963008);
        if (get2 == null || var54 >= get2.frames || !false) {
            if (var54 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var54;
                } else {
                    cdInst = new tool.Cooldown.CdInst(689963008, var54);
                    cd2.fastCheck.set(689963008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!this.item.hasAffix("DurabilityUp")) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam113):
                            var16 = enumParam113;
                        case Active(enumParam114):
                            var16 = enumParam114;
                        case Talisman(enumParam115):
                            var16 = enumParam115;
                        case BagItem(enumParam116):
                            var16 = enumParam116;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam117):
                            var16 = enumParam117;
                        case PreciousLoot(enumParam118):
                            var16 = enumParam118;
                        case Meta(enumParam119):
                            var16 = enumParam119;
                        case Perk(enumParam120):
                            var16 = enumParam120;
                        case Skin(enumParam121):
                            var16 = enumParam121;
                        case Head(enumParam122):
                            var16 = enumParam122;
                        case Aspect(enumParam123):
                            var16 = enumParam123;
                        case BossRushStatueUnlock(enumParam124):
                            var16 = enumParam124;
                    }
                    item4._itemData = dataItem2.byId.get(var16);
                }
                var31 = item4._itemData;
                this._baseInfCache = var31;
            } else {
                var31 = this._baseInfCache;
            }
            this.setDepopTimer(cast(var31.props.duration2, Float));
        }
        this.canBePet = true;
        this.petCount = 0;
    }

    public override function initGfx(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var99: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var147: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var41: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FlyingSword.atlas");
        var var6: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var var19: String = "atlas/FlyingSword0_n.png";
        super.initSprite(get2, "idle", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FlyingSword0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        if (!this.aiLocked()) {
            return this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0) || this.isImpatient();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> this.target == null, true, null);
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam183):
                        var19 = enumParam183;
                    case Active(enumParam184):
                        var19 = enumParam184;
                    case Talisman(enumParam185):
                        var19 = enumParam185;
                    case BagItem(enumParam186):
                        var19 = enumParam186;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam187):
                        var19 = enumParam187;
                    case PreciousLoot(enumParam188):
                        var19 = enumParam188;
                    case Meta(enumParam189):
                        var19 = enumParam189;
                    case Perk(enumParam190):
                        var19 = enumParam190;
                    case Skin(enumParam191):
                        var19 = enumParam191;
                    case Head(enumParam192):
                        var19 = enumParam192;
                    case Aspect(enumParam193):
                        var19 = enumParam193;
                    case BossRushStatueUnlock(enumParam194):
                        var19 = enumParam194;
                }
                item3._itemData = dataItem.byId.get(var19);
            }
            var34 = item3._itemData;
            this._baseInfCache = var34;
        } else {
            var34 = this._baseInfCache;
        }
        var propsColor: Null<Int> = var34.props.color;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam195):
                        var19 = enumParam195;
                    case Active(enumParam196):
                        var19 = enumParam196;
                    case Talisman(enumParam197):
                        var19 = enumParam197;
                    case BagItem(enumParam198):
                        var19 = enumParam198;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam199):
                        var19 = enumParam199;
                    case PreciousLoot(enumParam200):
                        var19 = enumParam200;
                    case Meta(enumParam201):
                        var19 = enumParam201;
                    case Perk(enumParam202):
                        var19 = enumParam202;
                    case Skin(enumParam203):
                        var19 = enumParam203;
                    case Head(enumParam204):
                        var19 = enumParam204;
                    case Aspect(enumParam205):
                        var19 = enumParam205;
                    case BossRushStatueUnlock(enumParam206):
                        var19 = enumParam206;
                }
                item4._itemData = dataItem2.byId.get(var19);
            }
            var36 = item4._itemData;
            this._baseInfCache = var36;
        } else {
            var36 = this._baseInfCache;
        }
        super.setGlowColor(cast(propsColor, Int), var36.props.color2, null, null);
        if (this._buffedInfCache != null) {
            var99 = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam207):
                            var19 = enumParam207;
                        case Active(enumParam208):
                            var19 = enumParam208;
                        case Talisman(enumParam209):
                            var19 = enumParam209;
                        case BagItem(enumParam210):
                            var19 = enumParam210;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam211):
                            var19 = enumParam211;
                        case PreciousLoot(enumParam212):
                            var19 = enumParam212;
                        case Meta(enumParam213):
                            var19 = enumParam213;
                        case Perk(enumParam214):
                            var19 = enumParam214;
                        case Skin(enumParam215):
                            var19 = enumParam215;
                        case Head(enumParam216):
                            var19 = enumParam216;
                        case Aspect(enumParam217):
                            var19 = enumParam217;
                        case BossRushStatueUnlock(enumParam218):
                            var19 = enumParam218;
                    }
                    item5._itemData = dataItem3.byId.get(var19);
                }
                var39 = item5._itemData;
                this._baseInfCache = var39;
            } else {
                var39 = this._baseInfCache;
            }
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = var39.commonProps;
            var item6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = (commonProps2 : Data.Item_commonProps).item;
            if (item6 == null) {
                if (this._baseInfCache == null) {
                    item7 = this.item;
                    if (item7._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = item7.kind;
                        switch (kind5) {
                            case Weapon(enumParam219):
                                var19 = enumParam219;
                            case Active(enumParam220):
                                var19 = enumParam220;
                            case Talisman(enumParam221):
                                var19 = enumParam221;
                            case BagItem(enumParam222):
                                var19 = enumParam222;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam223):
                                var19 = enumParam223;
                            case PreciousLoot(enumParam224):
                                var19 = enumParam224;
                            case Meta(enumParam225):
                                var19 = enumParam225;
                            case Perk(enumParam226):
                                var19 = enumParam226;
                            case Skin(enumParam227):
                                var19 = enumParam227;
                            case Head(enumParam228):
                                var19 = enumParam228;
                            case Aspect(enumParam229):
                                var19 = enumParam229;
                            case BossRushStatueUnlock(enumParam230):
                                var19 = enumParam230;
                        }
                        item7._itemData = dataItem4.byId.get(var19);
                    }
                    var147 = item7._itemData;
                    this._baseInfCache = var147;
                    var99 = var147;
                } else {
                    var99 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item8.kind;
                        switch (kind6) {
                            case Weapon(enumParam231):
                                var19 = enumParam231;
                            case Active(enumParam232):
                                var19 = enumParam232;
                            case Talisman(enumParam233):
                                var19 = enumParam233;
                            case BagItem(enumParam234):
                                var19 = enumParam234;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam235):
                                var19 = enumParam235;
                            case PreciousLoot(enumParam236):
                                var19 = enumParam236;
                            case Meta(enumParam237):
                                var19 = enumParam237;
                            case Perk(enumParam238):
                                var19 = enumParam238;
                            case Skin(enumParam239):
                                var19 = enumParam239;
                            case Head(enumParam240):
                                var19 = enumParam240;
                            case Aspect(enumParam241):
                                var19 = enumParam241;
                            case BossRushStatueUnlock(enumParam242):
                                var19 = enumParam242;
                        }
                        item8._itemData = dataItem5.byId.get(var19);
                    }
                    var41 = item8._itemData;
                    this._baseInfCache = var41;
                } else {
                    var41 = this._baseInfCache;
                }
                commonProps3 = var41.commonProps;
                item9 = (commonProps3 : Data.Item_commonProps).item;
                this._buffedInfCache = item9;
                var99 = item9;
            }
        }
        this.fxColor = cast(var99.props.color, Int);
        this.onFront = false;
        super.set_easeSpritePos(true);
        super.setDepth(Const.DP_FOREGROUND);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function initSayDeck(): Void {
        var var2: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        var2[0] = GetText.inlineL113(langT, "I hope you have food for me. || Flying sword voiceline: When invoked.", null);
        var langT2: GetText = Lang.t;
        var2[1] = GetText.inlineL113(langT2, "*yawn* ... Why did you wake me up for? || Flying sword voiceline: When invoked.", null);
        var langT3: GetText = Lang.t;
        var2[2] = GetText.inlineL113(langT3, "We're fighting? Who? Ah, doesn't matter! || Flying sword voiceline: When invoked.", null);
        var langT4: GetText = Lang.t;
        var2[3] = GetText.inlineL113(langT4, "Où tu étais ? Et avec qui ? || Flying sword voiceline: When invoked.", null);
        var langT5: GetText = Lang.t;
        var2[4] = GetText.inlineL113(langT5, "I missed you so much. || Flying sword voiceline: When invoked.", null);
        var langT6: GetText = Lang.t;
        var2[5] = GetText.inlineL113(langT6, "I’m not letting you out of my sight ever again. || Flying sword voiceline: When invoked.", null);
        var langT7: GetText = Lang.t;
        var2[6] = GetText.inlineL113(langT7, "It’s just me and you from now on. || Flying sword voiceline: When invoked.", null);
        var langT8: GetText = Lang.t;
        var2[7] = GetText.inlineL113(langT8, "It’s so much better when we’re together. || Flying sword voiceline: When invoked.", null);
        this.appearDeck = cast hl.types.ArrayObj.alloc(var2);
        var var56: hl.NativeArray<String> = new hl.NativeArray<String>(1);
        var langT9: GetText = Lang.t;
        var56[0] = GetText.inlineL113(langT9, "DLC3 Jealous FlyingSword just killed a pet : Is there something wrong ?", null);
        this.killedPetDeck = cast hl.types.ArrayObj.alloc(var56);
        var var66: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT10: GetText = Lang.t;
        var66[0] = GetText.inlineL113(langT10, "I feel like the island changed a bit... No, I must be imagining things. || Flying sword voiceline: Small talk.", null);
        var langT11: GetText = Lang.t;
        var66[1] = GetText.inlineL113(langT11, "The last monster was kinda spicy... || Flying sword voiceline: Small talk.", null);
        var langT12: GetText = Lang.t;
        var66[2] = GetText.inlineL113(langT12, "At least the landscape is pretty. || Flying sword voiceline: Small talk.", null);
        var langT13: GetText = Lang.t;
        var66[3] = GetText.inlineL113(langT13, "I'm glad I don't have a sense of smell. || Flying sword voiceline: Small talk.", null);
        this.smallTalkDeck = cast hl.types.ArrayObj.alloc(var66);
        var var94: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT14: GetText = Lang.t;
        var94[0] = GetText.inlineL113(langT14, "Come on, hit something! || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        var langT15: GetText = Lang.t;
        var94[1] = GetText.inlineL113(langT15, "I'm boooored... || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        var langT16: GetText = Lang.t;
        var94[2] = GetText.inlineL113(langT16, "Give me monsters!!! || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        var langT17: GetText = Lang.t;
        var94[3] = GetText.inlineL113(langT17, "Where's the fight ? || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        this.impatientDeck = cast hl.types.ArrayObj.alloc(var94);
        var var122: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT18: GetText = Lang.t;
        var122[0] = GetText.inlineL113(langT18, "You never use me anyway! I'm off. || Flying sword voiceline: When disappearing.", null);
        var langT19: GetText = Lang.t;
        var122[1] = GetText.inlineL113(langT19, "You're boring, ciao! || Flying sword voiceline: When disappearing.", null);
        var langT20: GetText = Lang.t;
        var122[2] = GetText.inlineL113(langT20, "Wake me up when there's some action. || Flying sword voiceline: When disappearing.", null);
        var langT21: GetText = Lang.t;
        var122[3] = GetText.inlineL113(langT21, "You’re always busy! || Flying sword voiceline: When disappearing.", null);
        var langT22: GetText = Lang.t;
        var122[4] = GetText.inlineL113(langT22, "Pourquoi on ne peut pas tuer ensemble !? || Flying sword voiceline: When disappearing.", null);
        var langT23: GetText = Lang.t;
        var122[5] = GetText.inlineL113(langT23, "On ne massacre plus comme avant... || Flying sword voiceline: When disappearing.", null);
        this.disappearDeck = cast hl.types.ArrayObj.alloc(var122);
        var var162: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT24: GetText = Lang.t;
        var162[0] = GetText.inlineL113(langT24, "Yes! Let's kill them! || Flying sword voiceline: When grabbed by the Hero.", null);
        var langT25: GetText = Lang.t;
        var162[1] = GetText.inlineL113(langT25, "Come on! Kill them! || Flying sword voiceline: When grabbed by the Hero.", null);
        var langT26: GetText = Lang.t;
        var162[2] = GetText.inlineL113(langT26, "Nobody handles me like you do. || Flying sword voiceline: When grabbed by the Hero.", null);
        this.grabDeck = cast hl.types.ArrayObj.alloc(var162);
        var var184: hl.NativeArray<String> = new hl.NativeArray<String>(1);
        var langT27: GetText = Lang.t;
        var184[0] = GetText.inlineL113(langT27, "Let's go hunt some more! || Flying sword voiceline: When released by the Hero.", null);
        this.releaseDeck = cast hl.types.ArrayObj.alloc(var184);
        var var194: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT28: GetText = Lang.t;
        var194[0] = GetText.inlineL113(langT28, "I'm preparing this one! || Flying sword voiceline: When attacking an unmarked target.", null);
        var langT29: GetText = Lang.t;
        var194[1] = GetText.inlineL113(langT29, "Hey oh~ hey oh~ ! || Flying sword voiceline: When attacking an unmarked target.", null);
        var langT30: GetText = Lang.t;
        var194[2] = GetText.inlineL113(langT30, "Tayauuh! || Flying sword voiceline: When attacking an unmarked target.", null);
        this.attackUnmarkedDeck = cast hl.types.ArrayObj.alloc(var194);
        var var216: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT31: GetText = Lang.t;
        var216[0] = GetText.inlineL113(langT31, "Your blood is mine! || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).", null);
        var langT32: GetText = Lang.t;
        var216[1] = GetText.inlineL113(langT32, "Yummi! || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).", null);
        var langT33: GetText = Lang.t;
        var216[2] = GetText.inlineL113(langT33, "Feels good, doesn't it? || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).", null);
        this.attackConsumeDeck = cast hl.types.ArrayObj.alloc(var216);
        var var238: hl.NativeArray<String> = new hl.NativeArray<String>(2);
        var langT34: GetText = Lang.t;
        var238[0] = GetText.inlineL113(langT34, "This one is ready, let's kill it! || Flying sword voiceline: When a target has max number of marks.", null);
        var langT35: GetText = Lang.t;
        var238[1] = GetText.inlineL113(langT35, "Consume the marks! || Flying sword voiceline: When a target has max number of marks.", null);
        this.attackFullMarkedDeck = cast hl.types.ArrayObj.alloc(var238);
        var var254: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT36: GetText = Lang.t;
        var254[0] = GetText.inlineL113(langT36, "Yes! || Flying sword voiceline: When the Hero consumes a mark.", null);
        var langT37: GetText = Lang.t;
        var254[1] = GetText.inlineL113(langT37, "Hit them! || Flying sword voiceline: When the Hero consumes a mark.", null);
        var langT38: GetText = Lang.t;
        var254[2] = GetText.inlineL113(langT38, "More! || Flying sword voiceline: When the Hero consumes a mark.", null);
        var langT39: GetText = Lang.t;
        var254[3] = GetText.inlineL113(langT39, "Ahaha! || Flying sword voiceline: When the Hero consumes a mark.", null);
        this.parentHitMarkedDeck = cast hl.types.ArrayObj.alloc(var254);
        var var282: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT40: GetText = Lang.t;
        var282[0] = GetText.inlineL113(langT40, "Focus on the marked ones! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        var langT41: GetText = Lang.t;
        var282[1] = GetText.inlineL113(langT41, "I didn't mark this one! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        var langT42: GetText = Lang.t;
        var282[2] = GetText.inlineL113(langT42, "Wrong target! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        var langT43: GetText = Lang.t;
        var282[3] = GetText.inlineL113(langT43, "Lemme mark them first! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        this.parentHitNoMarkedDeck = cast hl.types.ArrayObj.alloc(var282);
        var var310: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT44: GetText = Lang.t;
        var310[0] = GetText.inlineL113(langT44, "Let me at it! || Flying sword voiceline: When the Hero has fully marked a target.", null);
        var langT45: GetText = Lang.t;
        var310[1] = GetText.inlineL113(langT45, "I wanna eat it! || Flying sword voiceline: When the Hero has fully marked a target.", null);
        var langT46: GetText = Lang.t;
        var310[2] = GetText.inlineL113(langT46, "Release me now! || Flying sword voiceline: When the Hero has fully marked a target.", null);
        this.parentHitFullMarkDeck = cast hl.types.ArrayObj.alloc(var310);
    }

    public function initAreas(): Void {
        var area1A: tool.Area = new tool.Area(84.0, cast 120);
        area1A.setRelativePos(this, 84.0, 24.0);
        var area1B: tool.Area = new tool.Area(168.0, 36.0);
        area1B.setRelativePos(this, 0.0, -48.0);
        var area2A: tool.Area = new tool.Area(144.0, cast 48);
        area2A.setRelativePos(this, 36.0, 12.0);
        var area2B: tool.Area = new tool.Area(84.0, cast 144);
        area2B.setRelativePos(this, 132.0, -48.0);
        var area3A: tool.Area = new tool.Area(168.0, cast 48);
        area3A.setRelativePos(this, 108.0, 12.0);
        var area3B: tool.Area = new tool.Area(192.0, cast 48);
        area3B.setRelativePos(this, 36.0, -36.0);
        var area3C: tool.Area = new tool.Area(72.0, cast 48);
        area3C.setRelativePos(this, -72.0, -60.0);
        this.compositeAreas = ([[area1A, area1B], [area2A, area2B], [area3A, area3B, area3C]] : Array<Array<tool.Area>>);
    }

    public override function init(): Void {
        var var9: String = "";
        var cd2: tool.Cooldown;
        var var133: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.init();
        this.initAreas();
        this.initSayDeck();
        this.initReplacedWeapon();
        this.attackList = ([] : Array<OldSkill>);
        this.currentAttackId = -1;
        this.nextAttackId = -1;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam183):
                var9 = enumParam183;
            case Active(enumParam184):
                var9 = enumParam184;
            case Talisman(enumParam185):
                var9 = enumParam185;
            case BagItem(enumParam186):
                var9 = enumParam186;
            case __D_Passive:
                var9 = null;
            case Consumable(enumParam187):
                var9 = enumParam187;
            case PreciousLoot(enumParam188):
                var9 = enumParam188;
            case Meta(enumParam189):
                var9 = enumParam189;
            case Perk(enumParam190):
                var9 = enumParam190;
            case Skin(enumParam191):
                var9 = enumParam191;
            case Head(enumParam192):
                var9 = enumParam192;
            case Aspect(enumParam193):
                var9 = enumParam193;
            case BossRushStatueUnlock(enumParam194):
                var9 = enumParam194;
        }
        this.weaponInfos = Cdb.getWeapon(var9);
        var i: Int = 0;
        for (skillInfo in this.weaponInfos.strikeChain) {
            this.initSkill(skillInfo, i);
            i++;
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        this.move = new tool.mv.MvFly(this);
        this.move.onTargetReached = this.onMoveTargetReached;
        this.onMoveTargetReached();
        var petKiller: Bool = false;
        if (this._level.map.infos.group == 1) {
            for (pet in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (!Std.is(pet, en.Pet) && !Std.is(pet, en.pet.PetMob) || Std.is(pet, en.pet.FlyingSword)) {
                    continue;
                }
                this.target = pet;
                pet.set_team(this._level.teamMob);
                this.currentAttackId = 0;
                petKiller = true;
                if (!(0.0 < this.attackList[this.currentAttackId].chargeF) && this.attackList[this.currentAttackId].isReady()) {
                    this.attackList[this.currentAttackId].prepare(null);
                    this.currentPetToKill = pet;
                    cd2 = this.cd;
                    var133 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1319108608);
                    if (get2 == null || var133 >= get2.frames || !false) {
                        if (var133 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var133;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1319108608, var133);
                                cd2.fastCheck.set(1319108608, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                }
                break;
            }
        }
        if (petKiller == false) {
            this.swordSay(this.appearDeck);
        } else {
            var cd3: tool.Cooldown = this.cd;
            var var161: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1321205760);
            if (get3 == null || var161 >= get3.frames || !false) {
                if (var161 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var161;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1321205760, var161);
                        cd3.fastCheck.set(1321205760, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public function initSkill(info: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, indexStrike: Int): Void {
        var attack: OldSkill = new OldSkill("attack", this, null);
        var chargeCD: Float = info.hitFrame * 2 / 60.0;
        var attackLengthS: Array<Float> = ([] : Array<Float>);
        var newX: Array<Float> = ([] : Array<Float>);
        var newY: Array<Float> = ([] : Array<Float>);
        attack.useSoundsFromWeapon(info);
        attack.setTimers(chargeCD, 0.0, null);
        attack.dynOnChargeStart = () -> {
        var var51: Int;
        this.spr.get_anim().play(info.animId, null, null);
        var var34: Float = (this.spr.get_anim().stack[0].frames.length - 1) * 2 / 60.0;
        var var18: Array<Float> = attackLengthS;
        var18[0] = var34;
        this.lockAiS(attackLengthS[0]);
        this.move.stop();
        this.cancelVelocities();
        var target2: Entity = this.target;
        if (target2 == null) {
            var51 = this.dir;
        } else {
            var var56: Float = this.cx + this.xr;
            var51 = ((target2.cx + target2.xr) * 24.0 < var56 * 24.0 ? -1 : 1);
        }
        var var65: Int = (var51 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var65) {
            this.onDirChange(var65);
        }
        this.dir = var65;
        return;
    };
        attack.dynOnCharging = (__anon_30363).bind(__ClosureCtx_15583.Ctx(attack, newX, newY, this), _);
        attack.dynOnExecute = (__anon_30364).bind(__ClosureCtx_15585.Ctx(info, indexStrike, attack, attackLengthS, this), _);
        attack.dynOnInterrupt = function(_arg: Float) {
        this.spr.get_anim().stopWithStateAnims();
        this.unlockAi();
    };
        this.attackList.push(attack);
    }

    public override function getRelevantTierFor(i: tool.InventItem): Int {
        if (this.parent != null) {
            return this.parent.getRelevantTierFor(i);
        }
        return super.getRelevantTierFor(i);
    }

    public function hitCurrentTarget(chargeCD: Float, areas: Array<tool.Area>): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var21: Float;
        var var201: String;
        var var30: Array<Float>;
        var var114: Float;
        var var34: Float;
        var var35: Float;
        var var144: Float;
        var var162: Float;
        var var177: Float;
        var var183: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var touched: Bool;
        var areaRelativeTo2: Entity;
        var cx2: Int;
        var xr2: Float;
        var areaRelativeTo: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var235: Float;
        var e1Radius: Float;
        var var237: Float;
        var areaWidPx: Float;
        var var249: Float;
        var areaRelativeTo3: Entity;
        var cx3: Int;
        var cx4: Float;
        var xr3: Float;
        var var256: Float;
        var areaRelativeTo4: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var267: Float;
        var e1Radius2: Float;
        var var269: Float;
        var areaWidPx2: Float;
        var var51: Bool;
        var var280: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var295: Float;
        var areaRelativeTo7: Entity;
        var areaRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var308: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var319: Float;
        var e1Hei: Float;
        var var323: Float;
        var e1Hei2: Float;
        var var327: Float;
        var areaWidPx3: Float;
        var var53: Bool;
        var var339: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var355: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var368: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var379: Float;
        var e1Hei3: Float;
        var var383: Float;
        var e1Hei4: Float;
        var var387: Float;
        var areaWidPx4: Float;
        var areaRelativeTo13: Entity;
        var cx5: Int;
        var xr4: Float;
        var areaRelativeTo14: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var415: Float;
        var e1Radius3: Float;
        var var417: Float;
        var areaWidPx5: Float;
        var var423: Float;
        var areaRelativeTo15: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr5: Float;
        var var430: Float;
        var areaRelativeTo16: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var441: Float;
        var e1Radius4: Float;
        var var443: Float;
        var areaWidPx6: Float;
        var var448: Bool;
        var var450: Float;
        var areaRelativeTo17: Entity;
        var areaRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var466: Float;
        var areaRelativeTo19: Entity;
        var areaRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var479: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var490: Float;
        var e1Hei5: Float;
        var var494: Float;
        var e1Hei6: Float;
        var var498: Float;
        var areaHeiPx: Float;
        var var503: Bool;
        var var505: Float;
        var areaRelativeTo21: Entity;
        var areaRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var521: Float;
        var areaRelativeTo23: Entity;
        var areaRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var534: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var545: Float;
        var e1Hei7: Float;
        var var549: Float;
        var e1Hei8: Float;
        var var553: Float;
        var areaHeiPx2: Float;
        var var562: Float;
        var areaRelativeTo25: Entity;
        var cx8: Int;
        var xr6: Float;
        var areaRelativeTo26: Entity;
        var areaRelativeTo27: Entity;
        var areaRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var587: Float;
        var areaRelativeTo29: Entity;
        var areaRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var601: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var615: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var621: Float;
        var e1Hei9: Float;
        var var625: Float;
        var areaWidPx7: Float;
        var var638: Float;
        var e1Radius5: Float;
        var var640: Float;
        var areaWidPx8: Float;
        var var642: Float;
        var e1Radius6: Float;
        var var652: Float;
        var areaRelativeTo31: Entity;
        var cx9: Int;
        var xr7: Float;
        var areaRelativeTo32: Entity;
        var e1Cx11: Int;
        var e1Xr6: Float;
        var areaWidPx9: Float;
        var var668: Float;
        var e1Radius7: Float;
        var areaRelativeTo33: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr8: Float;
        var var679: Float;
        var areaRelativeTo34: Entity;
        var e1Cx12: Int;
        var e1Cx13: Float;
        var e1Xr7: Float;
        var var691: Float;
        var areaWidPx10: Float;
        var var697: Float;
        var e1Radius8: Float;
        var var702: Bool;
        var areaRelativeTo35: Entity;
        var areaRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var718: Float;
        var areaRelativeTo37: Entity;
        var areaRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var732: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var746: Float;
        var e1Hei10: Float;
        var var750: Float;
        var areaHeiPx3: Float;
        var var754: Float;
        var e1Radius9: Float;
        var var759: Bool;
        var areaRelativeTo39: Entity;
        var areaRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var775: Float;
        var areaRelativeTo41: Entity;
        var areaRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var789: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var803: Float;
        var e1Hei11: Float;
        var var807: Float;
        var areaHeiPx4: Float;
        var var811: Float;
        var e1Radius10: Float;
        var atk: tool.atk.AttackData;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var57: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var var59: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var affectInfoToRemove: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
        var item6: tool.InventItem;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var var65: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var var942: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var var66: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var1010: Bool;
        var var1054: Float;
        var areaRelativeTo43: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr9: Float;
        var var1061: Float;
        var areaRelativeTo44: Entity;
        var e1Cx14: Int;
        var e1Cx15: Float;
        var e1Xr8: Float;
        var var1072: Float;
        var e1Radius11: Float;
        var var1074: Float;
        var areaWidPx11: Float;
        var var1086: Float;
        var areaRelativeTo45: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr10: Float;
        var var1093: Float;
        var areaRelativeTo46: Entity;
        var e1Cx16: Int;
        var e1Cx17: Float;
        var e1Xr9: Float;
        var var1104: Float;
        var e1Radius12: Float;
        var var1106: Float;
        var areaWidPx12: Float;
        var var82: Bool;
        var var1118: Float;
        var areaRelativeTo47: Entity;
        var areaRelativeTo48: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var1133: Float;
        var areaRelativeTo49: Entity;
        var areaRelativeTo50: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1146: Float;
        var hei9: Float;
        var e1Cy15: Int;
        var e1Cy16: Float;
        var e1Yr8: Float;
        var var1157: Float;
        var e1Hei12: Float;
        var var1161: Float;
        var e1Hei13: Float;
        var var1165: Float;
        var areaWidPx13: Float;
        var var83: Bool;
        var var1177: Float;
        var areaRelativeTo51: Entity;
        var areaRelativeTo52: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var1193: Float;
        var areaRelativeTo53: Entity;
        var areaRelativeTo54: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var1206: Float;
        var hei10: Float;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr9: Float;
        var var1217: Float;
        var e1Hei14: Float;
        var var1221: Float;
        var e1Hei15: Float;
        var var1225: Float;
        var areaWidPx14: Float;
        var var1050: Bool;
        var var1239: Float;
        var areaRelativeTo55: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr11: Float;
        var var1246: Float;
        var areaRelativeTo56: Entity;
        var e1Cx18: Int;
        var e1Cx19: Float;
        var e1Xr10: Float;
        var var1257: Float;
        var e1Radius13: Float;
        var var1259: Float;
        var areaWidPx15: Float;
        var var1265: Float;
        var areaRelativeTo57: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr12: Float;
        var var1272: Float;
        var areaRelativeTo58: Entity;
        var e1Cx20: Int;
        var e1Cx21: Float;
        var e1Xr11: Float;
        var var1283: Float;
        var e1Radius14: Float;
        var var1285: Float;
        var areaWidPx16: Float;
        var var1290: Bool;
        var var1292: Float;
        var areaRelativeTo59: Entity;
        var areaRelativeTo60: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1308: Float;
        var areaRelativeTo61: Entity;
        var areaRelativeTo62: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1321: Float;
        var hei11: Float;
        var e1Cy19: Int;
        var e1Cy20: Float;
        var e1Yr10: Float;
        var var1332: Float;
        var e1Hei16: Float;
        var var1336: Float;
        var e1Hei17: Float;
        var var1340: Float;
        var areaHeiPx5: Float;
        var var1345: Bool;
        var var1347: Float;
        var areaRelativeTo63: Entity;
        var areaRelativeTo64: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1363: Float;
        var areaRelativeTo65: Entity;
        var areaRelativeTo66: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1376: Float;
        var hei12: Float;
        var e1Cy21: Int;
        var e1Cy22: Float;
        var e1Yr11: Float;
        var var1387: Float;
        var e1Hei18: Float;
        var var1391: Float;
        var e1Hei19: Float;
        var var1395: Float;
        var areaHeiPx6: Float;
        var var1405: Float;
        var areaRelativeTo67: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr13: Float;
        var var1410: Float;
        var areaRelativeTo68: Entity;
        var var1421: Float;
        var areaRelativeTo69: Entity;
        var areaRelativeTo70: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1435: Float;
        var areaRelativeTo71: Entity;
        var areaRelativeTo72: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1449: Float;
        var hei13: Float;
        var e1Cx22: Int;
        var e1Cx23: Float;
        var e1Xr12: Float;
        var var1463: Float;
        var e1Cy23: Int;
        var e1Cy24: Float;
        var e1Yr12: Float;
        var var1469: Float;
        var e1Hei20: Float;
        var var1473: Float;
        var areaWidPx17: Float;
        var var1487: Float;
        var e1Radius15: Float;
        var var1489: Float;
        var areaWidPx18: Float;
        var var1491: Float;
        var e1Radius16: Float;
        var var1502: Float;
        var areaRelativeTo73: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr14: Float;
        var var1507: Float;
        var areaRelativeTo74: Entity;
        var e1Cx24: Int;
        var e1Cx25: Float;
        var e1Xr13: Float;
        var var1521: Float;
        var areaWidPx19: Float;
        var var1525: Float;
        var e1Radius17: Float;
        var var1532: Float;
        var areaRelativeTo75: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr15: Float;
        var var1537: Float;
        var areaRelativeTo76: Entity;
        var e1Cx26: Int;
        var e1Cx27: Float;
        var e1Xr14: Float;
        var var1549: Float;
        var areaWidPx20: Float;
        var var1555: Float;
        var e1Radius18: Float;
        var var1560: Bool;
        var var1563: Float;
        var areaRelativeTo77: Entity;
        var areaRelativeTo78: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1577: Float;
        var areaRelativeTo79: Entity;
        var areaRelativeTo80: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1591: Float;
        var hei14: Float;
        var e1Cy25: Int;
        var e1Cy26: Float;
        var e1Yr13: Float;
        var var1605: Float;
        var e1Hei21: Float;
        var var1609: Float;
        var areaHeiPx7: Float;
        var var1613: Float;
        var e1Radius19: Float;
        var var1618: Bool;
        var var1621: Float;
        var areaRelativeTo81: Entity;
        var areaRelativeTo82: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1635: Float;
        var areaRelativeTo83: Entity;
        var areaRelativeTo84: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1649: Float;
        var hei15: Float;
        var e1Cy27: Int;
        var e1Cy28: Float;
        var e1Yr14: Float;
        var var1663: Float;
        var e1Hei22: Float;
        var var1667: Float;
        var areaHeiPx8: Float;
        var var1671: Float;
        var e1Radius20: Float;
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1687):
                        var13 = enumParam1687;
                    case Active(enumParam1688):
                        var13 = enumParam1688;
                    case Talisman(enumParam1689):
                        var13 = enumParam1689;
                    case BagItem(enumParam1690):
                        var13 = enumParam1690;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam1691):
                        var13 = enumParam1691;
                    case PreciousLoot(enumParam1692):
                        var13 = enumParam1692;
                    case Meta(enumParam1693):
                        var13 = enumParam1693;
                    case Perk(enumParam1694):
                        var13 = enumParam1694;
                    case Skin(enumParam1695):
                        var13 = enumParam1695;
                    case Head(enumParam1696):
                        var13 = enumParam1696;
                    case Aspect(enumParam1697):
                        var13 = enumParam1697;
                    case BossRushStatueUnlock(enumParam1698):
                        var13 = enumParam1698;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var16 = item3._itemData;
            this._baseInfCache = var16;
        } else {
            var16 = this._baseInfCache;
        }
        var propsDps: Dynamic = var16.props.dps;
        if (propsDps == null) {
            var21 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var21 = cast(propsDps, Float);
                case TBool:
                    var21 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var27):
                    if (var27 != hl.types.ArrayBase) {
                        if (var27 != String) {
                            var21 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var201 = null;
                            } else {
                                var201 = Std.string(propsDps);
                            }
                            var13 = var201.substr(1, 999);
                            var21 = cast(Std.parseInt("0x" + var13), Int);
                        }
                    } else {
                        var30 = propsDps;
                        if (var30.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var114 = var30[0];
                                if (null == null) {
                                    var34 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var35 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var35;
                                    var34 = 0.9 + ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var35 = var114 * var34;
                                if (Type.typeof(var30[0]) == Type.ValueType.TInt) {
                                    var144 = Std.int((var35 > 0.0 ? var35 + 0.5 : (var35 < 0.0 ? var35 - 0.5 : 0.0)));
                                } else {
                                    var144 = var35;
                                }
                                var21 = var144;
                            } else {
                                var21 = var30[0];
                            }
                        } else {
                            if (false) {
                                var21 = (var30[0] + var30[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var162 = var30[0];
                                    var21 = var162 + Math.random() * (var30[1] - var162);
                                } else {
                                    var177 = var30[0];
                                    var183 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var183;
                                    var21 = var177 + ((Std.int(var183) & 1073741823) : Int) % 10007 / 10007.0 * (var30[1] - var177);
                                }
                            }
                        }
                    }
                default:
                    var21 = 0.0;
            }
        }
        var damage: Float = var21 * chargeCD;
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var209: tool.Team = parent2._team;
            e = var209.opponentsIterator.reset(var209);
        }
        while (e.hasNext()) {
            e1 = e.next();
            touched = false;
            for (area in areas) {
                if (!touched) {
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                if (area.relativeTo == null) {
                                    var35 = area.x;
                                } else {
                                    areaRelativeTo2 = area.relativeTo;
                                    cx2 = areaRelativeTo2.cx;
                                    var35 = areaRelativeTo2.cx;
                                    xr2 = areaRelativeTo2.xr;
                                    var35 += areaRelativeTo2.xr;
                                    var35 *= 24.0;
                                    areaRelativeTo = area.relativeTo;
                                    var35 += area.x * area.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var235 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var237 = var235 - e1.radius;
                                areaWidPx = area.widPx;
                                if (var35 >= var237 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (area.relativeTo == null) {
                                        var249 = area.x;
                                    } else {
                                        areaRelativeTo3 = area.relativeTo;
                                        cx3 = areaRelativeTo3.cx;
                                        cx4 = areaRelativeTo3.cx;
                                        xr3 = areaRelativeTo3.xr;
                                        var256 = (cx4 + areaRelativeTo3.xr) * 24.0;
                                        areaRelativeTo4 = area.relativeTo;
                                        var249 = var256 + area.x * area.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var267 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var269 = var267 + e1.radius;
                                    areaWidPx2 = area.widPx;
                                    var51 = var249 < var269 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var51 = false;
                                }
                                if (var51) {
                                    if (area.relativeTo == null) {
                                        var280 = area.y;
                                    } else {
                                        areaRelativeTo5 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo6 = area.relativeTo;
                                            cy2 = areaRelativeTo6.cy;
                                            cy3 = areaRelativeTo6.cy;
                                            yr2 = areaRelativeTo6.yr;
                                            var295 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                            areaRelativeTo7 = area.relativeTo;
                                            var280 = var295 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo8 = area.relativeTo;
                                            cy4 = areaRelativeTo8.cy;
                                            cy5 = areaRelativeTo8.cy;
                                            yr3 = areaRelativeTo8.yr;
                                            var308 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                            hei2 = areaRelativeTo8.hei;
                                            var280 = var308 - areaRelativeTo8.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var319 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var323 = var319 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var327 = var323 - e1.hei * 0.5;
                                    areaWidPx3 = area.widPx;
                                    var53 = var280 >= var327 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var53 = false;
                                }
                                if (var53) {
                                    if (area.relativeTo == null) {
                                        var339 = area.y;
                                    } else {
                                        areaRelativeTo9 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo10 = area.relativeTo;
                                            cy6 = areaRelativeTo10.cy;
                                            cy7 = areaRelativeTo10.cy;
                                            yr4 = areaRelativeTo10.yr;
                                            var355 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                            areaRelativeTo11 = area.relativeTo;
                                            var339 = var355 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo12 = area.relativeTo;
                                            cy8 = areaRelativeTo12.cy;
                                            cy9 = areaRelativeTo12.cy;
                                            yr5 = areaRelativeTo12.yr;
                                            var368 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                            hei3 = areaRelativeTo12.hei;
                                            var339 = var368 - areaRelativeTo12.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var379 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var383 = var379 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var387 = var383 + e1.hei * 0.5;
                                    areaWidPx4 = area.widPx;
                                    touched = var339 < var387 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    touched = false;
                                }
                            } else {
                                if (area.relativeTo == null) {
                                    var35 = area.x;
                                } else {
                                    areaRelativeTo13 = area.relativeTo;
                                    cx5 = areaRelativeTo13.cx;
                                    var35 = areaRelativeTo13.cx;
                                    xr4 = areaRelativeTo13.xr;
                                    var35 += areaRelativeTo13.xr;
                                    var35 *= 24.0;
                                    areaRelativeTo14 = area.relativeTo;
                                    var35 += area.x * area.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var415 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var417 = var415 - e1.radius;
                                areaWidPx5 = area.widPx;
                                if (var35 >= var417 - area.widPx * 0.5) {
                                    if (area.relativeTo == null) {
                                        var423 = area.x;
                                    } else {
                                        areaRelativeTo15 = area.relativeTo;
                                        cx6 = areaRelativeTo15.cx;
                                        cx7 = areaRelativeTo15.cx;
                                        xr5 = areaRelativeTo15.xr;
                                        var430 = (cx7 + areaRelativeTo15.xr) * 24.0;
                                        areaRelativeTo16 = area.relativeTo;
                                        var423 = var430 + area.x * area.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var441 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var443 = var441 + e1.radius;
                                    areaWidPx6 = area.widPx;
                                    var448 = var423 < var443 + area.widPx * 0.5;
                                } else {
                                    var448 = false;
                                }
                                if (var448) {
                                    if (area.relativeTo == null) {
                                        var450 = area.y;
                                    } else {
                                        areaRelativeTo17 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo18 = area.relativeTo;
                                            cy10 = areaRelativeTo18.cy;
                                            cy11 = areaRelativeTo18.cy;
                                            yr6 = areaRelativeTo18.yr;
                                            var466 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                            areaRelativeTo19 = area.relativeTo;
                                            var450 = var466 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo20 = area.relativeTo;
                                            cy12 = areaRelativeTo20.cy;
                                            cy13 = areaRelativeTo20.cy;
                                            yr7 = areaRelativeTo20.yr;
                                            var479 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                            hei4 = areaRelativeTo20.hei;
                                            var450 = var479 - areaRelativeTo20.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var490 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var494 = var490 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var498 = var494 - e1.hei * 0.5;
                                    areaHeiPx = area.heiPx;
                                    var503 = var450 >= var498 - area.heiPx * 0.5;
                                } else {
                                    var503 = false;
                                }
                                if (var503) {
                                    if (area.relativeTo == null) {
                                        var505 = area.y;
                                    } else {
                                        areaRelativeTo21 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo22 = area.relativeTo;
                                            cy14 = areaRelativeTo22.cy;
                                            cy15 = areaRelativeTo22.cy;
                                            yr8 = areaRelativeTo22.yr;
                                            var521 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                            areaRelativeTo23 = area.relativeTo;
                                            var505 = var521 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo24 = area.relativeTo;
                                            cy16 = areaRelativeTo24.cy;
                                            cy17 = areaRelativeTo24.cy;
                                            yr9 = areaRelativeTo24.yr;
                                            var534 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                            hei5 = areaRelativeTo24.hei;
                                            var505 = var534 - areaRelativeTo24.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var545 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var549 = var545 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var553 = var549 + e1.hei * 0.5;
                                    areaHeiPx2 = area.heiPx;
                                    touched = var505 < var553 + area.heiPx * 0.5;
                                } else {
                                    touched = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                if (area.relativeTo == null) {
                                    var35 = area.x;
                                    var562 = var35;
                                } else {
                                    areaRelativeTo25 = area.relativeTo;
                                    cx8 = areaRelativeTo25.cx;
                                    var35 = areaRelativeTo25.cx;
                                    xr6 = areaRelativeTo25.xr;
                                    var35 += areaRelativeTo25.xr;
                                    var35 *= 24.0;
                                    areaRelativeTo26 = area.relativeTo;
                                    var35 += area.x * area.relativeTo.dir;
                                    var562 = var35;
                                }
                                if (area.relativeTo == null) {
                                    var35 = area.y;
                                } else {
                                    areaRelativeTo27 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo28 = area.relativeTo;
                                        cy18 = areaRelativeTo28.cy;
                                        cy19 = areaRelativeTo28.cy;
                                        yr10 = areaRelativeTo28.yr;
                                        var587 = cy19 + areaRelativeTo28.yr;
                                        areaRelativeTo29 = area.relativeTo;
                                        var35 = var587 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo30 = area.relativeTo;
                                        cy20 = areaRelativeTo30.cy;
                                        cy21 = areaRelativeTo30.cy;
                                        yr11 = areaRelativeTo30.yr;
                                        var601 = cy21 + areaRelativeTo30.yr;
                                        hei6 = areaRelativeTo30.hei;
                                        var35 = var601 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var615 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var621 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var625 = var621 - e1.hei * 0.5;
                                areaWidPx7 = area.widPx;
                                var638 = area.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var640 = var638 + e1.radius;
                                areaWidPx8 = area.widPx;
                                var642 = area.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                touched = (var562 - var615) * (var562 - var615) + (var35 - var625) * (var35 - var625) <= var640 * (var642 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (area.relativeTo == null) {
                                    var652 = area.x;
                                } else {
                                    areaRelativeTo31 = area.relativeTo;
                                    cx9 = areaRelativeTo31.cx;
                                    var35 = areaRelativeTo31.cx;
                                    xr7 = areaRelativeTo31.xr;
                                    var35 += areaRelativeTo31.xr;
                                    var35 *= 24.0;
                                    areaRelativeTo32 = area.relativeTo;
                                    var35 += area.x * area.relativeTo.dir;
                                    var652 = var35;
                                }
                                e1Cx11 = e1.cx;
                                var35 = e1.cx;
                                e1Xr6 = e1.xr;
                                var35 += e1.xr;
                                var35 *= 24.0;
                                areaWidPx9 = area.widPx;
                                var668 = var652 - area.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var35 >= var668 - e1.radius * 0.75) {
                                    if (area.relativeTo == null) {
                                        var35 = area.x;
                                    } else {
                                        areaRelativeTo33 = area.relativeTo;
                                        cx10 = areaRelativeTo33.cx;
                                        cx11 = areaRelativeTo33.cx;
                                        xr8 = areaRelativeTo33.xr;
                                        var679 = cx11 + areaRelativeTo33.xr;
                                        areaRelativeTo34 = area.relativeTo;
                                        var35 = var679 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    e1Cx12 = e1.cx;
                                    e1Cx13 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var691 = e1Cx13 + e1.xr;
                                    areaWidPx10 = area.widPx;
                                    var697 = var35 + area.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var702 = var691 * 24.0 < var697 + e1.radius * 0.75;
                                } else {
                                    var702 = false;
                                }
                                if (var702) {
                                    if (area.relativeTo == null) {
                                        var35 = area.y;
                                    } else {
                                        areaRelativeTo35 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo36 = area.relativeTo;
                                            cy22 = areaRelativeTo36.cy;
                                            cy23 = areaRelativeTo36.cy;
                                            yr12 = areaRelativeTo36.yr;
                                            var718 = cy23 + areaRelativeTo36.yr;
                                            areaRelativeTo37 = area.relativeTo;
                                            var35 = var718 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo38 = area.relativeTo;
                                            cy24 = areaRelativeTo38.cy;
                                            cy25 = areaRelativeTo38.cy;
                                            yr13 = areaRelativeTo38.yr;
                                            var732 = cy25 + areaRelativeTo38.yr;
                                            hei7 = areaRelativeTo38.hei;
                                            var35 = var732 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var746 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var750 = var746 - e1.hei * 0.5;
                                    areaHeiPx3 = area.heiPx;
                                    var754 = var35 - area.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var759 = var750 >= var754 - e1.radius * 0.75;
                                } else {
                                    var759 = false;
                                }
                                if (var759) {
                                    if (area.relativeTo == null) {
                                        var35 = area.y;
                                    } else {
                                        areaRelativeTo39 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo40 = area.relativeTo;
                                            cy26 = areaRelativeTo40.cy;
                                            cy27 = areaRelativeTo40.cy;
                                            yr14 = areaRelativeTo40.yr;
                                            var775 = cy27 + areaRelativeTo40.yr;
                                            areaRelativeTo41 = area.relativeTo;
                                            var35 = var775 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo42 = area.relativeTo;
                                            cy28 = areaRelativeTo42.cy;
                                            cy29 = areaRelativeTo42.cy;
                                            yr15 = areaRelativeTo42.yr;
                                            var789 = cy29 + areaRelativeTo42.yr;
                                            hei8 = areaRelativeTo42.hei;
                                            var35 = var789 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var803 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var807 = var803 - e1.hei * 0.5;
                                    areaHeiPx4 = area.heiPx;
                                    var811 = var35 + area.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    touched = var807 < var811 + e1.radius * 0.75;
                                } else {
                                    touched = false;
                                }
                            }
                        }
                    } else {
                        touched = false;
                    }
                } else {
                    touched = true;
                }
            }
            if (!touched) {
                continue;
            }
            atk = tool.atk.AttackUtils.createFromHeroItem(this, this.item, damage);
            var e1Affects: Array<Dynamic> = e1.affects;
            var var825: Array<Dynamic> = e1.affects[127];
            var length2: Int = var825.length;
            atk.setTag(2, var825.length > 0);
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam1699):
                            var13 = enumParam1699;
                        case Active(enumParam1700):
                            var13 = enumParam1700;
                        case Talisman(enumParam1701):
                            var13 = enumParam1701;
                        case BagItem(enumParam1702):
                            var13 = enumParam1702;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam1703):
                            var13 = enumParam1703;
                        case PreciousLoot(enumParam1704):
                            var13 = enumParam1704;
                        case Meta(enumParam1705):
                            var13 = enumParam1705;
                        case Perk(enumParam1706):
                            var13 = enumParam1706;
                        case Skin(enumParam1707):
                            var13 = enumParam1707;
                        case Head(enumParam1708):
                            var13 = enumParam1708;
                        case Aspect(enumParam1709):
                            var13 = enumParam1709;
                        case BossRushStatueUnlock(enumParam1710):
                            var13 = enumParam1710;
                    }
                    byId2 = dataItem2.byId;
                    item4._itemData = dataItem2.byId.get(var13);
                }
                var57 = item4._itemData;
                this._baseInfCache = var57;
            } else {
                var57 = this._baseInfCache;
            }
            var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var57.props;
            atk.critMul = cast(var57.props.bonus, Float);
            tool.atk.AttackUtils.hit(atk, e1);
            if (atk.isSuccess()) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam1711):
                                var13 = enumParam1711;
                            case Active(enumParam1712):
                                var13 = enumParam1712;
                            case Talisman(enumParam1713):
                                var13 = enumParam1713;
                            case BagItem(enumParam1714):
                                var13 = enumParam1714;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam1715):
                                var13 = enumParam1715;
                            case PreciousLoot(enumParam1716):
                                var13 = enumParam1716;
                            case Meta(enumParam1717):
                                var13 = enumParam1717;
                            case Perk(enumParam1718):
                                var13 = enumParam1718;
                            case Skin(enumParam1719):
                                var13 = enumParam1719;
                            case Head(enumParam1720):
                                var13 = enumParam1720;
                            case Aspect(enumParam1721):
                                var13 = enumParam1721;
                            case BossRushStatueUnlock(enumParam1722):
                                var13 = enumParam1722;
                        }
                        byId3 = dataItem3.byId;
                        item5._itemData = dataItem3.byId.get(var13);
                    }
                    var59 = item5._itemData;
                    this._baseInfCache = var59;
                } else {
                    var59 = this._baseInfCache;
                }
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var59.props;
                var bump: Null<Float> = var59.props.bump;
                var var881: Float = cast(bump, Float);
                var dir2: Int = this.dir;
                var35 = this.dir;
                var var883: Float = var881 * var35;
                var35 = 0.0;
                e1.bump(var883, 0.0, null);
                var var63: pr.Level = this._level;
                this._level.fx.bloodHit(atk, e1);
                var hasTag2: Bool = atk.hasTag(2);
                if (hasTag2) {
                    affectInfoToRemove = e1.getShortestAffect(127, null);
                    if (affectInfoToRemove != null) {
                        e1.removeAffects(affectInfoToRemove);
                    }
                    item6 = this.item;
                    if (!this.item.hasAffix("DurabilityUp")) {
                        if (this._baseInfCache == null) {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = item7.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1723):
                                        var13 = enumParam1723;
                                    case Active(enumParam1724):
                                        var13 = enumParam1724;
                                    case Talisman(enumParam1725):
                                        var13 = enumParam1725;
                                    case BagItem(enumParam1726):
                                        var13 = enumParam1726;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam1727):
                                        var13 = enumParam1727;
                                    case PreciousLoot(enumParam1728):
                                        var13 = enumParam1728;
                                    case Meta(enumParam1729):
                                        var13 = enumParam1729;
                                    case Perk(enumParam1730):
                                        var13 = enumParam1730;
                                    case Skin(enumParam1731):
                                        var13 = enumParam1731;
                                    case Head(enumParam1732):
                                        var13 = enumParam1732;
                                    case Aspect(enumParam1733):
                                        var13 = enumParam1733;
                                    case BossRushStatueUnlock(enumParam1734):
                                        var13 = enumParam1734;
                                }
                                byId4 = dataItem4.byId;
                                item7._itemData = dataItem4.byId.get(var13);
                            }
                            var65 = item7._itemData;
                            this._baseInfCache = var65;
                        } else {
                            var65 = this._baseInfCache;
                        }
                        props4 = var65.props;
                        this.setDepopTimer(cast(var65.props.duration2, Float));
                    }
                }
                var countAffect2: Int = e1.countAffect(126);
                if (this._baseInfCache == null) {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item8.kind;
                        switch (kind6) {
                            case Weapon(enumParam1735):
                                var13 = enumParam1735;
                            case Active(enumParam1736):
                                var13 = enumParam1736;
                            case Talisman(enumParam1737):
                                var13 = enumParam1737;
                            case BagItem(enumParam1738):
                                var13 = enumParam1738;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam1739):
                                var13 = enumParam1739;
                            case PreciousLoot(enumParam1740):
                                var13 = enumParam1740;
                            case Meta(enumParam1741):
                                var13 = enumParam1741;
                            case Perk(enumParam1742):
                                var13 = enumParam1742;
                            case Skin(enumParam1743):
                                var13 = enumParam1743;
                            case Head(enumParam1744):
                                var13 = enumParam1744;
                            case Aspect(enumParam1745):
                                var13 = enumParam1745;
                            case BossRushStatueUnlock(enumParam1746):
                                var13 = enumParam1746;
                        }
                        byId5 = dataItem5.byId;
                        item8._itemData = dataItem5.byId.get(var13);
                    }
                    var942 = item8._itemData;
                    this._baseInfCache = var942;
                } else {
                    var942 = this._baseInfCache;
                }
                var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var942.props;
                if (countAffect2 < cast(var942.props.maxNumberOfMarks, Int)) {
                    if (this._baseInfCache == null) {
                        item9 = this.item;
                        if (item9._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = item9.kind;
                            switch (kind7) {
                                case Weapon(enumParam1747):
                                    var13 = enumParam1747;
                                case Active(enumParam1748):
                                    var13 = enumParam1748;
                                case Talisman(enumParam1749):
                                    var13 = enumParam1749;
                                case BagItem(enumParam1750):
                                    var13 = enumParam1750;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam1751):
                                    var13 = enumParam1751;
                                case PreciousLoot(enumParam1752):
                                    var13 = enumParam1752;
                                case Meta(enumParam1753):
                                    var13 = enumParam1753;
                                case Perk(enumParam1754):
                                    var13 = enumParam1754;
                                case Skin(enumParam1755):
                                    var13 = enumParam1755;
                                case Head(enumParam1756):
                                    var13 = enumParam1756;
                                case Aspect(enumParam1757):
                                    var13 = enumParam1757;
                                case BossRushStatueUnlock(enumParam1758):
                                    var13 = enumParam1758;
                            }
                            byId6 = dataItem6.byId;
                            item9._itemData = dataItem6.byId.get(var13);
                        }
                        var66 = item9._itemData;
                        this._baseInfCache = var66;
                    } else {
                        var66 = this._baseInfCache;
                    }
                    props6 = var66.props;
                    e1.setAffectS(126, cast(var66.props.duration, Float), 0.0, null);
                }
                var cd2: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                var random2: Float = Math.random();
                var var976: Float = 1.0 + random2;
                var baseFps2: Float = cd3.baseFps;
                var var981: Float = Math.ffloor(var976 * cd3.baseFps * 1000.0);
                var var983: Float = var981 / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst> = cd2.fastCheck;
                var get2: Dynamic = cd2.fastCheck.get(1317011456);
                var var71: tool.Cooldown.CdInst = get2;
                if (var71 != null && var983 < var71.frames && false) {
                    continue;
                }
                if (var983 <= 0.0 && var71 != null) {
                    if (var71 != null) {
                        cdList2 = cast cd2.cdList;
                        cd2.cdList.remove(var71);
                        var71.frames = 0.0;
                        cd2.fastCheck.remove(var71.k);
                    }
                } else {
                    if (var71 != null) {
                        var71.frames = var983;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1317011456, var983);
                        fastCheck3 = cd2.fastCheck;
                        cd2.fastCheck.set(1317011456, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this._level != null) {
            var var74: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var1010 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var1010 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var74 != null) {
                        var1010 = infosFlagsProps.gameplayFlags & 1 << cast(var74, Int) != 0;
                    } else {
                        if (null != null) {
                            var1010 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var1010 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var1010 = false;
        }
        if (var1010) {
            for (entity in this._level.listCurrentQuadElements) {
                e1 = entity;
                touched = false;
                for (area in areas) {
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                if (area.relativeTo == null) {
                                    var1054 = area.x;
                                } else {
                                    areaRelativeTo43 = area.relativeTo;
                                    cx12 = areaRelativeTo43.cx;
                                    cx13 = areaRelativeTo43.cx;
                                    xr9 = areaRelativeTo43.xr;
                                    var1061 = (cx13 + areaRelativeTo43.xr) * 24.0;
                                    areaRelativeTo44 = area.relativeTo;
                                    var1054 = var1061 + area.x * area.relativeTo.dir;
                                }
                                e1Cx14 = e1.cx;
                                e1Cx15 = e1.cx;
                                e1Xr8 = e1.xr;
                                var1072 = (e1Cx15 + e1.xr) * 24.0;
                                e1Radius11 = e1.radius;
                                var1074 = var1072 - e1.radius;
                                areaWidPx11 = area.widPx;
                                if (var1054 >= var1074 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (area.relativeTo == null) {
                                        var1086 = area.x;
                                    } else {
                                        areaRelativeTo45 = area.relativeTo;
                                        cx14 = areaRelativeTo45.cx;
                                        cx15 = areaRelativeTo45.cx;
                                        xr10 = areaRelativeTo45.xr;
                                        var1093 = (cx15 + areaRelativeTo45.xr) * 24.0;
                                        areaRelativeTo46 = area.relativeTo;
                                        var1086 = var1093 + area.x * area.relativeTo.dir;
                                    }
                                    e1Cx16 = e1.cx;
                                    e1Cx17 = e1.cx;
                                    e1Xr9 = e1.xr;
                                    var1104 = (e1Cx17 + e1.xr) * 24.0;
                                    e1Radius12 = e1.radius;
                                    var1106 = var1104 + e1.radius;
                                    areaWidPx12 = area.widPx;
                                    var82 = var1086 < var1106 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var82 = false;
                                }
                                if (var82) {
                                    if (area.relativeTo == null) {
                                        var1118 = area.y;
                                    } else {
                                        areaRelativeTo47 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo48 = area.relativeTo;
                                            cy30 = areaRelativeTo48.cy;
                                            cy31 = areaRelativeTo48.cy;
                                            yr16 = areaRelativeTo48.yr;
                                            var1133 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                            areaRelativeTo49 = area.relativeTo;
                                            var1118 = var1133 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo50 = area.relativeTo;
                                            cy32 = areaRelativeTo50.cy;
                                            cy33 = areaRelativeTo50.cy;
                                            yr17 = areaRelativeTo50.yr;
                                            var1146 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                            hei9 = areaRelativeTo50.hei;
                                            var1118 = var1146 - areaRelativeTo50.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy15 = e1.cy;
                                    e1Cy16 = e1.cy;
                                    e1Yr8 = e1.yr;
                                    var1157 = (e1Cy16 + e1.yr) * 24.0;
                                    e1Hei12 = e1.hei;
                                    var1161 = var1157 - e1.hei * 0.5;
                                    e1Hei13 = e1.hei;
                                    var1165 = var1161 - e1.hei * 0.5;
                                    areaWidPx13 = area.widPx;
                                    var83 = var1118 >= var1165 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var83 = false;
                                }
                                if (var83) {
                                    if (area.relativeTo == null) {
                                        var1177 = area.y;
                                    } else {
                                        areaRelativeTo51 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo52 = area.relativeTo;
                                            cy34 = areaRelativeTo52.cy;
                                            cy35 = areaRelativeTo52.cy;
                                            yr18 = areaRelativeTo52.yr;
                                            var1193 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                            areaRelativeTo53 = area.relativeTo;
                                            var1177 = var1193 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo54 = area.relativeTo;
                                            cy36 = areaRelativeTo54.cy;
                                            cy37 = areaRelativeTo54.cy;
                                            yr19 = areaRelativeTo54.yr;
                                            var1206 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                            hei10 = areaRelativeTo54.hei;
                                            var1177 = var1206 - areaRelativeTo54.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy17 = e1.cy;
                                    e1Cy18 = e1.cy;
                                    e1Yr9 = e1.yr;
                                    var1217 = (e1Cy18 + e1.yr) * 24.0;
                                    e1Hei14 = e1.hei;
                                    var1221 = var1217 - e1.hei * 0.5;
                                    e1Hei15 = e1.hei;
                                    var1225 = var1221 + e1.hei * 0.5;
                                    areaWidPx14 = area.widPx;
                                    var1050 = var1177 < var1225 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1050 = false;
                                }
                            } else {
                                if (area.relativeTo == null) {
                                    var1239 = area.x;
                                } else {
                                    areaRelativeTo55 = area.relativeTo;
                                    cx16 = areaRelativeTo55.cx;
                                    cx17 = areaRelativeTo55.cx;
                                    xr11 = areaRelativeTo55.xr;
                                    var1246 = (cx17 + areaRelativeTo55.xr) * 24.0;
                                    areaRelativeTo56 = area.relativeTo;
                                    var1239 = var1246 + area.x * area.relativeTo.dir;
                                }
                                e1Cx18 = e1.cx;
                                e1Cx19 = e1.cx;
                                e1Xr10 = e1.xr;
                                var1257 = (e1Cx19 + e1.xr) * 24.0;
                                e1Radius13 = e1.radius;
                                var1259 = var1257 - e1.radius;
                                areaWidPx15 = area.widPx;
                                if (var1239 >= var1259 - area.widPx * 0.5) {
                                    if (area.relativeTo == null) {
                                        var1265 = area.x;
                                    } else {
                                        areaRelativeTo57 = area.relativeTo;
                                        cx18 = areaRelativeTo57.cx;
                                        cx19 = areaRelativeTo57.cx;
                                        xr12 = areaRelativeTo57.xr;
                                        var1272 = (cx19 + areaRelativeTo57.xr) * 24.0;
                                        areaRelativeTo58 = area.relativeTo;
                                        var1265 = var1272 + area.x * area.relativeTo.dir;
                                    }
                                    e1Cx20 = e1.cx;
                                    e1Cx21 = e1.cx;
                                    e1Xr11 = e1.xr;
                                    var1283 = (e1Cx21 + e1.xr) * 24.0;
                                    e1Radius14 = e1.radius;
                                    var1285 = var1283 + e1.radius;
                                    areaWidPx16 = area.widPx;
                                    var1290 = var1265 < var1285 + area.widPx * 0.5;
                                } else {
                                    var1290 = false;
                                }
                                if (var1290) {
                                    if (area.relativeTo == null) {
                                        var1292 = area.y;
                                    } else {
                                        areaRelativeTo59 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo60 = area.relativeTo;
                                            cy38 = areaRelativeTo60.cy;
                                            cy39 = areaRelativeTo60.cy;
                                            yr20 = areaRelativeTo60.yr;
                                            var1308 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                            areaRelativeTo61 = area.relativeTo;
                                            var1292 = var1308 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo62 = area.relativeTo;
                                            cy40 = areaRelativeTo62.cy;
                                            cy41 = areaRelativeTo62.cy;
                                            yr21 = areaRelativeTo62.yr;
                                            var1321 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                            hei11 = areaRelativeTo62.hei;
                                            var1292 = var1321 - areaRelativeTo62.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy19 = e1.cy;
                                    e1Cy20 = e1.cy;
                                    e1Yr10 = e1.yr;
                                    var1332 = (e1Cy20 + e1.yr) * 24.0;
                                    e1Hei16 = e1.hei;
                                    var1336 = var1332 - e1.hei * 0.5;
                                    e1Hei17 = e1.hei;
                                    var1340 = var1336 - e1.hei * 0.5;
                                    areaHeiPx5 = area.heiPx;
                                    var1345 = var1292 >= var1340 - area.heiPx * 0.5;
                                } else {
                                    var1345 = false;
                                }
                                if (var1345) {
                                    if (area.relativeTo == null) {
                                        var1347 = area.y;
                                    } else {
                                        areaRelativeTo63 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo64 = area.relativeTo;
                                            cy42 = areaRelativeTo64.cy;
                                            cy43 = areaRelativeTo64.cy;
                                            yr22 = areaRelativeTo64.yr;
                                            var1363 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                            areaRelativeTo65 = area.relativeTo;
                                            var1347 = var1363 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo66 = area.relativeTo;
                                            cy44 = areaRelativeTo66.cy;
                                            cy45 = areaRelativeTo66.cy;
                                            yr23 = areaRelativeTo66.yr;
                                            var1376 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                            hei12 = areaRelativeTo66.hei;
                                            var1347 = var1376 - areaRelativeTo66.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy21 = e1.cy;
                                    e1Cy22 = e1.cy;
                                    e1Yr11 = e1.yr;
                                    var1387 = (e1Cy22 + e1.yr) * 24.0;
                                    e1Hei18 = e1.hei;
                                    var1391 = var1387 - e1.hei * 0.5;
                                    e1Hei19 = e1.hei;
                                    var1395 = var1391 + e1.hei * 0.5;
                                    areaHeiPx6 = area.heiPx;
                                    var1050 = var1347 < var1395 + area.heiPx * 0.5;
                                } else {
                                    var1050 = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                if (area.relativeTo == null) {
                                    var1405 = area.x;
                                } else {
                                    areaRelativeTo67 = area.relativeTo;
                                    cx20 = areaRelativeTo67.cx;
                                    cx21 = areaRelativeTo67.cx;
                                    xr13 = areaRelativeTo67.xr;
                                    var1410 = cx21 + areaRelativeTo67.xr;
                                    areaRelativeTo68 = area.relativeTo;
                                    var1405 = var1410 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                if (area.relativeTo == null) {
                                    var1421 = area.y;
                                } else {
                                    areaRelativeTo69 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo70 = area.relativeTo;
                                        cy46 = areaRelativeTo70.cy;
                                        cy47 = areaRelativeTo70.cy;
                                        yr24 = areaRelativeTo70.yr;
                                        var1435 = cy47 + areaRelativeTo70.yr;
                                        areaRelativeTo71 = area.relativeTo;
                                        var1421 = var1435 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo72 = area.relativeTo;
                                        cy48 = areaRelativeTo72.cy;
                                        cy49 = areaRelativeTo72.cy;
                                        yr25 = areaRelativeTo72.yr;
                                        var1449 = cy49 + areaRelativeTo72.yr;
                                        hei13 = areaRelativeTo72.hei;
                                        var1421 = var1449 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                    }
                                }
                                e1Cx22 = e1.cx;
                                e1Cx23 = e1.cx;
                                e1Xr12 = e1.xr;
                                var1463 = (e1Cx23 + e1.xr) * 24.0;
                                e1Cy23 = e1.cy;
                                e1Cy24 = e1.cy;
                                e1Yr12 = e1.yr;
                                var1469 = (e1Cy24 + e1.yr) * 24.0;
                                e1Hei20 = e1.hei;
                                var1473 = var1469 - e1.hei * 0.5;
                                areaWidPx17 = area.widPx;
                                var1487 = area.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius15 = e1.radius;
                                var1489 = var1487 + e1.radius;
                                areaWidPx18 = area.widPx;
                                var1491 = area.widPx / 24.0;
                                e1Radius16 = e1.radius;
                                var1050 = (var1405 - var1463) * (var1405 - var1463) + (var1421 - var1473) * (var1421 - var1473) <= var1489 * (var1491 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (area.relativeTo == null) {
                                    var1502 = area.x;
                                } else {
                                    areaRelativeTo73 = area.relativeTo;
                                    cx22 = areaRelativeTo73.cx;
                                    cx23 = areaRelativeTo73.cx;
                                    xr14 = areaRelativeTo73.xr;
                                    var1507 = cx23 + areaRelativeTo73.xr;
                                    areaRelativeTo74 = area.relativeTo;
                                    var1502 = var1507 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                e1Cx24 = e1.cx;
                                e1Cx25 = e1.cx;
                                e1Xr13 = e1.xr;
                                var1521 = (e1Cx25 + e1.xr) * 24.0;
                                areaWidPx19 = area.widPx;
                                var1525 = var1502 - area.widPx * 0.5;
                                e1Radius17 = e1.radius;
                                if (var1521 >= var1525 - e1.radius * 0.75) {
                                    if (area.relativeTo == null) {
                                        var1532 = area.x;
                                    } else {
                                        areaRelativeTo75 = area.relativeTo;
                                        cx24 = areaRelativeTo75.cx;
                                        cx25 = areaRelativeTo75.cx;
                                        xr15 = areaRelativeTo75.xr;
                                        var1537 = cx25 + areaRelativeTo75.xr;
                                        areaRelativeTo76 = area.relativeTo;
                                        var1532 = var1537 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    e1Cx26 = e1.cx;
                                    e1Cx27 = e1.cx;
                                    e1Xr14 = e1.xr;
                                    var1549 = e1Cx27 + e1.xr;
                                    areaWidPx20 = area.widPx;
                                    var1555 = var1532 + area.widPx * 0.5;
                                    e1Radius18 = e1.radius;
                                    var1560 = var1549 * 24.0 < var1555 + e1.radius * 0.75;
                                } else {
                                    var1560 = false;
                                }
                                if (var1560) {
                                    if (area.relativeTo == null) {
                                        var1563 = area.y;
                                    } else {
                                        areaRelativeTo77 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo78 = area.relativeTo;
                                            cy50 = areaRelativeTo78.cy;
                                            cy51 = areaRelativeTo78.cy;
                                            yr26 = areaRelativeTo78.yr;
                                            var1577 = cy51 + areaRelativeTo78.yr;
                                            areaRelativeTo79 = area.relativeTo;
                                            var1563 = var1577 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo80 = area.relativeTo;
                                            cy52 = areaRelativeTo80.cy;
                                            cy53 = areaRelativeTo80.cy;
                                            yr27 = areaRelativeTo80.yr;
                                            var1591 = cy53 + areaRelativeTo80.yr;
                                            hei14 = areaRelativeTo80.hei;
                                            var1563 = var1591 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy25 = e1.cy;
                                    e1Cy26 = e1.cy;
                                    e1Yr13 = e1.yr;
                                    var1605 = (e1Cy26 + e1.yr) * 24.0;
                                    e1Hei21 = e1.hei;
                                    var1609 = var1605 - e1.hei * 0.5;
                                    areaHeiPx7 = area.heiPx;
                                    var1613 = var1563 - area.heiPx * 0.5;
                                    e1Radius19 = e1.radius;
                                    var1618 = var1609 >= var1613 - e1.radius * 0.75;
                                } else {
                                    var1618 = false;
                                }
                                if (var1618) {
                                    if (area.relativeTo == null) {
                                        var1621 = area.y;
                                    } else {
                                        areaRelativeTo81 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo82 = area.relativeTo;
                                            cy54 = areaRelativeTo82.cy;
                                            cy55 = areaRelativeTo82.cy;
                                            yr28 = areaRelativeTo82.yr;
                                            var1635 = cy55 + areaRelativeTo82.yr;
                                            areaRelativeTo83 = area.relativeTo;
                                            var1621 = var1635 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo84 = area.relativeTo;
                                            cy56 = areaRelativeTo84.cy;
                                            cy57 = areaRelativeTo84.cy;
                                            yr29 = areaRelativeTo84.yr;
                                            var1649 = cy57 + areaRelativeTo84.yr;
                                            hei15 = areaRelativeTo84.hei;
                                            var1621 = var1649 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                        }
                                    }
                                    e1Cy27 = e1.cy;
                                    e1Cy28 = e1.cy;
                                    e1Yr14 = e1.yr;
                                    var1663 = (e1Cy28 + e1.yr) * 24.0;
                                    e1Hei22 = e1.hei;
                                    var1667 = var1663 - e1.hei * 0.5;
                                    areaHeiPx8 = area.heiPx;
                                    var1671 = var1621 + area.heiPx * 0.5;
                                    e1Radius20 = e1.radius;
                                    var1050 = var1667 < var1671 + e1.radius * 0.75;
                                } else {
                                    var1050 = false;
                                }
                            }
                        }
                    } else {
                        var1050 = false;
                    }
                    if (var1050) {
                        touched = true;
                        break;
                    }
                }
                if (!touched || !touched) {
                    continue;
                }
                atk = tool.atk.AttackUtils.createFromHeroItem(this, this.item, damage);
                tool.atk.AttackUtils.hit(atk, entity);
            }
        }
        this.target = null;
    }

    public override function get_globalUiX(): Float {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            return (cast this.parent : en.Hero).get_globalUiX();
        }
        return super.get_globalUiX();
    }

    public override function get_globalUiY(): Float {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            return (cast this.parent : en.Hero).get_globalUiY() - 24.0 * this._level.scroller.scaleY;
        }
        return super.get_globalUiY();
    }

    public function onMoveTargetReached(): Void {
        var parent4: Entity;
        var newY: Float;
        var parent5: Entity;
        var backOrForth2: Bool;
        var parent6: Entity;
        var newX: Float;
        var parent7: Entity;
        var backOrForth3: Bool;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            this.move.gotoPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
        } else {
            if (this.isImpatient()) {
                parent4 = this.parent;
                newY = (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY;
                newY += 12.0 * (this.backOrForth ? 1 : -1);
                this.move.speed = 0.3;
                parent5 = this.parent;
                this.move.gotoPixel((parent5.cx + parent5.xr) * 24.0 - this.parent.dir * this.offsetX, newY);
                backOrForth2 = this.backOrForth;
                this.backOrForth = !backOrForth2;
            } else {
                parent6 = this.parent;
                newX = (parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX + 12.0 * (this.backOrForth ? 1 : -1);
                this.move.speed = 0.65;
                parent7 = this.parent;
                this.move.gotoPixel(newX, (parent7.cy + parent7.yr) * 24.0 - parent7.hei * 0.5 + this.offsetY * (0.75 + Math.random() * 0.5));
                backOrForth3 = this.backOrForth;
                this.backOrForth = !backOrForth3;
            }
        }
    }

    public function unsetDepopTimer(): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1268776960);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
    }

    public function setDepopTimer(time: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(time * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1268776960);
            if (get2 == null || var19 >= get2.frames) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1268776960, var19);
                        cd2.fastCheck.set(1268776960, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function getRemainingTime(): Float {
        var var6: Float;
        if (this.cd != null) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(1268776960);
            if (get2 == null) {
                var6 = 0.0;
            } else {
                var6 = get2.frames;
            }
        } else {
            return 0.0;
        }
        return var6 / this.cd.baseFps;
    }

    public function isImpatient(): Bool {
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String = "";
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var13: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var60: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var15: Bool;
        var remainingTime: Float;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var84: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (!this.item.hasAffix("DurabilityUp")) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam88):
                            var9 = enumParam88;
                        case Active(enumParam89):
                            var9 = enumParam89;
                        case Talisman(enumParam90):
                            var9 = enumParam90;
                        case BagItem(enumParam91):
                            var9 = enumParam91;
                        case __D_Passive:
                            var9 = null;
                        case Consumable(enumParam92):
                            var9 = enumParam92;
                        case PreciousLoot(enumParam93):
                            var9 = enumParam93;
                        case Meta(enumParam94):
                            var9 = enumParam94;
                        case Perk(enumParam95):
                            var9 = enumParam95;
                        case Skin(enumParam96):
                            var9 = enumParam96;
                        case Head(enumParam97):
                            var9 = enumParam97;
                        case Aspect(enumParam98):
                            var9 = enumParam98;
                        case BossRushStatueUnlock(enumParam99):
                            var9 = enumParam99;
                    }
                    item3._itemData = dataItem.byId.get(var9);
                }
                var12 = item3._itemData;
                this._baseInfCache = var12;
            } else {
                var12 = this._baseInfCache;
            }
            var13 = var12 != null;
        } else {
            var13 = false;
        }
        if (var13) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam100):
                            var9 = enumParam100;
                        case Active(enumParam101):
                            var9 = enumParam101;
                        case Talisman(enumParam102):
                            var9 = enumParam102;
                        case BagItem(enumParam103):
                            var9 = enumParam103;
                        case __D_Passive:
                            var9 = null;
                        case Consumable(enumParam104):
                            var9 = enumParam104;
                        case PreciousLoot(enumParam105):
                            var9 = enumParam105;
                        case Meta(enumParam106):
                            var9 = enumParam106;
                        case Perk(enumParam107):
                            var9 = enumParam107;
                        case Skin(enumParam108):
                            var9 = enumParam108;
                        case Head(enumParam109):
                            var9 = enumParam109;
                        case Aspect(enumParam110):
                            var9 = enumParam110;
                        case BossRushStatueUnlock(enumParam111):
                            var9 = enumParam111;
                    }
                    item4._itemData = dataItem2.byId.get(var9);
                }
                var60 = item4._itemData;
                this._baseInfCache = var60;
            } else {
                var60 = this._baseInfCache;
            }
            var15 = var60.props != null;
        } else {
            var15 = false;
        }
        if (var15) {
            remainingTime = this.getRemainingTime();
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam112):
                            var9 = enumParam112;
                        case Active(enumParam113):
                            var9 = enumParam113;
                        case Talisman(enumParam114):
                            var9 = enumParam114;
                        case BagItem(enumParam115):
                            var9 = enumParam115;
                        case __D_Passive:
                            var9 = null;
                        case Consumable(enumParam116):
                            var9 = enumParam116;
                        case PreciousLoot(enumParam117):
                            var9 = enumParam117;
                        case Meta(enumParam118):
                            var9 = enumParam118;
                        case Perk(enumParam119):
                            var9 = enumParam119;
                        case Skin(enumParam120):
                            var9 = enumParam120;
                        case Head(enumParam121):
                            var9 = enumParam121;
                        case Aspect(enumParam122):
                            var9 = enumParam122;
                        case BossRushStatueUnlock(enumParam123):
                            var9 = enumParam123;
                    }
                    item5._itemData = dataItem3.byId.get(var9);
                }
                var84 = item5._itemData;
                this._baseInfCache = var84;
            } else {
                var84 = this._baseInfCache;
            }
        } else {
            return true;
        }
        return remainingTime < cast(var84.props.lock, Float);
    }

    public function parentHitTarget(crit: Bool, fullMark: Bool): Void {
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String = "";
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var15: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var59: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var17: Bool;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var83: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (crit) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam85):
                            var11 = enumParam85;
                        case Active(enumParam86):
                            var11 = enumParam86;
                        case Talisman(enumParam87):
                            var11 = enumParam87;
                        case BagItem(enumParam88):
                            var11 = enumParam88;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam89):
                            var11 = enumParam89;
                        case PreciousLoot(enumParam90):
                            var11 = enumParam90;
                        case Meta(enumParam91):
                            var11 = enumParam91;
                        case Perk(enumParam92):
                            var11 = enumParam92;
                        case Skin(enumParam93):
                            var11 = enumParam93;
                        case Head(enumParam94):
                            var11 = enumParam94;
                        case Aspect(enumParam95):
                            var11 = enumParam95;
                        case BossRushStatueUnlock(enumParam96):
                            var11 = enumParam96;
                    }
                    item3._itemData = dataItem.byId.get(var11);
                }
                var14 = item3._itemData;
                this._baseInfCache = var14;
            } else {
                var14 = this._baseInfCache;
            }
            var15 = var14 != null;
        } else {
            var15 = false;
        }
        if (var15) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam97):
                            var11 = enumParam97;
                        case Active(enumParam98):
                            var11 = enumParam98;
                        case Talisman(enumParam99):
                            var11 = enumParam99;
                        case BagItem(enumParam100):
                            var11 = enumParam100;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam101):
                            var11 = enumParam101;
                        case PreciousLoot(enumParam102):
                            var11 = enumParam102;
                        case Meta(enumParam103):
                            var11 = enumParam103;
                        case Perk(enumParam104):
                            var11 = enumParam104;
                        case Skin(enumParam105):
                            var11 = enumParam105;
                        case Head(enumParam106):
                            var11 = enumParam106;
                        case Aspect(enumParam107):
                            var11 = enumParam107;
                        case BossRushStatueUnlock(enumParam108):
                            var11 = enumParam108;
                    }
                    item4._itemData = dataItem2.byId.get(var11);
                }
                var59 = item4._itemData;
                this._baseInfCache = var59;
            } else {
                var59 = this._baseInfCache;
            }
            var17 = var59.props != null;
        } else {
            var17 = false;
        }
        if (var17) {
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam109):
                            var11 = enumParam109;
                        case Active(enumParam110):
                            var11 = enumParam110;
                        case Talisman(enumParam111):
                            var11 = enumParam111;
                        case BagItem(enumParam112):
                            var11 = enumParam112;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam113):
                            var11 = enumParam113;
                        case PreciousLoot(enumParam114):
                            var11 = enumParam114;
                        case Meta(enumParam115):
                            var11 = enumParam115;
                        case Perk(enumParam116):
                            var11 = enumParam116;
                        case Skin(enumParam117):
                            var11 = enumParam117;
                        case Head(enumParam118):
                            var11 = enumParam118;
                        case Aspect(enumParam119):
                            var11 = enumParam119;
                        case BossRushStatueUnlock(enumParam120):
                            var11 = enumParam120;
                    }
                    item5._itemData = dataItem3.byId.get(var11);
                }
                var83 = item5._itemData;
                this._baseInfCache = var83;
            } else {
                var83 = this._baseInfCache;
            }
            this.savedDepopCd = cast(var83.props.duration2, Float);
        }
    }

    public function swordSay(textDeck: Array<String>, textColor: Int = 16723744, bgColor: Int = 1118481, forced: Bool = false): Void {
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var27: Float;
        var var57: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.cd == null || this.cd.fastCheck.exists(1321205760) && !forced) {
            return;
        }
        var text: String = textDeck[Std.random(textDeck.length - 1 + 1)];
        super.closeSay();
        var var19: Null<Int> = textColor;
        if (var19 == null) {
            var19 = 16777215;
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(text, null, null, null);
            if (this.lastSay != null) {
                cd3 = this.cd;
                cd2 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var27 = 0.0;
                } else {
                    var27 = get2.frames;
                }
                var57 = Math.ffloor(var27 / this.cd.baseFps * 0.7 * cd2.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(226492416);
                if (get3 == null || var57 >= get3.frames || !false) {
                    if (var57 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var57;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var57);
                            cd3.fastCheck.set(226492416, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(cast(var19, Int));
            }
        }
        this.lastSay.forceSfxPlay = true;
        this.lastSay.speechVolume = 0.5;
        var cd4: tool.Cooldown = this.cd;
        var var95: Float = Math.ffloor((5.0 + Math.random() * 5.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1317011456);
        if (get4 == null || var95 >= get4.frames || !false) {
            if (var95 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var95;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1317011456, var95);
                    cd4.fastCheck.set(1317011456, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
    }

    public override function onTargetLost(): Void {
        this.resetAttackQueue();
    }

    public function resetAttackQueue(): Void {
        this.currentAttackId = -1;
        this.nextAttackId = -1;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var parent2: en.Hero;
        var var80: Int;
        var var91: Int;
        var cd2: tool.Cooldown;
        var var102: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var128: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var lAudio2: LevelAudio;
        var loadCache2: hxd.res.Sound;
        var currentPetToKill3: Entity;
        var currentPetToKill2: Entity;
        var cat: en.mob.S_Cat;
        var var185: Float;
        var var190: Int;
        var var199: Float;
        var var201: Float;
        var var205: Float;
        var var207: Int;
        var pf: Platform;
        var var214: Float;
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "aiLocked":
                this.spr.get_anim().stopWithStateAnims();
                return;
            case "despawnCD":
                this.depop();
                return;
            case "noCombatCD":
                if (this.cd == null || !this.cd.fastCheck.exists(230686720)) {
                    this.swordSay(this.disappearDeck);
                    parent2 = (cast this.parent : en.Hero);
                    if (parent2 == null) {
                        var80 = this.dir;
                    } else {
                        var80 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var91 = (var80 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var91) {
                        this.onDirChange(var91);
                    }
                    this.dir = var91;
                    this.move.stop();
                    cd2 = this.cd;
                    var102 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1549795328);
                    if (get2 == null || var102 >= get2.frames || !false) {
                        if (var102 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var102;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1549795328, var102);
                                cd2.fastCheck.set(1549795328, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    cd3 = this.cd;
                    var128 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(486539264);
                    if (get3 == null || var128 >= get3.frames || !false) {
                        if (var128 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var128;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(486539264, var128);
                                cd3.fastCheck.set(486539264, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                }
                return;
            case "petDie":
                if (this.currentPetToKill.destroyed) {
                    return;
                }
                if (Std.is(this.currentPetToKill, en.Pet)) {
                    (cast this.currentPetToKill : en.Pet).depop();
                } else {
                    if (Std.is(this.currentPetToKill, en.mob.S_ProtectorMushroom)) {
                        (cast this.currentPetToKill : en.mob.S_ProtectorMushroom).mushExplose(5.0);
                    } else {
                        if (Std.is(this.currentPetToKill, en.mob.S_LilStaphy)) {
                            (cast this.currentPetToKill : en.pet.PetMob).restoreItem();
                            this.currentPetToKill.kill();
                            lAudio2 = this._level.lAudio;
                            loadCache2 = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_zmb_die.wav", hxd.res.Sound) : hxd.res.Sound);
                            currentPetToKill3 = this.currentPetToKill;
                            currentPetToKill2 = this.currentPetToKill;
                            lAudio2.playEventAt(loadCache2, (currentPetToKill3.cx + currentPetToKill3.xr) * 24.0, (currentPetToKill2.cy + currentPetToKill2.yr) * 24.0 - currentPetToKill2.hei * 0.5, null, null, null);
                        } else {
                            if (Std.is(this.currentPetToKill, en.mob.S_Cat)) {
                                cat = (cast this.currentPetToKill : en.mob.S_Cat);
                                if (cat.attached) {
                                    cat.detach();
                                } else {
                                    var185 = 0.2 * this.dir;
                                    if (cat.life > 0 && !cat.destroyed) {
                                        var190 = (var185 > 0.0 ? 1 : -1);
                                        var199 = 0.5 + (cat.dx + cat.bdx + (var185 < 0.0 ? -var185 : var185)) * 5.0;
                                        if (cat.get_pf() == null) {
                                            var201 = 0.0;
                                        } else {
                                            var205 = cat.cx + cat.xr;
                                            if (var190 == -1) {
                                                var207 = cat.get_pf().left;
                                            } else {
                                                pf = cat.get_pf();
                                                var207 = pf.left + pf.wid - 1 + 1;
                                            }
                                            var214 = var205 - var207;
                                            var201 = (var214 < 0.0 ? -var214 : var214);
                                        }
                                        if (var199 < var201) {
                                            cat.bump(var185, -0.4, true);
                                        }
                                    }
                                }
                                new FlyingSwordJealousCat(this._level.game.hero, this, cat);
                                return;
                            }
                        }
                    }
                }
                new FlyingSwordJealous(this._level.game.hero, this);
                return;
            default:
                return;
        }
    }

    public override function initTarget(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var10: String = "";
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var105: tool.DecisionHelper.DecisionElement;
        var item5: Dynamic;
        var item4: en.Mob;
        var affects2: Array<Dynamic>;
        var affects3: Array<Dynamic>;
        var var127: Bool;
        var var128: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var146: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var item7: en.Mob;
        var life2: Int;
        var var155: Bool;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var173: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var item9: en.Mob;
        var parent2: Entity;
        var var31: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var181: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var185: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var189: Float;
        var hei2: Float;
        var var191: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var195: Float;
        var hei3: Float;
        var var197: Float;
        var var205: Bool;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
        var var223: tool.DecisionHelper.DecisionElement;
        var item10: Dynamic;
        var item11: en.Mob;
        var parent3: Entity;
        var is2: Bool;
        var var246: Bool;
        var var43: LevelMap;
        var cx6: Int;
        var cy6: Int;
        var wid2: Int;
        var cx7: Int;
        var var249: Int;
        var cy7: Int;
        var var259: Bool;
        var cx8: Int;
        var cx9: Float;
        var xr4: Float;
        var var268: Int;
        var cy8: Int;
        var cy9: Float;
        var yr4: Float;
        var var274: Float;
        var hei4: Float;
        var var281: Int;
        var cx10: Int;
        var cx11: Float;
        var xr5: Float;
        var var290: Int;
        var cy10: Int;
        var cy11: Float;
        var yr5: Float;
        var var296: Float;
        var hei5: Float;
        var var303: Int;
        var var304: Int;
        var var53: Int;
        var var54: Int;
        var var55: Int;
        var var306: LevelMap;
        var wid3: Int;
        var var325: Bool;
        var wid5: Int;
        var var46: LevelMap;
        var var344: Array<Int>;
        var var345: Int;
        var var347: Int;
        var var349: Int;
        var var61: Bool;
        var var392: LevelMap;
        var var394: Int;
        var wid6: Int;
        var var397: Int;
        var var63: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var64: SpotFlags;
        var var405: Int;
        var var411: LevelMap;
        var wid7: Int;
        var var433: Bool;
        var wid8: Int;
        var var59: LevelMap;
        var var452: Array<Int>;
        var var453: Int;
        var var455: Int;
        var var457: Int;
        var var65: Bool;
        var var502: LevelMap;
        var var504: Int;
        var wid9: Int;
        var var507: Int;
        var var66: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var512: SpotFlags;
        var var516: Int;
        var var521: Bool;
        var var524: Int;
        var var525: Int;
        var var527: Int;
        var var529: Int;
        var var530: Bool;
        var var531: Int;
        var var532: Int;
        var var533: Int;
        var var534: Int;
        var var536: Int;
        var var540: Int;
        var var70: Int;
        var var71: Int;
        var var541: Bool;
        var var73: Int;
        var var544: LevelMap;
        var wid4: Int;
        var var563: Bool;
        var wid10: Int;
        var var577: LevelMap;
        var var583: Array<Int>;
        var var584: Int;
        var var586: Int;
        var var588: Int;
        var var79: Bool;
        var var631: LevelMap;
        var var633: Int;
        var wid11: Int;
        var var636: Int;
        var var81: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var641: SpotFlags;
        var var645: Int;
        var var651: Int;
        var var657: Int;
        var var660: LevelMap;
        var wid12: Int;
        var var682: Bool;
        var wid13: Int;
        var var696: LevelMap;
        var var702: Array<Int>;
        var var703: Int;
        var var705: Int;
        var var707: Int;
        var var751: Bool;
        var var753: LevelMap;
        var var755: Int;
        var wid14: Int;
        var var758: Int;
        var var761: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var764: SpotFlags;
        var var768: Int;
        var var774: Int;
        var var778: Int;
        var var779: Int;
        var var780: Int;
        var var781: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var785: Int;
        var var786: Int;
        var var788: Int;
        var var790: Int;
        var var791: Bool;
        var var792: Int;
        var var793: Int;
        var var794: Int;
        var var795: Int;
        var var799: Int;
        var var803: Int;
        var var804: Int;
        var var805: Int;
        var var806: Bool;
        var var809: Int;
        var var811: Bool;
        var var813: Int;
        var var819: Int;
        var var821: Bool;
        var var823: Int;
        var var828: Bool;
        var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll13: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll14: Array<tool.DecisionHelper.DecisionElement>;
        var var847: tool.DecisionHelper.DecisionElement;
        var item12: Dynamic;
        var item13: en.Mob;
        var var852: pr.Level;
        var viewport2: Viewport;
        var cx12: Int;
        var cx13: Float;
        var xr6: Float;
        var var856: Float;
        var cy12: Int;
        var cy13: Float;
        var yr6: Float;
        var var864: Float;
        var hei6: Float;
        var var868: Float;
        var item14: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var84: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsLimit: Int;
        var x2: Float;
        var var896: Float;
        var var898: Float;
        var wid15: Int;
        var y2: Float;
        var var905: Float;
        var var907: Float;
        var hei7: Int;
        var var913: Bool;
        var var915: Bool;
        var dhAll15: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll16: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll17: Array<tool.DecisionHelper.DecisionElement>;
        var var934: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dhAll18: Array<tool.DecisionHelper.DecisionElement>;
        var var85: tool.DecisionHelper.DecisionElement;
        var item15: Dynamic;
        var item16: en.Mob;
        var affects4: Array<Dynamic>;
        var dhAll19: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll20: Array<tool.DecisionHelper.DecisionElement>;
        var var965: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var dhAll21: Array<tool.DecisionHelper.DecisionElement>;
        var var971: tool.DecisionHelper.DecisionElement;
        var item17: Dynamic;
        var dhAll22: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll23: Array<tool.DecisionHelper.DecisionElement>;
        var var993: tool.DecisionHelper.DecisionElement;
        var item18: Dynamic;
        var dhAll24: Array<tool.DecisionHelper.DecisionElement>;
        var var1000: tool.DecisionHelper.DecisionElement;
        super.initTarget();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1009):
                        var10 = enumParam1009;
                    case Active(enumParam1010):
                        var10 = enumParam1010;
                    case Talisman(enumParam1011):
                        var10 = enumParam1011;
                    case BagItem(enumParam1012):
                        var10 = enumParam1012;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam1013):
                        var10 = enumParam1013;
                    case PreciousLoot(enumParam1014):
                        var10 = enumParam1014;
                    case Meta(enumParam1015):
                        var10 = enumParam1015;
                    case Perk(enumParam1016):
                        var10 = enumParam1016;
                    case Skin(enumParam1017):
                        var10 = enumParam1017;
                    case Head(enumParam1018):
                        var10 = enumParam1018;
                    case Aspect(enumParam1019):
                        var10 = enumParam1019;
                    case BossRushStatueUnlock(enumParam1020):
                        var10 = enumParam1020;
                }
                item3._itemData = dataItem.byId.get(var10);
            }
            var13 = item3._itemData;
            this._baseInfCache = var13;
        } else {
            var13 = this._baseInfCache;
        }
        var range: Null<Float> = var13.props.range;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this._level.teamMob.asMobs : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var22 in 0...dhElementsCount) {
            dhAll = cast dh.all;
            if (!dh.all[var22].out) {
                dhAll2 = cast dh.all;
                var105 = dh.all[var22];
                item5 = var105.item;
                item4 = var105.item;
                if (item4.life > 0 && !item4.destroyed && item4.canBeHitBy(this.parent)) {
                    affects2 = item4.affects;
                    if (item4.affects[28].length <= 0) {
                        affects3 = item4.affects;
                        var127 = item4.affects[76].length <= 0;
                    } else {
                        var127 = false;
                    }
                } else {
                    var127 = false;
                }
                var128 = !var127;
            } else {
                var128 = false;
            }
            if (var128) {
                dhAll3 = cast dh.all;
                dh.all[var22].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var137 in 0...dhElementsCount2) {
            dhAll4 = cast dh.all;
            if (!dh.all[var137].out) {
                dhAll5 = cast dh.all;
                var146 = dh.all[var137];
                item6 = var146.item;
                item7 = var146.item;
                life2 = item7.life;
                var155 = !(item7.life > 0 && !item7.destroyed);
            } else {
                var155 = false;
            }
            if (var155) {
                dhAll6 = cast dh.all;
                dh.all[var137].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var164 in 0...dhElementsCount3) {
            dhAll7 = cast dh.all;
            if (!dh.all[var164].out) {
                dhAll8 = cast dh.all;
                var173 = dh.all[var164];
                item8 = var173.item;
                item9 = var173.item;
                parent2 = this.parent;
                if (item9 == null) {
                    var31 = 99999.0;
                } else {
                    cx3 = parent2.cx;
                    cx2 = parent2.cx;
                    xr2 = parent2.xr;
                    var181 = cx2 + parent2.xr;
                    cx4 = item9.cx;
                    cx5 = item9.cx;
                    xr3 = item9.xr;
                    var185 = var181 - (cx5 + item9.xr);
                    cy2 = parent2.cy;
                    cy3 = parent2.cy;
                    yr2 = parent2.yr;
                    var189 = cy3 + parent2.yr;
                    hei2 = parent2.hei;
                    var191 = var189 - 0.020833333333333332 * parent2.hei;
                    cy4 = item9.cy;
                    cy5 = item9.cy;
                    yr3 = item9.yr;
                    var195 = cy5 + item9.yr;
                    hei3 = item9.hei;
                    var197 = var195 - 0.020833333333333332 * item9.hei;
                    var31 = var185 * var185 + (var191 - var197) * (var191 - var197);
                }
                var205 = var31 > cast(range, Float) * cast(range, Float);
            } else {
                var205 = false;
            }
            if (var205) {
                dhAll9 = cast dh.all;
                dh.all[var164].out = true;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var214 in 0...dhElementsCount4) {
            dhAll10 = cast dh.all;
            if (!dh.all[var214].out) {
                dhAll11 = cast dh.all;
                var223 = dh.all[var214];
                item10 = var223.item;
                item11 = var223.item;
                parent3 = this.parent;
                is2 = Std.is(item11, en.inter.Door);
                if (!is2 && !Std.is(item11, en.active.EtheralDoorSocle)) {
                    var246 = false;
                } else {
                    if (parent3._level == null) {
                        var43 = null;
                    } else {
                        var43 = parent3._level.map;
                    }
                    cx6 = item11.cx;
                    cy6 = item11.cy;
                    if (cx6 >= 0 && cx6 < var43.wid && cy6 >= 0 && cy6 < var43.hei) {
                        wid2 = var43.wid;
                        var246 = var43.collisions[cx6 + cy6 * var43.wid] & 1 != 0;
                    } else {
                        var246 = true;
                    }
                }
                if (var246) {
                    cx7 = item11.cx;
                    var249 = item11.cx - 1;
                    cy7 = item11.cy;
                    var259 = parent3.sightCheckCase(var249, item11.cy, false, null) || parent3.sightCheckCase(item11.cx + 1, item11.cy, false, null);
                } else {
                    cx8 = parent3.cx;
                    cx9 = parent3.cx;
                    xr4 = parent3.xr;
                    var268 = Std.int((cx9 + parent3.xr) * 24.0 / 24.0);
                    cy8 = parent3.cy;
                    cy9 = parent3.cy;
                    yr4 = parent3.yr;
                    var274 = (cy9 + parent3.yr) * 24.0;
                    hei4 = parent3.hei;
                    var281 = Std.int((var274 - parent3.hei * 0.5) / 24.0);
                    cx10 = item11.cx;
                    cx11 = item11.cx;
                    xr5 = item11.xr;
                    var290 = Std.int((cx11 + item11.xr) * 24.0 / 24.0);
                    cy10 = item11.cy;
                    cy11 = item11.cy;
                    yr5 = item11.yr;
                    var296 = (cy11 + item11.yr) * 24.0;
                    hei5 = item11.hei;
                    var303 = Std.int((var296 - item11.hei * 0.5) / 24.0);
                    if (null != null) {
                        var304 = var268;
                        var53 = var281;
                        var54 = var290;
                        var55 = var303;
                        if (parent3._level == null) {
                            var306 = null;
                        } else {
                            var306 = parent3._level.map;
                        }
                        if (var268 >= 0 && var268 < var306.wid && var281 >= 0 && var281 < var306.hei) {
                            if (var268 >= 0 && var268 < var306.wid && var281 >= 0 && var281 < var306.hei) {
                                wid3 = var306.wid;
                                var325 = var306.collisions[var268 + var281 * var306.wid] & 1 != 0;
                            } else {
                                var325 = true;
                            }
                            if (var325) {
                                wid5 = var306.wid;
                                if (var306.collisions[var268 + var281 * var306.wid] & 4 == 0) {
                                    if (parent3._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = parent3._level.map;
                                    }
                                    if (var268 >= 0 && var268 < var46.wid && var281 >= 0 && var281 < var46.hei) {
                                        var344 = var46.collisions;
                                        var345 = var46.wid;
                                        var347 = var268 + var281 * var345;
                                        var349 = var344[var347];
                                        if (var349 & 8 != 0) {
                                            if (var268 < 0 || var268 >= var46.wid || var281 + 1 < 0 || var281 + 1 >= var46.hei || var46.collisions[var268 + (var281 + 1) * var46.wid] & 1 != 0) {
                                                var61 = var268 >= 0 && var268 < var46.wid && var281 - 1 >= 0 && var281 - 1 < var46.hei && var46.collisions[var268 + (var281 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = true;
                                }
                            } else {
                                var61 = true;
                            }
                        } else {
                            if (parent3._level == null) {
                                var46 = null;
                            } else {
                                var46 = parent3._level.map;
                            }
                            if (var268 >= 0 && var268 < var46.wid && var281 >= 0 && var281 < var46.hei) {
                                var344 = var46.collisions;
                                var345 = var46.wid;
                                var347 = var268 + var281 * var345;
                                var349 = var344[var347];
                                if (var349 & 8 != 0) {
                                    if (var268 < 0 || var268 >= var46.wid || var281 + 1 < 0 || var281 + 1 >= var46.hei || var46.collisions[var268 + (var281 + 1) * var46.wid] & 1 != 0) {
                                        var61 = var268 >= 0 && var268 < var46.wid && var281 - 1 >= 0 && var281 - 1 < var46.hei && var46.collisions[var268 + (var281 - 1) * var46.wid] & 512 != 0;
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    var61 = false;
                                }
                            } else {
                                var61 = false;
                            }
                        }
                        if (!var61) {
                            if (parent3._level == null) {
                                var392 = null;
                            } else {
                                var392 = parent3._level.map;
                            }
                            var394 = cast(null, Int);
                            wid6 = var392.wid;
                            var397 = var268 + var281 * var392.wid;
                            if (var397 >= var392.fastSpots.length) {
                                var63 = false;
                            } else {
                                fastSpots2 = cast var392.fastSpots;
                                var64 = var392.fastSpots[var397];
                                if (var64 != null) {
                                    if (var394 > 31) {
                                        var405 = var64.high;
                                    } else {
                                        var405 = var64.low;
                                    }
                                    var63 = var405 & 1 << var394 != 0;
                                } else {
                                    var63 = false;
                                }
                            }
                        } else {
                            var63 = true;
                        }
                        if (var63) {
                            if (parent3._level == null) {
                                var411 = null;
                            } else {
                                var411 = parent3._level.map;
                            }
                            if (var290 >= 0 && var290 < var411.wid && var303 >= 0 && var303 < var411.hei) {
                                if (var290 >= 0 && var290 < var411.wid && var303 >= 0 && var303 < var411.hei) {
                                    wid7 = var411.wid;
                                    var433 = var411.collisions[var290 + var303 * var411.wid] & 1 != 0;
                                } else {
                                    var433 = true;
                                }
                                if (var433) {
                                    wid8 = var411.wid;
                                    if (var411.collisions[var290 + var303 * var411.wid] & 4 == 0) {
                                        if (parent3._level == null) {
                                            var59 = null;
                                        } else {
                                            var59 = parent3._level.map;
                                        }
                                        if (var290 >= 0 && var290 < var59.wid && var303 >= 0 && var303 < var59.hei) {
                                            var452 = var59.collisions;
                                            var453 = var59.wid;
                                            var455 = var290 + var303 * var453;
                                            var457 = var452[var455];
                                            if (var457 & 8 != 0) {
                                                if (var290 < 0 || var290 >= var59.wid || var303 + 1 < 0 || var303 + 1 >= var59.hei || var59.collisions[var290 + (var303 + 1) * var59.wid] & 1 != 0) {
                                                    var65 = var290 >= 0 && var290 < var59.wid && var303 - 1 >= 0 && var303 - 1 < var59.hei && var59.collisions[var290 + (var303 - 1) * var59.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (parent3._level == null) {
                                    var59 = null;
                                } else {
                                    var59 = parent3._level.map;
                                }
                                if (var290 >= 0 && var290 < var59.wid && var303 >= 0 && var303 < var59.hei) {
                                    var452 = var59.collisions;
                                    var453 = var59.wid;
                                    var455 = var290 + var303 * var453;
                                    var457 = var452[var455];
                                    if (var457 & 8 != 0) {
                                        if (var290 < 0 || var290 >= var59.wid || var303 + 1 < 0 || var303 + 1 >= var59.hei || var59.collisions[var290 + (var303 + 1) * var59.wid] & 1 != 0) {
                                            var65 = var290 >= 0 && var290 < var59.wid && var303 - 1 >= 0 && var303 - 1 < var59.hei && var59.collisions[var290 + (var303 - 1) * var59.wid] & 512 != 0;
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            }
                            if (!var65) {
                                if (parent3._level == null) {
                                    var502 = null;
                                } else {
                                    var502 = parent3._level.map;
                                }
                                var504 = cast(null, Int);
                                wid9 = var502.wid;
                                var507 = var290 + var303 * var502.wid;
                                if (var507 >= var502.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    fastSpots3 = cast var502.fastSpots;
                                    var512 = var502.fastSpots[var507];
                                    if (var512 != null) {
                                        if (var504 > 31) {
                                            var516 = var512.high;
                                        } else {
                                            var516 = var512.low;
                                        }
                                        var66 = var516 & 1 << var504 != 0;
                                    } else {
                                        var66 = false;
                                    }
                                }
                            } else {
                                var66 = true;
                            }
                            var521 = !var66;
                        } else {
                            var521 = true;
                        }
                        if (var521) {
                            var259 = false;
                        } else {
                            var524 = var303 - var281;
                            var525 = var290 - var268;
                            var527 = (var524 < 0 ? -var524 : var524);
                            var529 = (var525 < 0 ? -var525 : var525);
                            var530 = var527 > var529;
                            if (var527 > var529) {
                                var304 = var281;
                                var53 = var268;
                                var54 = var303;
                                var55 = var290;
                            }
                            if (var54 < var304) {
                                var531 = var304;
                                var304 = var54;
                                var54 = var531;
                                var532 = var53;
                                var53 = var55;
                                var55 = var532;
                            }
                            var533 = var54 - var304;
                            var534 = var55 - var53;
                            var536 = Math.floor((var55 - var53 < 0 ? -var534 : var534));
                            var540 = Math.floor(var533 / 2.0);
                            var70 = var53;
                            var71 = (var53 < var55 ? 1 : -1);
                            var541 = true;
                            if (var530) {
                                var73 = var54 + 1;
                                for (var542 in var304...var73) {
                                    if (parent3._level == null) {
                                        var544 = null;
                                    } else {
                                        var544 = parent3._level.map;
                                    }
                                    if (var70 >= 0 && var70 < var544.wid && var542 >= 0 && var542 < var544.hei) {
                                        if (var70 >= 0 && var70 < var544.wid && var542 >= 0 && var542 < var544.hei) {
                                            wid4 = var544.wid;
                                            var563 = var544.collisions[var70 + var542 * var544.wid] & 1 != 0;
                                        } else {
                                            var563 = true;
                                        }
                                        if (var563) {
                                            wid10 = var544.wid;
                                            if (var544.collisions[var70 + var542 * var544.wid] & 4 == 0) {
                                                if (parent3._level == null) {
                                                    var577 = null;
                                                } else {
                                                    var577 = parent3._level.map;
                                                }
                                                if (var70 >= 0 && var70 < var577.wid && var542 >= 0 && var542 < var577.hei) {
                                                    var583 = var577.collisions;
                                                    var584 = var577.wid;
                                                    var586 = var70 + var542 * var584;
                                                    var588 = var583[var586];
                                                    if (var588 & 8 != 0) {
                                                        if (var70 < 0 || var70 >= var577.wid || var542 + 1 < 0 || var542 + 1 >= var577.hei || var577.collisions[var70 + (var542 + 1) * var577.wid] & 1 != 0) {
                                                            var79 = var70 >= 0 && var70 < var577.wid && var542 - 1 >= 0 && var542 - 1 < var577.hei && var577.collisions[var70 + (var542 - 1) * var577.wid] & 512 != 0;
                                                        } else {
                                                            var79 = true;
                                                        }
                                                    } else {
                                                        var79 = false;
                                                    }
                                                } else {
                                                    var79 = false;
                                                }
                                            } else {
                                                var79 = true;
                                            }
                                        } else {
                                            var79 = true;
                                        }
                                    } else {
                                        if (parent3._level == null) {
                                            var577 = null;
                                        } else {
                                            var577 = parent3._level.map;
                                        }
                                        if (var70 >= 0 && var70 < var577.wid && var542 >= 0 && var542 < var577.hei) {
                                            var583 = var577.collisions;
                                            var584 = var577.wid;
                                            var586 = var70 + var542 * var584;
                                            var588 = var583[var586];
                                            if (var588 & 8 != 0) {
                                                if (var70 < 0 || var70 >= var577.wid || var542 + 1 < 0 || var542 + 1 >= var577.hei || var577.collisions[var70 + (var542 + 1) * var577.wid] & 1 != 0) {
                                                    var79 = var70 >= 0 && var70 < var577.wid && var542 - 1 >= 0 && var542 - 1 < var577.hei && var577.collisions[var70 + (var542 - 1) * var577.wid] & 512 != 0;
                                                } else {
                                                    var79 = true;
                                                }
                                            } else {
                                                var79 = false;
                                            }
                                        } else {
                                            var79 = false;
                                        }
                                    }
                                    if (!var79) {
                                        if (parent3._level == null) {
                                            var631 = null;
                                        } else {
                                            var631 = parent3._level.map;
                                        }
                                        var633 = cast(null, Int);
                                        wid11 = var631.wid;
                                        var636 = var70 + var542 * var631.wid;
                                        if (var636 >= var631.fastSpots.length) {
                                            var81 = false;
                                        } else {
                                            fastSpots4 = cast var631.fastSpots;
                                            var641 = var631.fastSpots[var636];
                                            if (var641 != null) {
                                                if (var633 > 31) {
                                                    var645 = var641.high;
                                                } else {
                                                    var645 = var641.low;
                                                }
                                                var81 = var645 & 1 << var633 != 0;
                                            } else {
                                                var81 = false;
                                            }
                                        }
                                    } else {
                                        var81 = true;
                                    }
                                    if (!var81) {
                                        var541 = false;
                                        break;
                                    }
                                    var651 = var540 - var536;
                                    var540 = var651;
                                    if (var651 < 0) {
                                        var70 += var71;
                                        var540 += var533;
                                    }
                                }
                            } else {
                                var657 = var54 + 1;
                                for (var658 in var304...var657) {
                                    if (parent3._level == null) {
                                        var660 = null;
                                    } else {
                                        var660 = parent3._level.map;
                                    }
                                    if (var658 >= 0 && var658 < var660.wid && var70 >= 0 && var70 < var660.hei) {
                                        if (var658 >= 0 && var658 < var660.wid && var70 >= 0 && var70 < var660.hei) {
                                            wid12 = var660.wid;
                                            var682 = var660.collisions[var658 + var70 * var660.wid] & 1 != 0;
                                        } else {
                                            var682 = true;
                                        }
                                        if (var682) {
                                            wid13 = var660.wid;
                                            if (var660.collisions[var658 + var70 * var660.wid] & 4 == 0) {
                                                if (parent3._level == null) {
                                                    var696 = null;
                                                } else {
                                                    var696 = parent3._level.map;
                                                }
                                                if (var658 >= 0 && var658 < var696.wid && var70 >= 0 && var70 < var696.hei) {
                                                    var702 = var696.collisions;
                                                    var703 = var696.wid;
                                                    var705 = var658 + var70 * var703;
                                                    var707 = var702[var705];
                                                    if (var707 & 8 != 0) {
                                                        if (var658 < 0 || var658 >= var696.wid || var70 + 1 < 0 || var70 + 1 >= var696.hei || var696.collisions[var658 + (var70 + 1) * var696.wid] & 1 != 0) {
                                                            var751 = var658 >= 0 && var658 < var696.wid && var70 - 1 >= 0 && var70 - 1 < var696.hei && var696.collisions[var658 + (var70 - 1) * var696.wid] & 512 != 0;
                                                        } else {
                                                            var751 = true;
                                                        }
                                                    } else {
                                                        var751 = false;
                                                    }
                                                } else {
                                                    var751 = false;
                                                }
                                            } else {
                                                var751 = true;
                                            }
                                        } else {
                                            var751 = true;
                                        }
                                    } else {
                                        if (parent3._level == null) {
                                            var696 = null;
                                        } else {
                                            var696 = parent3._level.map;
                                        }
                                        if (var658 >= 0 && var658 < var696.wid && var70 >= 0 && var70 < var696.hei) {
                                            var702 = var696.collisions;
                                            var703 = var696.wid;
                                            var705 = var658 + var70 * var703;
                                            var707 = var702[var705];
                                            if (var707 & 8 != 0) {
                                                if (var658 < 0 || var658 >= var696.wid || var70 + 1 < 0 || var70 + 1 >= var696.hei || var696.collisions[var658 + (var70 + 1) * var696.wid] & 1 != 0) {
                                                    var751 = var658 >= 0 && var658 < var696.wid && var70 - 1 >= 0 && var70 - 1 < var696.hei && var696.collisions[var658 + (var70 - 1) * var696.wid] & 512 != 0;
                                                } else {
                                                    var751 = true;
                                                }
                                            } else {
                                                var751 = false;
                                            }
                                        } else {
                                            var751 = false;
                                        }
                                    }
                                    if (!var751) {
                                        if (parent3._level == null) {
                                            var753 = null;
                                        } else {
                                            var753 = parent3._level.map;
                                        }
                                        var755 = cast(null, Int);
                                        wid14 = var753.wid;
                                        var758 = var658 + var70 * var753.wid;
                                        if (var758 >= var753.fastSpots.length) {
                                            var761 = false;
                                        } else {
                                            fastSpots5 = cast var753.fastSpots;
                                            var764 = var753.fastSpots[var758];
                                            if (var764 != null) {
                                                if (var755 > 31) {
                                                    var768 = var764.high;
                                                } else {
                                                    var768 = var764.low;
                                                }
                                                var761 = var768 & 1 << var755 != 0;
                                            } else {
                                                var761 = false;
                                            }
                                        }
                                    } else {
                                        var761 = true;
                                    }
                                    if (!var761) {
                                        var541 = false;
                                        break;
                                    }
                                    var774 = var540 - var536;
                                    var540 = var774;
                                    if (var774 < 0) {
                                        var70 += var71;
                                        var540 += var533;
                                    }
                                }
                            }
                            var259 = var541;
                        }
                    } else {
                        var778 = var268;
                        var779 = var281;
                        var780 = var290;
                        var781 = var303;
                        isPositionEmptyWithoutOneWay2 = parent3.isPositionEmptyWithoutOneWay;
                        if (isPositionEmptyWithoutOneWay2(var268, var281) && isPositionEmptyWithoutOneWay2(var290, var303)) {
                            var785 = var303 - var281;
                            var786 = var290 - var268;
                            var788 = (var785 < 0 ? -var785 : var785);
                            var790 = (var786 < 0 ? -var786 : var786);
                            var791 = var788 > var790;
                            if (var788 > var790) {
                                var778 = var281;
                                var779 = var268;
                                var780 = var303;
                                var781 = var290;
                            }
                            if (var780 < var778) {
                                var792 = var778;
                                var778 = var780;
                                var780 = var792;
                                var793 = var779;
                                var779 = var781;
                                var781 = var793;
                            }
                            var794 = var780 - var778;
                            var795 = var781 - var779;
                            var799 = Math.floor((var781 - var779 < 0 ? -var795 : var795));
                            var803 = Math.floor(var794 / 2.0);
                            var804 = var779;
                            var805 = (var779 < var781 ? 1 : -1);
                            var806 = true;
                            if (var791) {
                                var809 = var780 + 1;
                                for (var810 in var778...var809) {
                                    var811 = isPositionEmptyWithoutOneWay2(var804, var810);
                                    if (!var811) {
                                        var806 = false;
                                        break;
                                    }
                                    var813 = var803 - var799;
                                    var803 = var813;
                                    if (var813 < 0) {
                                        var804 += var805;
                                        var803 += var794;
                                    }
                                }
                            } else {
                                var819 = var780 + 1;
                                for (var820 in var778...var819) {
                                    var821 = isPositionEmptyWithoutOneWay2(var820, var804);
                                    if (!var821) {
                                        var806 = false;
                                        break;
                                    }
                                    var823 = var803 - var799;
                                    var803 = var823;
                                    if (var823 < 0) {
                                        var804 += var805;
                                        var803 += var794;
                                    }
                                }
                            }
                            var259 = var806;
                        } else {
                            var259 = false;
                        }
                    }
                }
                var828 = !var259;
            } else {
                var828 = false;
            }
            if (var828) {
                dhAll12 = cast dh.all;
                dh.all[var214].out = true;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var838 in 0...dhElementsCount5) {
            dhAll13 = cast dh.all;
            if (!dh.all[var838].out) {
                dhAll14 = cast dh.all;
                var847 = dh.all[var838];
                item12 = var847.item;
                item13 = var847.item;
                var852 = this._level;
                viewport2 = this._level.viewport;
                cx12 = item13.cx;
                cx13 = item13.cx;
                xr6 = item13.xr;
                var856 = cx13 + item13.xr;
                cy12 = item13.cy;
                cy13 = item13.cy;
                yr6 = item13.yr;
                var864 = (cy13 + item13.yr) * 24.0;
                hei6 = item13.hei;
                var868 = var864 - item13.hei * 0.5;
                if (this._baseInfCache == null) {
                    item14 = this.item;
                    if (item14._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item14.kind;
                        switch (kind3) {
                            case Weapon(enumParam1021):
                                var10 = enumParam1021;
                            case Active(enumParam1022):
                                var10 = enumParam1022;
                            case Talisman(enumParam1023):
                                var10 = enumParam1023;
                            case BagItem(enumParam1024):
                                var10 = enumParam1024;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1025):
                                var10 = enumParam1025;
                            case PreciousLoot(enumParam1026):
                                var10 = enumParam1026;
                            case Meta(enumParam1027):
                                var10 = enumParam1027;
                            case Perk(enumParam1028):
                                var10 = enumParam1028;
                            case Skin(enumParam1029):
                                var10 = enumParam1029;
                            case Head(enumParam1030):
                                var10 = enumParam1030;
                            case Aspect(enumParam1031):
                                var10 = enumParam1031;
                            case BossRushStatueUnlock(enumParam1032):
                                var10 = enumParam1032;
                        }
                        byId2 = dataItem2.byId;
                        item14._itemData = dataItem2.byId.get(var10);
                    }
                    var84 = item14._itemData;
                    this._baseInfCache = var84;
                } else {
                    var84 = this._baseInfCache;
                }
                props2 = var84.props;
                propsLimit = Std.int(cast(var84.props.limit, Float));
                x2 = viewport2.x;
                var896 = var856 * 24.0 - viewport2.x;
                var898 = (var896 < 0.0 ? -var896 : var896);
                wid15 = viewport2.wid;
                if ((viewport2.wid >> 1) + propsLimit >= var898) {
                    y2 = viewport2.y;
                    var905 = var868 - viewport2.y;
                    var907 = (var905 < 0.0 ? -var905 : var905);
                    hei7 = viewport2.hei;
                    var913 = var907 <= (viewport2.hei >> 1) + propsLimit;
                } else {
                    var913 = false;
                }
                var915 = !var913;
            } else {
                var915 = false;
            }
            if (var915) {
                dhAll15 = cast dh.all;
                dh.all[var838].out = true;
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var925 in 0...dhElementsCount6) {
            dhAll16 = cast dh.all;
            if (!dh.all[var925].out) {
                dhAll17 = cast dh.all;
                var934 = dh.all[var925];
                score2 = var934.score;
                dhAll18 = cast dh.all;
                var85 = dh.all[var925];
                item15 = var85.item;
                item16 = var85.item;
                affects4 = item16.affects;
                var934.score = score2 + (item16.affects[127].length > 0 ? 100.0 : 0.0);
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var956 in 0...dhElementsCount7) {
            dhAll19 = cast dh.all;
            if (!dh.all[var956].out) {
                dhAll20 = cast dh.all;
                var965 = dh.all[var956];
                score3 = var965.score;
                dhAll21 = cast dh.all;
                var971 = dh.all[var956];
                item17 = var971.item;
                var965.score = score3 + (var971.item : en.Mob).countAffect(126) * -10;
            }
        }
        var dhElementsCount8: Int = dh.elementsCount;
        for (var984 in 0...dhElementsCount8) {
            dhAll22 = cast dh.all;
            if (!dh.all[var984].out) {
                dhAll23 = cast dh.all;
                var993 = dh.all[var984];
                item18 = var993.item;
                var993.item;
                dhAll24 = cast dh.all;
                var1000 = dh.all[var984];
                var1000.score += Math.random();
            }
        }
        this.target = dh.getBest();
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            if (this.cd != null) {
                return this.cd.fastCheck.exists(230686720);
            }
            return false;
        }
        return true;
    }

    public override function fixedUpdate(): Void {
        var var6: Array<String>;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String = "";
        var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var28: Bool;
        var var94: Bool;
        var dist: Float;
        var var107: Float;
        var var115: Float;
        var var128: Float;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var156: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var40: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if ((this.cd == null || !this.cd.fastCheck.exists(230686720)) && !this.cd.fastCheck.exists(1317011456)) {
            if (this.isImpatient() && (this.cd == null || !this.cd.fastCheck.exists(230686720))) {
                var6 = cast this.impatientDeck;
            } else {
                var6 = cast this.smallTalkDeck;
            }
            this.swordSay(var6);
        }
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
        }
        super.fixedUpdate();
        if (this.aiLocked()) {
            return;
        }
        if (this.target != null) {
            var countAffect2: Int = this.target.countAffect(126);
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam257):
                            var25 = enumParam257;
                        case Active(enumParam258):
                            var25 = enumParam258;
                        case Talisman(enumParam259):
                            var25 = enumParam259;
                        case BagItem(enumParam260):
                            var25 = enumParam260;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam261):
                            var25 = enumParam261;
                        case PreciousLoot(enumParam262):
                            var25 = enumParam262;
                        case Meta(enumParam263):
                            var25 = enumParam263;
                        case Perk(enumParam264):
                            var25 = enumParam264;
                        case Skin(enumParam265):
                            var25 = enumParam265;
                        case Head(enumParam266):
                            var25 = enumParam266;
                        case Aspect(enumParam267):
                            var25 = enumParam267;
                        case BossRushStatueUnlock(enumParam268):
                            var25 = enumParam268;
                    }
                    item3._itemData = dataItem.byId.get(var25);
                }
                var27 = item3._itemData;
                this._baseInfCache = var27;
            } else {
                var27 = this._baseInfCache;
            }
            var28 = countAffect2 >= cast(var27.props.maxNumberOfMarks, Int);
        } else {
            var28 = false;
        }
        if (var28) {
            this.initTarget();
        }
        if (this.target != null) {
            var target2: Entity = this.target;
            var94 = target2.life > 0 && !target2.destroyed;
        } else {
            var94 = false;
        }
        if (var94) {
            this.updateAttack();
            return;
        }
        if (this.target == null && (!this.move.hasTarget() || this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0))) {
            var parent5: Entity = this.parent;
            if (parent5 == null) {
                dist = 99999.0;
            } else {
                if (parent5 == null) {
                    var107 = 99999.0;
                } else {
                    var115 = this.cx + this.xr - (parent5.cx + parent5.xr);
                    var128 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    var107 = var115 * var115 + var128 * var128;
                }
                dist = Math.sqrt(var107);
            }
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam269):
                            var25 = enumParam269;
                        case Active(enumParam270):
                            var25 = enumParam270;
                        case Talisman(enumParam271):
                            var25 = enumParam271;
                        case BagItem(enumParam272):
                            var25 = enumParam272;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam273):
                            var25 = enumParam273;
                        case PreciousLoot(enumParam274):
                            var25 = enumParam274;
                        case Meta(enumParam275):
                            var25 = enumParam275;
                        case Perk(enumParam276):
                            var25 = enumParam276;
                        case Skin(enumParam277):
                            var25 = enumParam277;
                        case Head(enumParam278):
                            var25 = enumParam278;
                        case Aspect(enumParam279):
                            var25 = enumParam279;
                        case BossRushStatueUnlock(enumParam280):
                            var25 = enumParam280;
                    }
                    item4._itemData = dataItem2.byId.get(var25);
                }
                var156 = item4._itemData;
                this._baseInfCache = var156;
            } else {
                var156 = this._baseInfCache;
            }
            var t: Float = dist / cast(var156.props.distance, Float);
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam281):
                            var25 = enumParam281;
                        case Active(enumParam282):
                            var25 = enumParam282;
                        case Talisman(enumParam283):
                            var25 = enumParam283;
                        case BagItem(enumParam284):
                            var25 = enumParam284;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam285):
                            var25 = enumParam285;
                        case PreciousLoot(enumParam286):
                            var25 = enumParam286;
                        case Meta(enumParam287):
                            var25 = enumParam287;
                        case Perk(enumParam288):
                            var25 = enumParam288;
                        case Skin(enumParam289):
                            var25 = enumParam289;
                        case Head(enumParam290):
                            var25 = enumParam290;
                        case Aspect(enumParam291):
                            var25 = enumParam291;
                        case BossRushStatueUnlock(enumParam292):
                            var25 = enumParam292;
                    }
                    item5._itemData = dataItem3.byId.get(var25);
                }
                var39 = item5._itemData;
                this._baseInfCache = var39;
            } else {
                var39 = this._baseInfCache;
            }
            var propsSpeed: Float = cast(var39.props.speed, Float);
            if (this._baseInfCache == null) {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam293):
                            var25 = enumParam293;
                        case Active(enumParam294):
                            var25 = enumParam294;
                        case Talisman(enumParam295):
                            var25 = enumParam295;
                        case BagItem(enumParam296):
                            var25 = enumParam296;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam297):
                            var25 = enumParam297;
                        case PreciousLoot(enumParam298):
                            var25 = enumParam298;
                        case Meta(enumParam299):
                            var25 = enumParam299;
                        case Perk(enumParam300):
                            var25 = enumParam300;
                        case Skin(enumParam301):
                            var25 = enumParam301;
                        case Head(enumParam302):
                            var25 = enumParam302;
                        case Aspect(enumParam303):
                            var25 = enumParam303;
                        case BossRushStatueUnlock(enumParam304):
                            var25 = enumParam304;
                    }
                    item6._itemData = dataItem4.byId.get(var25);
                }
                var40 = item6._itemData;
                this._baseInfCache = var40;
            } else {
                var40 = this._baseInfCache;
            }
            this.move.speed = propsSpeed + (cast(var40.props.speed2, Float) - propsSpeed) * t;
            var parent6: Entity = this.parent;
            var parent4: Entity = this.parent;
            this.move.gotoPixel((parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY);
        }
        this.move.update();
        if (this.dx < 0.0) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        } else {
            if (this.dx > 0.0) {
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                this.dir = 1;
            }
        }
    }

    public function updateAttack(): Void {
        if (this.currentAttackId < 0) {
            this.currentAttackId = Std.random(this.attackList.length - 1 + 1);
        }
        if (this.nextAttackId < 0) {
            this.nextAttackId = 1 + Std.random(this.attackList.length - 1 - 1 + 1);
            if (this.nextAttackId == this.currentAttackId) {
                this.nextAttackId--;
            }
        }
        if (this.target != null) {
            if (!(0.0 < this.attackList[this.currentAttackId].chargeF) && this.attackList[this.currentAttackId].isReady()) {
                this.attackList[this.currentAttackId].prepare(null);
            }
        }
    }

    public override function postUpdate(): Void {
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var28: String = "";
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var103: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var37: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        super.postUpdate();
        if (this.cd == null || !this.cd.fastCheck.exists(230686720)) {
            this._level.fx.tailLine(this, this.fxColor, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        }
        if (!this.item.hasAffix("DurabilityUp")) {
            var heroItem: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
            if (heroItem != null && heroItem.getCountdown() == null) {
                heroItem.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var time: Float;
        var var13: Int;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            time = this.savedDepopCd;
        } else {
            time = this.getRemainingTime();
        }
        if (time >= 0.0) {
            var13 = Std.int(time);
        } else {
            var var14: Int = Std.int(time);
            var13 = (time == var14 ? var14 : var14 - 1);
        }
        return { i: var13, max: null };
    };
            }
        }
        if (!this.isImpatient()) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam224):
                            var28 = enumParam224;
                        case Active(enumParam225):
                            var28 = enumParam225;
                        case Talisman(enumParam226):
                            var28 = enumParam226;
                        case BagItem(enumParam227):
                            var28 = enumParam227;
                        case __D_Passive:
                            var28 = null;
                        case Consumable(enumParam228):
                            var28 = enumParam228;
                        case PreciousLoot(enumParam229):
                            var28 = enumParam229;
                        case Meta(enumParam230):
                            var28 = enumParam230;
                        case Perk(enumParam231):
                            var28 = enumParam231;
                        case Skin(enumParam232):
                            var28 = enumParam232;
                        case Head(enumParam233):
                            var28 = enumParam233;
                        case Aspect(enumParam234):
                            var28 = enumParam234;
                        case BossRushStatueUnlock(enumParam235):
                            var28 = enumParam235;
                    }
                    item3._itemData = dataItem.byId.get(var28);
                }
                var31 = item3._itemData;
                this._baseInfCache = var31;
            } else {
                var31 = this._baseInfCache;
            }
            super.setGlowColor(cast(var31.props.color, Int), null, null, null);
        } else {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam236):
                            var28 = enumParam236;
                        case Active(enumParam237):
                            var28 = enumParam237;
                        case Talisman(enumParam238):
                            var28 = enumParam238;
                        case BagItem(enumParam239):
                            var28 = enumParam239;
                        case __D_Passive:
                            var28 = null;
                        case Consumable(enumParam240):
                            var28 = enumParam240;
                        case PreciousLoot(enumParam241):
                            var28 = enumParam241;
                        case Meta(enumParam242):
                            var28 = enumParam242;
                        case Perk(enumParam243):
                            var28 = enumParam243;
                        case Skin(enumParam244):
                            var28 = enumParam244;
                        case Head(enumParam245):
                            var28 = enumParam245;
                        case Aspect(enumParam246):
                            var28 = enumParam246;
                        case BossRushStatueUnlock(enumParam247):
                            var28 = enumParam247;
                    }
                    item4._itemData = dataItem2.byId.get(var28);
                }
                var103 = item4._itemData;
                this._baseInfCache = var103;
            } else {
                var103 = this._baseInfCache;
            }
            var propsColor2: Int = cast(var103.props.color2, Int);
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam248):
                            var28 = enumParam248;
                        case Active(enumParam249):
                            var28 = enumParam249;
                        case Talisman(enumParam250):
                            var28 = enumParam250;
                        case BagItem(enumParam251):
                            var28 = enumParam251;
                        case __D_Passive:
                            var28 = null;
                        case Consumable(enumParam252):
                            var28 = enumParam252;
                        case PreciousLoot(enumParam253):
                            var28 = enumParam253;
                        case Meta(enumParam254):
                            var28 = enumParam254;
                        case Perk(enumParam255):
                            var28 = enumParam255;
                        case Skin(enumParam256):
                            var28 = enumParam256;
                        case Head(enumParam257):
                            var28 = enumParam257;
                        case Aspect(enumParam258):
                            var28 = enumParam258;
                        case BossRushStatueUnlock(enumParam259):
                            var28 = enumParam259;
                    }
                    item5._itemData = dataItem3.byId.get(var28);
                }
                var35 = item5._itemData;
                this._baseInfCache = var35;
            } else {
                var35 = this._baseInfCache;
            }
            var propsColor: Int = cast(var35.props.color, Int);
            var remainingTime: Float = this.getRemainingTime();
            if (this._baseInfCache == null) {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam260):
                            var28 = enumParam260;
                        case Active(enumParam261):
                            var28 = enumParam261;
                        case Talisman(enumParam262):
                            var28 = enumParam262;
                        case BagItem(enumParam263):
                            var28 = enumParam263;
                        case __D_Passive:
                            var28 = null;
                        case Consumable(enumParam264):
                            var28 = enumParam264;
                        case PreciousLoot(enumParam265):
                            var28 = enumParam265;
                        case Meta(enumParam266):
                            var28 = enumParam266;
                        case Perk(enumParam267):
                            var28 = enumParam267;
                        case Skin(enumParam268):
                            var28 = enumParam268;
                        case Head(enumParam269):
                            var28 = enumParam269;
                        case Aspect(enumParam270):
                            var28 = enumParam270;
                        case BossRushStatueUnlock(enumParam271):
                            var28 = enumParam271;
                    }
                    item6._itemData = dataItem4.byId.get(var28);
                }
                var37 = item6._itemData;
                this._baseInfCache = var37;
            } else {
                var37 = this._baseInfCache;
            }
            var var159: Float = remainingTime / cast(var37.props.lock, Float);
            var var165: Float = (propsColor2 >>> 16 & 255) / (cast 255);
            var var172: Float = (propsColor2 >>> 8 & 255) / (cast 255);
            var var177: Float = (propsColor2 & 255) / (cast 255);
            var var184: Float = (propsColor >>> 16 & 255) / (cast 255);
            var var191: Float = (propsColor >>> 8 & 255) / (cast 255);
            var var196: Float = (propsColor & 255) / (cast 255);
            var max2: Float = Math.max(0.0, var159);
            var min2: Float = Math.min(1.0, max2);
            super.setGlowColor(Std.int((var165 + (var184 - var165) * min2) * 255.0) << 16 | Std.int((var172 + (var191 - var172) * min2) * 255.0) << 8 | Std.int((var177 + (var196 - var177) * min2) * 255.0), null, null, null);
        }
    }

    public override function depop(): Void {
        var var29: Int;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            super.debuff(null);
        }
        super.depop();
        var parent2: Entity = this.parent;
        var fx2: Fx = this._level.fx;
        var var18: Float = this.cx + this.xr;
        var var28: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (parent2 == null) {
            var29 = this.dir;
        } else {
            var29 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.frostExplosion(var18 * 24.0, var28, -var29, 24.0, this.fxColor);
    }

    public override function buff(buffItem: tool.InventItem): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(230686720);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.onDebuff(buffItem);
        } else {
            var cd3: tool.Cooldown = this.cd;
            var var29: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(230686720);
            if (get3 == null || var29 >= get3.frames || !false) {
                if (var29 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(230686720, var29);
                        cd3.fastCheck.set(230686720, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            this.onBuff(buffItem);
        }
    }

    public override function onBuff(buffItem: tool.InventItem): Void {
        super.onBuff(buffItem);
        (cast this.parent : en.Hero).activeSkillsManager.startCooldownForItem(buffItem, 0.5);
        for (skill in this.attackList) {
            skill.interrupt();
        }
        this.visible = false;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_sword_grab.wav", hxd.res.Sound) : hxd.res.Sound);
        var parent3: Entity = this.parent;
        var parent2: Entity = this.parent;
        lAudio2.playEventAt(loadCache2, (parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, 0.5, null, null);
        this.overrideEquipedWeapon(true);
        this.savedDepopCd = this.getRemainingTime();
        this.unsetDepopTimer();
        this.swordSay(this.grabDeck);
    }

    public function getStoredWeaponItem(): tool.InventItem {
        return this.replacedWeaponItem;
    }

    public function overrideEquipedWeapon(withFeedbacks: Bool): Void {
        var var35: Int;
        var chosenWeapon: tool.Cooldown.Weapon = this.chooseWeaponToReplace();
        if (chosenWeapon != null && chosenWeapon.wInfos.item != "NotFlyingSword") {
            this.replacedWeaponItem = chosenWeapon.item;
            (cast this.parent : en.Hero).inventory.remove(chosenWeapon.item);
            chosenWeapon.dispose();
        } else {
            this.replacedWeaponItem = null;
        }
        this.equipWeapon();
        this.initReplacedWeapon();
        if (withFeedbacks) {
            (cast this.parent : en.Hero).highlighHudSlotFor(this.weaponItem, 30719, 0.5);
            var tile: h2d.Tile = (cast this.parent : en.Hero).spr.lib.getTile("AtkFlyingSwordC", 11, 0.5, 0.5, null).clone();
            var os: tool.OnionSkin = tool.OnionSkin.fromEntity((cast this.parent : en.Hero), tile, this.fxColor, cast 1, cast 1, false);
            var parent3: Entity = (cast this.parent : en.Hero);
            var fx2: Fx = this._level.fx;
            var parent4: en.Hero = (cast this.parent : en.Hero);
            var fxColor2: Int = this.fxColor;
            if (parent3 == null) {
                var35 = this.dir;
            } else {
                var35 = ((parent3.cx + parent3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            fx2.shieldParryStart(parent4, fxColor2, -var35);
            var parent5: en.Hero = (cast this.parent : en.Hero);
            var parent2: en.Hero = (cast this.parent : en.Hero);
            this._level.fx.tailLineFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (parent5.cx + parent5.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, this.fxColor, 0.5, 2.0, 1.0);
        }
    }

    public function initReplacedWeapon(): Void {
        var var19: Bool;
        var var17: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var24: Bool;
        var var29: Int;
        var var28: Int;
        if (this.replacedWeaponItem == null) {
            if (this.replacedWeapon != null) {
                this.replacedWeapon.dispose();
                this.replacedWeapon = null;
            }
            return;
        }
        this.replacedWeapon = tool.Cooldown.Weapon.create((cast this.parent : en.Hero), this.replacedWeaponItem);
        this.replacedWeaponItem.removeAllAffixes("ShopRerolled");
        this.replacedWeaponItem.restoreAmmoOnReload(this._level);
        var replacedWeaponItem2: tool.InventItem = this.replacedWeaponItem;
        var ammo2: Int = replacedWeaponItem2.ammo;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var19 = false;
        } else {
            var kind2: tool.InventItemKind = replacedWeaponItem2.kind;
            switch (kind2) {
                case Weapon(enumParam76):
                    var17 = enumParam76;
                case Active(enumParam77):
                    var17 = enumParam77;
                case Talisman(enumParam78):
                    var17 = enumParam78;
                case BagItem(enumParam79):
                    var17 = enumParam79;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam80):
                    var17 = enumParam80;
                case PreciousLoot(enumParam81):
                    var17 = enumParam81;
                case Meta(enumParam82):
                    var17 = enumParam82;
                case Perk(enumParam83):
                    var17 = enumParam83;
                case Skin(enumParam84):
                    var17 = enumParam84;
                case Head(enumParam85):
                    var17 = enumParam85;
                case Aspect(enumParam86):
                    var17 = enumParam86;
                case BossRushStatueUnlock(enumParam87):
                    var17 = enumParam87;
            }
            var19 = var17 != null;
        }
        if (var19) {
            if (replacedWeaponItem2._itemData == null) {
                dataItem = Data.item;
                kind3 = replacedWeaponItem2.kind;
                switch (kind3) {
                    case Weapon(enumParam88):
                        var17 = enumParam88;
                    case Active(enumParam89):
                        var17 = enumParam89;
                    case Talisman(enumParam90):
                        var17 = enumParam90;
                    case BagItem(enumParam91):
                        var17 = enumParam91;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam92):
                        var17 = enumParam92;
                    case PreciousLoot(enumParam93):
                        var17 = enumParam93;
                    case Meta(enumParam94):
                        var17 = enumParam94;
                    case Perk(enumParam95):
                        var17 = enumParam95;
                    case Skin(enumParam96):
                        var17 = enumParam96;
                    case Head(enumParam97):
                        var17 = enumParam97;
                    case Aspect(enumParam98):
                        var17 = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        var17 = enumParam99;
                }
                replacedWeaponItem2._itemData = dataItem.byId.get(var17);
            }
            var24 = replacedWeaponItem2._itemData.commonProps.ammo != null;
        } else {
            var24 = false;
        }
        if (var24) {
            var maxAmmo: Int = replacedWeaponItem2.getMaxAmmo();
            if (ammo2 < 0) {
                var29 = 0;
            } else {
                if (maxAmmo < ammo2) {
                    var29 = maxAmmo;
                } else {
                    var29 = ammo2;
                }
            }
            var28 = var29;
        } else {
            var28 = ammo2;
        }
        replacedWeaponItem2.ammo = var28;
    }

    public override function onDebuff(buffItem: tool.InventItem): Void {
        super.onDebuff(buffItem);
        (cast this.parent : en.Hero).activeSkillsManager.startCooldownForItem(buffItem, 0.5);
        this.removeOverrideWeapon(true);
        this.initReplacedWeapon();
        super.setPosCase(this.parent.cx, this.parent.cy, null, null);
        this.visible = true;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
        this._level.fx.petSpawn(this, 15640081);
        this.spr.get_anim().stopWithStateAnims();
        if (!this.item.hasAffix("DurabilityUp")) {
            this.setDepopTimer(Math.max(this.savedDepopCd, 2.0));
        }
        this.swordSay(this.releaseDeck);
    }

    public function removeOverrideWeapon(withFeedback: Bool): Void {
        var var6: Bool;
        if (this.weaponItem != null) {
            var parent2: en.Hero = (cast this.parent : en.Hero);
            var6 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var6 = false;
        }
        if (var6) {
            (cast this.parent : en.Hero).activeSkillsManager.saveItemCooldowns();
            (cast this.parent : en.Hero).inventory.remove(this.weaponItem);
            var oldItem: tool.InventItem = null;
            if (this.replacedWeaponItem != null) {
                oldItem = this.replacedWeaponItem;
                (cast this.parent : en.Hero).inventory.add(this.replacedWeaponItem);
                this.replacedWeaponItem = null;
            }
            (cast this.parent : en.Hero).onEquipedItemsChange(true, false, true);
            if (withFeedback && oldItem != null) {
                (cast this.parent : en.Hero).highlighHudSlotFor(oldItem, 16724736, 0.5);
            }
        }
    }

    public function chooseWeaponToReplace(): tool.Cooldown.Weapon {
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon_it in (cast (cast this.parent : en.Hero).weaponsManager.mainWeapons : Array<tool.Cooldown.Weapon>)) {
            weapon = weapon_it;
            if (weapon == null) {
                return null;
            }
        }
        var nbNotFlyingSwords: Int = 0;
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon_it in (cast (cast this.parent : en.Hero).weaponsManager.mainWeapons : Array<tool.Cooldown.Weapon>)) {
            weapon = weapon_it;
            if (weapon.wInfos.item == "NotFlyingSword") {
                nbNotFlyingSwords++;
            }
        }
        if (nbNotFlyingSwords == (cast this.parent : en.Hero).weaponsManager.mainWeapons.length) {
            if (this.weaponItem == null) {
                return null;
            }
            for (weapon in (cast (cast this.parent : en.Hero).weaponsManager.mainWeapons : Array<tool.Cooldown.Weapon>)) {
                if (weapon.item.permanentId == this.weaponItem.permanentId) {
                    return weapon;
                }
            }
            return null;
        }
        if (nbNotFlyingSwords > 0) {
            for (weapon in (cast (cast this.parent : en.Hero).weaponsManager.mainWeapons : Array<tool.Cooldown.Weapon>)) {
                if (weapon.wInfos.item != "NotFlyingSword") {
                    return weapon;
                }
            }
            return null;
        }
        var buffItem: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
        if (buffItem == null) {
            return (cast this.parent : en.Hero).weaponsManager.mainWeapons[0];
        }
        return (cast this.parent : en.Hero).weaponsManager.mainWeapons[(cast this.parent : en.Hero).weaponsManager.mainWeapons.length - 1 - buffItem.posID];
    }

    public function generateWeaponItem(): tool.InventItem {
        var clonedItem: tool.InventItem = this.item.clone(false, "NotFlyingSword");
        return clonedItem;
    }

    public function equipWeapon(): Void {
        (cast this.parent : en.Hero).activeSkillsManager.saveItemCooldowns();
        if (this.weaponItem == null) {
            this.weaponItem = this.generateWeaponItem();
        }
        (cast this.parent : en.Hero).inventory.add(this.weaponItem);
        (cast this.parent : en.Hero).onEquipedItemsChange(true, false, true);
        var notFlyingSwordWeapon: tool.Cooldown.Weapon = null;
        for (weapon in (cast (cast this.parent : en.Hero).weaponsManager.mainWeapons : Array<tool.Cooldown.Weapon>)) {
            if (weapon != null && weapon.item == this.weaponItem) {
                notFlyingSwordWeapon = weapon;
                break;
            }
        }
        (cast notFlyingSwordWeapon : tool.weap.NotFlyingSword).swordPet = this;
    }

    public override function onBeginLongPress(): Void {
        super.lockAiS(1.0);
    }

    public override function noPetReaction(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "U30_SERENADE_NOPAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var25, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var cdInst2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var cd4: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var var62: Float;
        var var74: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var103: String;
        var cd5: tool.Cooldown;
        var cd6: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var118: Float;
        var var130: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var159: String;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get9: tool.Cooldown.CdInst;
        var var174: Float;
        var var186: Float;
        var get10: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var parent2: Entity;
        var var211: Int;
        var var225: Int;
        this._level.fx.attackAnnounce(this);
        var cd2: tool.Cooldown = this.cd;
        var var37: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd2.fastCheck.get(1321205760);
        if (get4 == null || var37 >= get4.frames || !false) {
            if (var37 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd2.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd2.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var37;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1321205760, var37);
                    cd2.fastCheck.set(1321205760, cdInst2);
                    cd2.cdList.push(cdInst2);
                }
            }
        }
        if (this.petCount == 0) {
            var var52: String = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_1", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var52, null, null, null);
                if (this.lastSay != null) {
                    cd3 = this.cd;
                    cd4 = this.cd;
                    get5 = this.cd.fastCheck.get(226492416);
                    if (get5 == null) {
                        var62 = 0.0;
                    } else {
                        var62 = get5.frames;
                    }
                    var74 = Math.ffloor(var62 / this.cd.baseFps * 0.7 * cd4.baseFps * 1000.0) / 1000.0;
                    get6 = cd3.fastCheck.get(226492416);
                    if (get6 == null || var74 >= get6.frames || !false) {
                        if (var74 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                cd3.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd3.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var74;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(226492416, var74);
                                cd3.fastCheck.set(226492416, cdInst3);
                                cd3.cdList.push(cdInst3);
                            }
                        }
                    }
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this.petCount == 1) {
                var103 = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var103, null, null, null);
                    if (this.lastSay != null) {
                        cd5 = this.cd;
                        cd6 = this.cd;
                        get7 = this.cd.fastCheck.get(226492416);
                        if (get7 == null) {
                            var118 = 0.0;
                        } else {
                            var118 = get7.frames;
                        }
                        var130 = Math.ffloor(var118 / this.cd.baseFps * 0.7 * cd6.baseFps * 1000.0) / 1000.0;
                        get8 = cd5.fastCheck.get(226492416);
                        if (get8 == null || var130 >= get8.frames || !false) {
                            if (var130 <= 0.0 && get8 != null) {
                                if (get8 != null) {
                                    cd5.cdList.remove(get8);
                                    get8.frames = 0.0;
                                    cd5.fastCheck.remove(get8.k);
                                }
                            } else {
                                if (get8 != null) {
                                    get8.frames = var130;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(226492416, var130);
                                    cd5.fastCheck.set(226492416, cdInst4);
                                    cd5.cdList.push(cdInst4);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var159 = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var159, null, null, null);
                    if (this.lastSay != null) {
                        cd7 = this.cd;
                        cd8 = this.cd;
                        get9 = this.cd.fastCheck.get(226492416);
                        if (get9 == null) {
                            var174 = 0.0;
                        } else {
                            var174 = get9.frames;
                        }
                        var186 = Math.ffloor(var174 / this.cd.baseFps * 0.7 * cd8.baseFps * 1000.0) / 1000.0;
                        get10 = cd7.fastCheck.get(226492416);
                        if (get10 == null || var186 >= get10.frames || !false) {
                            if (var186 <= 0.0 && get10 != null) {
                                if (get10 != null) {
                                    cd7.cdList.remove(get10);
                                    get10.frames = 0.0;
                                    cd7.fastCheck.remove(get10.k);
                                }
                            } else {
                                if (get10 != null) {
                                    get10.frames = var186;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(226492416, var186);
                                    cd7.fastCheck.set(226492416, cdInst5);
                                    cd7.cdList.push(cdInst5);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                parent2 = this.parent;
                if (parent2 == null) {
                    var211 = this.dir;
                } else {
                    var211 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var225 = (var211 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var225) {
                    this.onDirChange(var225);
                }
                this.dir = var225;
                this.spr.get_anim().play("atkB", null, null).onEnd(function() {
        var arg0Cd: tool.Cooldown;
        var arg0Cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var24: Float;
        var var84: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 1, null);
        atk.addTags([3, 7, 8, 9, 6, 10, 11, 12, 16]);
        tool.atk.AttackUtils.hit(atk, (cast this.parent : en.Hero));
        var var69: String = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_4", null);
        if (this.life > 0 && !this.destroyed) {
            this.say(var69, null, null, null);
            if (this.lastSay != null) {
                arg0Cd = this.cd;
                arg0Cd2 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var24 = 0.0;
                } else {
                    var24 = get2.frames;
                }
                var84 = Math.ffloor(var24 / this.cd.baseFps * 0.7 * arg0Cd2.baseFps * 1000.0) / 1000.0;
                get3 = arg0Cd.fastCheck.get(226492416);
                if (get3 == null || var84 >= get3.frames || !false) {
                    if (var84 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            arg0Cd.cdList.remove(get3);
                            get3.frames = 0.0;
                            arg0Cd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var84;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var84);
                            arg0Cd.fastCheck.set(226492416, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        this.depop();
    });
            }
        }
        this.petCount++;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var8: Bool;
        if (super.canBeActivated(by)) {
            var8 = this.cd != null && this.cd.fastCheck.exists(230686720);
        } else {
            return false;
        }
        return !var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.FlyingSword.__eclids;
    }

    public override function getCLID(): Int {
        return en.pet.FlyingSword.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var fxColor2: Int = this.fxColor;
        if (fxColor2 >= 0 && fxColor2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = fxColor2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), fxColor2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.replacedWeaponItem);
        __ctx.addKnownRef(this.weaponItem);
        var petCount2: Int = this.petCount;
        if (petCount2 >= 0 && petCount2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = petCount2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), petCount2);
            @:privateAccess out7.pos += 4;
        }
        var savedDepopCd2: Float = this.savedDepopCd;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), savedDepopCd2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, savedDepopCd2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("fxColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("replacedWeaponItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("weaponItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("petCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("savedDepopCd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.pet.FlyingSword.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.offsetX = 72.0;
        this.offsetY = -24.0;
        this.savedDepopCd = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fxColor = var14;
        this.replacedWeaponItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.weaponItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var29: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var31: Int = input3.get(inPos3);
        if (var31 == 128) {
            var31 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.petCount = var31;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.savedDepopCd = float;
    }

    public static function __anon_30363(attack: __ClosureCtx_15583, newX: Float): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var19: String = "";
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if ((switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).target == null) {
            (switch (attack) { case __ClosureCtx_15583.Ctx(__param, _, _, _): __param; }).interrupt();
            return;
        }
        var var38: Float = ((switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).cx + (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).xr) * 24.0;
        var target3: Entity = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).target;
        var var43: Float = target3.cx + target3.xr;
        var dir2: Int = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).dir;
        if ((switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; })._baseInfCache == null) {
            var item3: tool.InventItem = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam153):
                        var19 = enumParam153;
                    case Active(enumParam154):
                        var19 = enumParam154;
                    case Talisman(enumParam155):
                        var19 = enumParam155;
                    case BagItem(enumParam156):
                        var19 = enumParam156;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam157):
                        var19 = enumParam157;
                    case PreciousLoot(enumParam158):
                        var19 = enumParam158;
                    case Meta(enumParam159):
                        var19 = enumParam159;
                    case Perk(enumParam160):
                        var19 = enumParam160;
                    case Skin(enumParam161):
                        var19 = enumParam161;
                    case Head(enumParam162):
                        var19 = enumParam162;
                    case Aspect(enumParam163):
                        var19 = enumParam163;
                    case BossRushStatueUnlock(enumParam164):
                        var19 = enumParam164;
                }
                item3._itemData = dataItem.byId.get(var19);
            }
            var var64: en.pet.FlyingSword = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; });
            var21 = item3._itemData;
            var64._baseInfCache = var21;
        } else {
            var21 = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; })._baseInfCache;
        }
        var var22: Array<Float> = (switch (attack) { case __ClosureCtx_15583.Ctx(_, __param, _, _): __param; });
        var22[0] = var38 + (var43 * 24.0 + dir2 * cast(var21.props.offsetX, Float) * 24.0 - var38) * newX;
        var var82: Float = ((switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).cy + (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).yr) * 24.0;
        var target2: Entity = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).target;
        var var93: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
        var dir3: Int = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).dir;
        if ((switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; })._baseInfCache == null) {
            var item4: tool.InventItem = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam165):
                        var19 = enumParam165;
                    case Active(enumParam166):
                        var19 = enumParam166;
                    case Talisman(enumParam167):
                        var19 = enumParam167;
                    case BagItem(enumParam168):
                        var19 = enumParam168;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam169):
                        var19 = enumParam169;
                    case PreciousLoot(enumParam170):
                        var19 = enumParam170;
                    case Meta(enumParam171):
                        var19 = enumParam171;
                    case Perk(enumParam172):
                        var19 = enumParam172;
                    case Skin(enumParam173):
                        var19 = enumParam173;
                    case Head(enumParam174):
                        var19 = enumParam174;
                    case Aspect(enumParam175):
                        var19 = enumParam175;
                    case BossRushStatueUnlock(enumParam176):
                        var19 = enumParam176;
                }
                item4._itemData = dataItem2.byId.get(var19);
            }
            var var121: en.pet.FlyingSword = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; });
            var30 = item4._itemData;
            var121._baseInfCache = var30;
        } else {
            var30 = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; })._baseInfCache;
        }
        var var123: Array<Float> = (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, __param, _): __param; });
        var123[0] = var82 + (var93 + dir3 * cast(var30.props.offsetY, Float) * 24.0 - var82) * newX;
        (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, _, __param): __param; }).setPosPixel((switch (attack) { case __ClosureCtx_15583.Ctx(_, __param, _, _): __param; })[0], (switch (attack) { case __ClosureCtx_15583.Ctx(_, _, __param, _): __param; })[0]);
    }

    public static function __anon_30364(_arg: __ClosureCtx_15585, info: Float): Void {
        (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; }).hitCurrentTarget((switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, __param, _): __param; })[0], cast (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; }).compositeAreas[(switch (_arg) { case __ClosureCtx_15585.Ctx(_, __param, _, _, _): __param; })]);
        (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, __param, _, _): __param; }).playReleaseSfx(0.3, null, false, 0.0, null);
        (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; })._level.fx.playWeaponAnim((switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; }), (switch (_arg) { case __ClosureCtx_15585.Ctx(__param, _, _, _, _): __param; }), 1.0, null, null, null);
        (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; }).currentAttackId = (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; }).nextAttackId;
        (switch (_arg) { case __ClosureCtx_15585.Ctx(_, _, _, _, __param): __param; }).nextAttackId = -1;
    }
}
