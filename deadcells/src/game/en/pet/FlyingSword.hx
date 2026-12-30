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
    public var weaponInfos: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<{ var animId: String; @:optional var animSpd: Null<Float>; var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; var fxId: String; var fxProps: { @:optional var fxInnerColor: Null<Int>; var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; var power: Dynamic; var props: { var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; var hitFx: String; var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; var sfxCharge: String; var sfxHit: String; var sfxProps: { var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; var sfxRelease: String; }>; };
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
        var var16: String;
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        this.savedDepopCd = 0.0;
        this.offsetY = -24.0;
        this.offsetX = 72.0;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
            var19 = (cast item3._itemData);
            this._baseInfCache = var19;
        } else {
            var19 = this._baseInfCache;
        }
        var propsFrict: Null<Float> = var19.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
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
                var31 = (cast item4._itemData);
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
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var99: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var147: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var41: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> this.target == null);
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
            var34 = (cast item3._itemData);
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
            var36 = (cast item4._itemData);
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
                var39 = (cast item5._itemData);
                this._baseInfCache = var39;
            } else {
                var39 = this._baseInfCache;
            }
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = var39.commonProps;
            var item6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ((cast commonProps2 : Data.Item_commonProps).item));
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
                    var147 = (cast item7._itemData);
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
                    var41 = (cast item8._itemData);
                    this._baseInfCache = var41;
                } else {
                    var41 = this._baseInfCache;
                }
                commonProps3 = var41.commonProps;
                item9 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword8.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        var var9: String;
        var cd2: tool.Cooldown;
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
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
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
                    cd2._setF(1319108608, 0.5 * this.cd.baseFps, false);
                }
                break;
            }
        }
        if (petKiller == false) {
            this.swordSay(this.appearDeck);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1321205760, 10.0 * this.cd.baseFps, false);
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
        attack.dynOnCharging = function(__lam0: Float): Void {
            var var19: String;
            var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.target == null) {
                attack.interrupt();
                return;
            }
            var var38: Float = (this.cx + this.xr) * 24.0;
            var target3: Entity = this.target;
            var var43: Float = target3.cx + target3.xr;
            var dir2: Int = this.dir;
            if (this._baseInfCache == null) {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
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
                var var64: en.pet.FlyingSword = this;
                var21 = (cast item3._itemData);
                var64._baseInfCache = var21;
            } else {
                var21 = this._baseInfCache;
            }
            var var22: Array<Float> = newX;
            var22[0] = var38 + (var43 * 24.0 + dir2 * cast(var21.props.offsetX, Float) * 24.0 - var38) * __lam0;
            var var82: Float = (this.cy + this.yr) * 24.0;
            var target2: Entity = this.target;
            var var93: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var dir3: Int = this.dir;
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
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
                var var121: en.pet.FlyingSword = this;
                var30 = (cast item4._itemData);
                var121._baseInfCache = var30;
            } else {
                var30 = this._baseInfCache;
            }
            var var123: Array<Float> = newY;
            var123[0] = var82 + (var93 + dir3 * cast(var30.props.offsetY, Float) * 24.0 - var82) * __lam0;
            this.setPosPixel(newX[0], newY[0]);
        };
        attack.dynOnExecute = function(__lam0: Float): Void {
            this.hitCurrentTarget(attackLengthS[0], (cast this.compositeAreas : Array<Array<tool.Area>>)[indexStrike]);
            attack.playReleaseSfx(0.3, null);
            this._level.fx.playWeaponAnim(this, info, 1.0, null, null, null);
            this.currentAttackId = this.nextAttackId;
            this.nextAttackId = -1;
        };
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
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var57: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var59: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var affectInfoToRemove: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
        var var65: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var942: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var66: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var13: String;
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
            var16 = (cast item3._itemData);
            this._baseInfCache = var16;
        } else {
            var16 = this._baseInfCache;
        }
        var propsDps: Dynamic = var16.props.dps;
        var trR0_var2: libs.Rand = null;
        var trR0_var3: Bool = false;
        var var21: Float;
        if (propsDps == null) {
            var21 = 0.0;
        } else {
            var trR0_typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (trR0_typeof2) {
                case TInt, TFloat:
                    var21 = cast(propsDps, Float);
                case TBool:
                    var21 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR0_var15: Array<Float> = propsDps;
                    if (trR0_var15.length == 1) {
                        if (trR0_var3 || Cdb.NO_RANDOM) {
                            var21 = trR0_var15[0];
                        } else {
                            var trR0_var41: Float = trR0_var15[0];
                            var trR0_var19: Float;
                            if (trR0_var2 == null) {
                                trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var51;
                                trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR0_var63: Float = trR0_var41 * trR0_var19;
                            var21 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                        }
                    } else {
                        if (trR0_var3) {
                            var21 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                        } else {
                            if (trR0_var2 == null) {
                                var trR0_var94: Float = trR0_var15[0];
                                var trR0_var100: Float = trR0_var15[1];
                                var21 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                            } else {
                                var trR0_var110: Float = trR0_var15[0];
                                var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var118;
                                var21 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                            }
                        }
                    }
                case TClass(String):
                    var21 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    var21 = 0.0;
            }
        }
        var damage: Float = var21 * chargeCD;
        var parent2: Entity = this.parent;
        var e: tool.Team.TeamIterator;
        if (parent2._team == null) {
            e = null;
        } else {
            var var209: tool.Team = parent2._team;
            e = var209.opponentsIterator.reset(var209);
        }
        while (e.hasNext()) {
            var e1 = e.next();
            var touched = false;
            for (area in areas) {
                if (!touched) {
                    if (e1.life <= 0 || e1.destroyed) {
                    touched = false;
                } else {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                var rpHit0Var17: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var17 = area.x;
                                } else {
                                    var rpHit0Relativeto2: Entity;
                                    rpHit0Relativeto2 = area.relativeTo;
                                    rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var22: Bool;
                                if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var64 = area.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity;
                                        rpHit0Relativeto3 = area.relativeTo;
                                        rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var22 = false;
                                }
                                var rpHit0Var26: Bool;
                                if (rpHit0Var22) {
                                    var rpHit0Var95: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var95 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto4: Entity;
                                            rpHit0Relativeto4 = area.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto5: Entity;
                                            rpHit0Relativeto5 = area.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var26 = false;
                                }
                                if (rpHit0Var26) {
                                    var rpHit0Var153: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var153 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto6: Entity;
                                            rpHit0Relativeto6 = area.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto7: Entity;
                                            rpHit0Relativeto7 = area.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area.y;
                                        }
                                    }
                                    touched = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    touched = false;
                                }
                            } else {
                                var rpHit0Var215: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var215 = area.x;
                                } else {
                                    var rpHit0Relativeto8: Entity;
                                    rpHit0Relativeto8 = area.relativeTo;
                                    rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var266: Bool;
                                if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var241 = area.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity;
                                        rpHit0Relativeto9 = area.relativeTo;
                                        rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx * 0.5;
                                } else {
                                    rpHit0Var266 = false;
                                }
                                var rpHit0Var321: Bool;
                                if (rpHit0Var266) {
                                    var rpHit0Var268: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var268 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto10: Entity;
                                            rpHit0Relativeto10 = area.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto11: Entity;
                                            rpHit0Relativeto11 = area.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.heiPx * 0.5;
                                } else {
                                    rpHit0Var321 = false;
                                }
                                if (rpHit0Var321) {
                                    var rpHit0Var323: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var323 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto12: Entity;
                                            rpHit0Relativeto12 = area.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto13: Entity;
                                            rpHit0Relativeto13 = area.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area.y;
                                        }
                                    }
                                    touched = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.heiPx * 0.5;
                                } else {
                                    touched = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                var rpHit0Var16: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var16 = area.x;
                                } else {
                                    var rpHit0Relativeto14: Entity;
                                    rpHit0Relativeto14 = area.relativeTo;
                                    rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var396: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var396 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto15: Entity;
                                        rpHit0Relativeto15 = area.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto16: Entity;
                                        rpHit0Relativeto16 = area.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area.y;
                                    }
                                }
                                var rpHit0Var438: Float;
                                rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                                var rpHit0Var448: Float;
                                rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                touched = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var rpHit0Var476: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var476 = area.x;
                                } else {
                                    var rpHit0Relativeto17: Entity;
                                    rpHit0Relativeto17 = area.relativeTo;
                                    rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var534: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - e1.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var506 = area.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity;
                                        rpHit0Relativeto18 = area.relativeTo;
                                        rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    rpHit0Var534 = false;
                                }
                                var rpHit0Var592: Bool;
                                if (rpHit0Var534) {
                                    var rpHit0Var537: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var537 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto19: Entity;
                                            rpHit0Relativeto19 = area.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto20: Entity;
                                            rpHit0Relativeto20 = area.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    rpHit0Var592 = false;
                                }
                                if (rpHit0Var592) {
                                    var rpHit0Var595: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var595 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto21: Entity;
                                            rpHit0Relativeto21 = area.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto22: Entity;
                                            rpHit0Relativeto22 = area.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area.y;
                                        }
                                    }
                                    touched = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    touched = false;
                                }
                            }
                        }
                    }
                } else {
                    touched = true;
                }
            }
            if (!touched) {
                continue;
            }
            var atk = tool.atk.AttackUtils.createFromHeroItem(this, this.item, damage);
            atk.setTag(2, e1.affects[127].length > 0);
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item4.kind;
                    var var13: String;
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
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                    item4._itemData = byId2.get(var13);
                }
                var57 = (cast item4._itemData);
                this._baseInfCache = var57;
            } else {
                var57 = this._baseInfCache;
            }
            atk.critMul = cast(var57.props.bonus, Float);
            tool.atk.AttackUtils.hit(atk, e1);
            if (atk.isSuccess()) {
                if (this._baseInfCache == null) {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
                        var var13: String;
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
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item5._itemData = byId3.get(var13);
                    }
                    var59 = (cast item5._itemData);
                    this._baseInfCache = var59;
                } else {
                    var59 = this._baseInfCache;
                }
                e1.bump(cast(var59.props.bump, Float) * this.dir, 0.0, null);
                var var63: pr.Level = this._level;
                var63.fx.bloodHit(atk, e1);
                var hasTag2: Bool = atk.hasTag(2);
                if (hasTag2) {
                    affectInfoToRemove = e1.getShortestAffect(127, null);
                    if (affectInfoToRemove != null) {
                        e1.removeAffects(affectInfoToRemove);
                    }
                    if (!this.item.hasAffix("DurabilityUp")) {
                        if (this._baseInfCache == null) {
                            var item7: tool.InventItem = this.item;
                            if (item7._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = item7.kind;
                                var var13: String;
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
                                var byId4: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                item7._itemData = byId4.get(var13);
                            }
                            var65 = (cast item7._itemData);
                            this._baseInfCache = var65;
                        } else {
                            var65 = this._baseInfCache;
                        }
                        props4 = var65.props;
                        this.setDepopTimer(cast(props4.duration2, Float));
                    }
                }
                var countAffect2: Int = e1.countAffect(126);
                if (this._baseInfCache == null) {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind6: tool.InventItemKind = item8.kind;
                        var var13: String;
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
                        var byId5: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                        item8._itemData = byId5.get(var13);
                    }
                    var942 = (cast item8._itemData);
                    this._baseInfCache = var942;
                } else {
                    var942 = this._baseInfCache;
                }
                if (countAffect2 < cast(var942.props.maxNumberOfMarks, Int)) {
                    if (this._baseInfCache == null) {
                        var item9: tool.InventItem = this.item;
                        if (item9._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind7: tool.InventItemKind = item9.kind;
                            var var13: String;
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
                            var byId6: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                            item9._itemData = byId6.get(var13);
                        }
                        var66 = (cast item9._itemData);
                        this._baseInfCache = var66;
                    } else {
                        var66 = this._baseInfCache;
                    }
                    e1.setAffectS(126, cast(var66.props.duration, Float), 0.0, null);
                }
                var cd2 = this.cd;
            var rpCD = this.cd;
                cd2._setF(1317011456, (1.0 + Math.random()) * rpCD.baseFps, false);
            }
        }
        var var1010: Bool;
        if (this._level != null) {
            var rpGen:Null<Int> = null;
            var rpLoot:Null<Int> = null;
            var var74: Null<Int> = 5;
            var rpMeta:Null<Int> = null;
            var rpVis:Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (rpGen != null) {
                var1010 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
            } else {
                if (rpLoot != null) {
                    var1010 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                } else {
                    if (var74 != null) {
                        var1010 = infosFlagsProps.gameplayFlags & 1 << cast(var74, Int) != 0;
                    } else {
                        if (rpMeta != null) {
                            var1010 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                        } else {
                            if (rpVis != null) {
                                var1010 = infosFlagsProps.visualFlags & 1 << cast(rpVis, Int) != 0;
                            } else {
                                var1010 = true;
                            }
                        }
                    }
                }
            }
        } else {
            var1010 = false;
        }
        if (var1010) {
            for (entity in this._level.listCurrentQuadElements) {
                var e1: Entity = entity;
                var touched = false;
                for (area in areas) {
                    var var1050: Bool;
                    if (e1.life <= 0 || e1.destroyed) {
                    var1050 = false;
                } else {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                var rpHit1Var17: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var17 = area.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = area.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var64 = area.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = area.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var95 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = area.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = area.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var153 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = area.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = area.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + area.y;
                                        }
                                    }
                                    var1050 = rpHit1Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1050 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var215 = area.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = area.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var241 = area.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = area.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var268 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = area.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = area.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var323 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = area.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = area.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + area.y;
                                        }
                                    }
                                    var1050 = rpHit1Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.heiPx * 0.5;
                                } else {
                                    var1050 = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                var rpHit1Var16: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var16 = area.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = area.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var396 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = area.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = area.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + area.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (e1.cx + e1.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var1050 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var476 = area.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = area.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= rpHit1Var476 - area.widPx * 0.5 - e1.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var506 = area.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = area.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (e1.cx + e1.xr) * 24.0 < rpHit1Var506 + area.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var537 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = area.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = area.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit1Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit1Var537 - area.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var595 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = area.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = area.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + area.y;
                                        }
                                    }
                                    var1050 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit1Var595 + area.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var1050 = false;
                                }
                            }
                        }
                    }
                    if (var1050) {
                        touched = true;
                        break;
                    }
                }
                if (!touched) { continue; }
                if (touched) {
                var atk = tool.atk.AttackUtils.createFromHeroItem(this, this.item, damage);
                tool.atk.AttackUtils.hit(atk, entity);
                }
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
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            this.move.gotoPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
        } else {
            if (this.isImpatient()) {
                var parent4: Entity;
                parent4 = this.parent;
                var newY: Float;
                newY = (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY;
                newY += 12.0 * (this.backOrForth ? 1 : -1);
                this.move.speed = 0.3;
                var parent5: Entity;
                parent5 = this.parent;
                this.move.gotoPixel((parent5.cx + parent5.xr) * 24.0 - this.parent.dir * this.offsetX, newY);
                var backOrForth2: Bool;
                backOrForth2 = this.backOrForth;
                this.backOrForth = !backOrForth2;
            } else {
                var parent6: Entity;
                parent6 = this.parent;
                var newX: Float;
                newX = (parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX + 12.0 * (this.backOrForth ? 1 : -1);
                this.move.speed = 0.65;
                var parent7: Entity;
                parent7 = this.parent;
                this.move.gotoPixel(newX, (parent7.cy + parent7.yr) * 24.0 - parent7.hei * 0.5 + this.offsetY * (0.75 + Math.random() * 0.5));
                var backOrForth3: Bool;
                backOrForth3 = this.backOrForth;
                this.backOrForth = !backOrForth3;
            }
        }
    }

    public function unsetDepopTimer(): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1268776960);
        }
    }

    public function setDepopTimer(time: Float): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(time * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1268776960);
            if (get2 == null || !(var19 < get2.frames)) {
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
                        var cdInst: tool.Cooldown.CdInst;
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
        var var9: String;
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var13: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var60: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var15: Bool;
        var remainingTime: Float;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var84: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                var12 = (cast item3._itemData);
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
                var60 = (cast item4._itemData);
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
                var84 = (cast item5._itemData);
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
        var var11: String;
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var15: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var59: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var17: Bool;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var83: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                var14 = (cast item3._itemData);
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
                var59 = (cast item4._itemData);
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
                var83 = (cast item5._itemData);
                this._baseInfCache = var83;
            } else {
                var83 = this._baseInfCache;
            }
            this.savedDepopCd = cast(var83.props.duration2, Float);
        }
    }

    public function swordSay(textDeck: Array<String>, textColor: Int = 16723744, bgColor: Int = 1118481, forced: Bool = false): Void {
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
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var27: Float = (get2 == null ? 0.0 : get2.frames);
                cd3._setF(226492416, var27 / this.cd.baseFps * 0.7 * cd2.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(cast(var19, Int));
            }
        }
        this.lastSay.forceSfxPlay = true;
        this.lastSay.speechVolume = 0.5;
        this.cd._setS(1317011456, (5.0 + Math.random() * 5.0), false);
    }

    public override function onTargetLost(): Void {
        this.resetAttackQueue();
    }

    public function resetAttackQueue(): Void {
        this.currentAttackId = -1;
        this.nextAttackId = -1;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "aiLocked":
                this.spr.get_anim().stopWithStateAnims();
            case "despawnCD":
                this.depop();
            case "noCombatCD":
                if (this.cd == null || !this.cd.fastCheck.exists(230686720)) {
                    this.swordSay(this.disappearDeck);
                    var parent2: en.Hero;
                    parent2 = (cast this.parent : en.Hero);
                    var var80: Int = (parent2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent2.cx + parent2.xr) * 24.0 ? -1 : 1));
                    var var91: Int;
                    var91 = (var80 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var91) {
                        this.onDirChange(var91);
                    }
                    this.dir = var91;
                    this.move.stop();
                    this.cd._setF(1549795328, 1.5 * this.cd.baseFps, false);
                    this.cd._setF(486539264, 1.5 * this.cd.baseFps, false);
                }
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
                            var lAudio2: LevelAudio;
                            lAudio2 = this._level.lAudio;
                            var loadCache2: hxd.res.Sound;
                            loadCache2 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_zmb_die.wav", hxd.res.Sound); }) : hxd.res.Sound);
                            var currentPetToKill3: Entity;
                            currentPetToKill3 = this.currentPetToKill;
                            var currentPetToKill2: Entity;
                            currentPetToKill2 = this.currentPetToKill;
                            lAudio2.playEventAt(loadCache2, (currentPetToKill3.cx + currentPetToKill3.xr) * 24.0, (currentPetToKill2.cy + currentPetToKill2.yr) * 24.0 - currentPetToKill2.hei * 0.5, null, null, null);
                        } else {
                            if (Std.is(this.currentPetToKill, en.mob.S_Cat)) {
                                var cat: en.mob.S_Cat;
                                cat = (cast this.currentPetToKill : en.mob.S_Cat);
                                if (cat.attached) {
                                    cat.detach();
                                } else {
                                    var var185: Float;
                                    var185 = 0.2 * this.dir;
                                    if (cat.life > 0 && !cat.destroyed) {
                                        var var190: Int;
                                        var190 = (var185 > 0.0 ? 1 : -1);
                                        var var199: Float;
                                        var199 = 0.5 + (cat.dx + cat.bdx + (var185 < 0.0 ? -var185 : var185)) * 5.0;
                                        var var201: Float;
                                        if (cat.get_pf() == null) {
                                            var201 = 0.0;
                                        } else {
                                            var var205: Float;
                                            var205 = cat.cx + cat.xr;
                                            var var207: Int;
                                            if (var190 == -1) {
                                                var207 = cat.get_pf().left;
                                            } else {
                                                var pf: Platform;
                                                pf = cat.get_pf();
                                                var207 = pf.left + pf.wid - 1 + 1;
                                            }
                                            var var214: Float;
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
            default:
                return;
        }
    }

    public override function initTarget(): Void {
        var var10: String;
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dhAll: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var105: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item5: Dynamic;
        var item4: en.Mob;
        var affects2: Array<Dynamic>;
        var affects3: Array<Dynamic>;
        var var127: Bool;
        var var128: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var146: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item6: Dynamic;
        var item7: en.Mob;
        var life2: Int;
        var var155: Bool;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var173: tool.DecisionHelper.DecisionElement<en.Mob>;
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
        var dhAll9: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll10: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll11: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var223: tool.DecisionHelper.DecisionElement<en.Mob>;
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
        var dhAll12: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll13: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll14: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var847: tool.DecisionHelper.DecisionElement<en.Mob>;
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
        var var84: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
        var dhAll15: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll16: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll17: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var934: tool.DecisionHelper.DecisionElement<en.Mob>;
        var score2: Float;
        var dhAll18: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var85: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item15: Dynamic;
        var item16: en.Mob;
        var affects4: Array<Dynamic>;
        var dhAll19: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll20: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var965: tool.DecisionHelper.DecisionElement<en.Mob>;
        var score3: Float;
        var dhAll21: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var971: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item17: Dynamic;
        var dhAll22: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll23: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var993: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item18: Dynamic;
        var dhAll24: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var var1000: tool.DecisionHelper.DecisionElement<en.Mob>;
        super.initTarget();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
            var13 = (cast item3._itemData);
            this._baseInfCache = var13;
        } else {
            var13 = this._baseInfCache;
        }
        var range: Null<Float> = var13.props.range;
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this._level.teamMob.asMobs : Array<en.Mob>));
        dh.remove(function(item4) {
            if (item4.life > 0 && !item4.destroyed && item4.canBeHitBy(this.parent)) {
                if (item4.affects[28].length <= 0) {
                    var127 = item4.affects[76].length <= 0;
                } else {
                    var127 = false;
                }
            } else {
                var127 = false;
            }
            return !var127;
        });
        dh.remove(function(item7) {
            life2 = item7.life;
            return !(item7.life > 0 && !item7.destroyed);
        });
        dh.remove(function(item9) {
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
            return var31 > cast(range, Float) * cast(range, Float);
        });
        dh.remove(function(item11) {
            parent3 = this.parent;
            var tr0_var9: level.LevelMap;
            var tr0_var129: level.LevelMap;
            var tr0_var16: level.LevelMap;
            var tr0_var215: level.LevelMap;
            var tr0_var41: level.LevelTypes.SpotFlags;
            var tr0_var231: level.LevelMap;
            var tr0_var35: level.LevelMap;
            var tr0_var322: level.LevelMap;
            var tr0_var332: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var tr0_var364: level.LevelMap;
            var tr0_var397: level.LevelMap;
            var tr0_var451: level.LevelMap;
            var tr0_var461: level.LevelTypes.SpotFlags;
            var tr0_var480: level.LevelMap;
            var tr0_var516: level.LevelMap;
            var tr0_var573: level.LevelMap;
            var tr0_var584: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;

            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = parent3;
            var tr0_var13: Bool;
            if (Std.is(item11, en.inter.Door) || Std.is(item11, en.active.EtheralDoorSocle)) {
                if (parent3._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = parent3._level.map;
                }
                var tr0_eCx: Int = item11.cx;
                var tr0_eCy: Int = item11.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var259 = parent3.sightCheckCase(item11.cx - 1, item11.cy, (null : Null<Int>)) || parent3.sightCheckCase(item11.cx + 1, item11.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((item11.cx + item11.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((item11.cy + item11.yr) * 24.0 - item11.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    if ((parent3 : Entity)._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = (parent3 : Entity)._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (true) {
                            if ((parent3 : Entity)._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = (parent3 : Entity)._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                    } else {
                                        tr0_var37 = true;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = false;
                        }
                    } else {
                        tr0_var37 = true;
                    }
                    var tr0_var40: Bool;
                    if (!tr0_var37) {
                        if ((parent3 : Entity)._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if ((parent3 : Entity)._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (true) {
                                if ((parent3 : Entity)._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = (parent3 : Entity)._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                        } else {
                                            tr0_var44 = true;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = false;
                            }
                        } else {
                            tr0_var44 = true;
                        }
                        var tr0_var45: Bool;
                        if (!tr0_var44) {
                            if ((parent3 : Entity)._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = (parent3 : Entity)._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        var259 = false;
                    } else {
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = false;
                                    }
                                } else {
                                    tr0_var58 = true;
                                }
                                var tr0_var60: Bool;
                                if (!tr0_var58) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = false;
                                    }
                                } else {
                                    tr0_var571 = true;
                                }
                                var tr0_var581: Bool;
                                if (!tr0_var571) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        var259 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (true ? parent3.isPositionEmptyWithoutOneWay : parent3.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var259 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        }
                        var259 = tr0_var626;
                    }
                }
            }
            return !var259;
        });
        dh.remove(function(item13) {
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
                var84 = (cast item14._itemData);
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
            return !var913;
        });
        dh.score(function(item16) return item16.affects[127].length > 0 ? 100.0 : 0.0);
        dh.score(function(item17) return item17.countAffect(126) * -10);
        dh.score(function(item18) return Math.random());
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

    public override function fixedUpdate(): Void { var var6: Array<String>; var item3: tool.InventItem; var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>; var kind2: tool.InventItemKind; var var25: String; var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }; var var28: Bool; var var94: Bool; var dist: Float; var var107: Float; var var115: Float; var var128: Float; var item4: tool.InventItem; var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>; var kind3: tool.InventItemKind; var var156: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }; var item5: tool.InventItem; var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>; var kind4: tool.InventItemKind; var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }; var item6: tool.InventItem; var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>; var kind5: tool.InventItemKind; var var40: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }; if ((this.cd == null || !this.cd.fastCheck.exists(230686720)) && !this.cd.fastCheck.exists(1317011456)) { if (this.isImpatient() && (this.cd == null || !this.cd.fastCheck.exists(230686720))) { var6 = cast this.impatientDeck; } else { var6 = cast this.smallTalkDeck; } this.swordSay(var6); } if (this.cd != null && this.cd.fastCheck.exists(230686720)) { var parent2: Entity = this.parent; var parent3: Entity = this.parent; super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5); } super.fixedUpdate(); if (this.aiLocked()) { return; } if (this.target != null) { var countAffect2: Int = this.target.countAffect(126); if (this._baseInfCache == null) { item3 = this.item; if (item3._itemData == null) { dataItem = Data.item; kind2 = item3.kind; switch (kind2) { case Weapon(enumParam257): var25 = enumParam257; case Active(enumParam258): var25 = enumParam258; case Talisman(enumParam259): var25 = enumParam259; case BagItem(enumParam260): var25 = enumParam260; case __D_Passive: var25 = null; case Consumable(enumParam261): var25 = enumParam261; case PreciousLoot(enumParam262): var25 = enumParam262; case Meta(enumParam263): var25 = enumParam263; case Perk(enumParam264): var25 = enumParam264; case Skin(enumParam265): var25 = enumParam265; case Head(enumParam266): var25 = enumParam266; case Aspect(enumParam267): var25 = enumParam267; case BossRushStatueUnlock(enumParam268): var25 = enumParam268; } item3._itemData = dataItem.byId.get(var25); } var27 = (cast item3._itemData); this._baseInfCache = var27; } else { var27 = this._baseInfCache; } var28 = countAffect2 >= cast(var27.props.maxNumberOfMarks, Int); } else { var28 = false; } if (var28) { this.initTarget(); } if (this.target != null) { var target2: Entity = this.target; var94 = target2.life > 0 && !target2.destroyed; } else { var94 = false; } if (var94) { this.updateAttack(); return; } if (this.target == null && (!this.move.hasTarget() || this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0))) { var parent5: Entity = this.parent; if (parent5 == null) { dist = 99999.0; } else { if (parent5 == null) { var107 = 99999.0; } else { var115 = this.cx + this.xr - (parent5.cx + parent5.xr); var128 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei); var107 = var115 * var115 + var128 * var128; } dist = Math.sqrt(var107); } if (this._baseInfCache == null) { item4 = this.item; if (item4._itemData == null) { dataItem2 = Data.item; kind3 = item4.kind; switch (kind3) { case Weapon(enumParam269): var25 = enumParam269; case Active(enumParam270): var25 = enumParam270; case Talisman(enumParam271): var25 = enumParam271; case BagItem(enumParam272): var25 = enumParam272; case __D_Passive: var25 = null; case Consumable(enumParam273): var25 = enumParam273; case PreciousLoot(enumParam274): var25 = enumParam274; case Meta(enumParam275): var25 = enumParam275; case Perk(enumParam276): var25 = enumParam276; case Skin(enumParam277): var25 = enumParam277; case Head(enumParam278): var25 = enumParam278; case Aspect(enumParam279): var25 = enumParam279; case BossRushStatueUnlock(enumParam280): var25 = enumParam280; } item4._itemData = dataItem2.byId.get(var25); } var156 = (cast item4._itemData); this._baseInfCache = var156; } else { var156 = this._baseInfCache; } var t: Float = dist / cast(var156.props.distance, Float); if (this._baseInfCache == null) { item5 = this.item; if (item5._itemData == null) { dataItem3 = Data.item; kind4 = item5.kind; switch (kind4) { case Weapon(enumParam281): var25 = enumParam281; case Active(enumParam282): var25 = enumParam282; case Talisman(enumParam283): var25 = enumParam283; case BagItem(enumParam284): var25 = enumParam284; case __D_Passive: var25 = null; case Consumable(enumParam285): var25 = enumParam285; case PreciousLoot(enumParam286): var25 = enumParam286; case Meta(enumParam287): var25 = enumParam287; case Perk(enumParam288): var25 = enumParam288; case Skin(enumParam289): var25 = enumParam289; case Head(enumParam290): var25 = enumParam290; case Aspect(enumParam291): var25 = enumParam291; case BossRushStatueUnlock(enumParam292): var25 = enumParam292; } item5._itemData = dataItem3.byId.get(var25); } var39 = (cast item5._itemData); this._baseInfCache = var39; } else { var39 = this._baseInfCache; } var propsSpeed: Float = cast(var39.props.speed, Float); if (this._baseInfCache == null) { item6 = this.item; if (item6._itemData == null) { dataItem4 = Data.item; kind5 = item6.kind; switch (kind5) { case Weapon(enumParam293): var25 = enumParam293; case Active(enumParam294): var25 = enumParam294; case Talisman(enumParam295): var25 = enumParam295; case BagItem(enumParam296): var25 = enumParam296; case __D_Passive: var25 = null; case Consumable(enumParam297): var25 = enumParam297; case PreciousLoot(enumParam298): var25 = enumParam298; case Meta(enumParam299): var25 = enumParam299; case Perk(enumParam300): var25 = enumParam300; case Skin(enumParam301): var25 = enumParam301; case Head(enumParam302): var25 = enumParam302; case Aspect(enumParam303): var25 = enumParam303; case BossRushStatueUnlock(enumParam304): var25 = enumParam304; } item6._itemData = dataItem4.byId.get(var25); } var40 = (cast item6._itemData); this._baseInfCache = var40; } else { var40 = this._baseInfCache; } this.move.speed = propsSpeed + (cast(var40.props.speed2, Float) - propsSpeed) * t; var parent6: Entity = this.parent; var parent4: Entity = this.parent; this.move.gotoPixel((parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY); } this.move.update(); if (this.dx < 0.0) { var dir: Int = -1; if (this.onDirChange != null && this.dir != dir) { this.onDirChange(dir); } this.dir = dir; } else { if (this.dx > 0.0) { var dir: Int = 1; if (this.onDirChange != null && this.dir != dir) { this.onDirChange(dir); } this.dir = dir; } } }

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
        var var28: String;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var103: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var37: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        super.postUpdate();
        if (this.cd == null || !this.cd.fastCheck.exists(230686720)) {
            this._level.fx.tailLine(this, this.fxColor, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        }
        if (!this.item.hasAffix("DurabilityUp")) {
            var heroItem: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
            if (heroItem != null && heroItem.getCountdown() == null) {
                heroItem.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var var13: Int;
        var time: Float = (this.cd != null && this.cd.fastCheck.exists(230686720) ? this.savedDepopCd : this.getRemainingTime());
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
                var31 = (cast item3._itemData);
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
                var103 = (cast item4._itemData);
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
                var35 = (cast item5._itemData);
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
                var37 = (cast item6._itemData);
                this._baseInfCache = var37;
            } else {
                var37 = this._baseInfCache;
            }
            var var159: Float = remainingTime / cast(var37.props.lock, Float);
            var var165: Float = (((propsColor2 >>> 16) & 255 : UInt)) / (cast 255);
            var var172: Float = (((propsColor2 >>> 8 & 255 : UInt))) / (cast 255);
            var var177: Float = ((propsColor2 & 255 : UInt)) / (cast 255);
            var var184: Float = (((propsColor >>> 16) & 255 : UInt)) / (cast 255);
            var var191: Float = (((propsColor >>> 8 & 255 : UInt))) / (cast 255);
            var var196: Float = ((propsColor & 255 : UInt)) / (cast 255);
            var max2: Float = Math.max(0.0, var159);
            var min2: Float = Math.min(1.0, max2);
            super.setGlowColor(Std.int((var165 + (var184 - var165) * min2) * 255.0) << 16 | Std.int((var172 + (var191 - var172) * min2) * 255.0) << 8 | Std.int((var177 + (var196 - var177) * min2) * 255.0), null, null, null);
        }
    }

    public override function depop(): Void {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            super.debuff(null);
        }
        super.depop();
        var parent = this.parent;
        this._level.fx.frostExplosion(
            (this.cx + this.xr) * 24.0,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(parent == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent.cx + parent.xr) * 24.0 ? -1 : 1)),
            24.0, this.fxColor);
    }

    public override function buff(buffItem: tool.InventItem): Void {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(230686720);
            this.onDebuff(buffItem);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(230686720, 99999.0 * this.cd.baseFps, false);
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
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_sword_grab.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
            this._level.fx.shieldParryStart((cast this.parent : en.Hero), this.fxColor, -(parent3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent3.cx + parent3.xr) * 24.0 ? -1 : 1)));
            var parent5: en.Hero = (cast this.parent : en.Hero);
            var parent2: en.Hero = (cast this.parent : en.Hero);
            this._level.fx.tailLineFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (parent5.cx + parent5.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, this.fxColor, 0.5, 2.0, 1.0);
        }
    }

    public function initReplacedWeapon(): Void {
        var var17: String;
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
        var var19: Bool;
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
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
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
        for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
            if (weapon == null) {
                return null;
            }
        }
        var nbNotFlyingSwords: Int = 0;
        for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
            if (weapon.wInfos.item == "NotFlyingSword") {
                nbNotFlyingSwords++;
            }
        }
        if (nbNotFlyingSwords == (cast this.parent : en.Hero).weaponsManager.mainWeapons.length) {
            if (this.weaponItem == null) {
                return null;
            }
            for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
                if (weapon.item.permanentId == this.weaponItem.permanentId) {
                    return weapon;
                }
            }
            return null;
        }
        if (nbNotFlyingSwords > 0) {
            for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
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
        for (weapon in cast(this.parent, en.Hero).weaponsManager.mainWeapons) {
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
        var var25: String = GetText.inlineL113(Lang.t, "U30_SERENADE_NOPAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var25, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var18: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var18 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        this._level.fx.attackAnnounce(this);
        this.cd._setS(1321205760, 2.0, false);
        if (this.petCount == 0) {
            var var52: String = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_1", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var52, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var get5: tool.Cooldown.CdInst;
                    get5 = this.cd.fastCheck.get(226492416);
                    var var62: Float = (get5 == null ? 0.0 : get5.frames);
                    cd3._setF(226492416, var62 / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this.petCount == 1) {
                var var103: String;
                var103 = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var103, null, null, null);
                    if (this.lastSay != null) {
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var get7: tool.Cooldown.CdInst;
                        get7 = this.cd.fastCheck.get(226492416);
                        var var118: Float = (get7 == null ? 0.0 : get7.frames);
                        cd5._setF(226492416, var118 / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var var159: String;
                var159 = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var159, null, null, null);
                    if (this.lastSay != null) {
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var get9: tool.Cooldown.CdInst;
                        get9 = this.cd.fastCheck.get(226492416);
                        var var174: Float = (get9 == null ? 0.0 : get9.frames);
                        cd7._setF(226492416, var174 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                var parent2: Entity;
                parent2 = this.parent;
                var var211: Int = (parent2 == null ? this.dir : ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var var225: Int;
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
                arg0Cd._setF(226492416, var24 / this.cd.baseFps * 0.7 * arg0Cd2.baseFps, false);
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
        var var14: Int = __ctx.input.get(__ctx.inPos++);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fxColor = var14;
        this.replacedWeaponItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.weaponItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var var31: Int = __ctx.input.get(__ctx.inPos++);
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
        var var19: String;
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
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
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
            var21 = (cast item3._itemData);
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
            var30 = (cast item4._itemData);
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
