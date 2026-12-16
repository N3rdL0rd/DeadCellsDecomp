// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;
class Owl extends en.Pet {
    public static var __eclids: Array<Int> = [43822, 48197, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.pet.Owl);

    public var color: Int;
    public var tx: Float;
    public var ty: Float;
    public var shoot: OldSkill;
    public var onFront: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var17: String = "";
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var cdInst: tool.Cooldown.CdInst;
        this.color = 2415519;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam79):
                        var17 = enumParam79;
                    case Active(enumParam80):
                        var17 = enumParam80;
                    case Talisman(enumParam81):
                        var17 = enumParam81;
                    case BagItem(enumParam82):
                        var17 = enumParam82;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam83):
                        var17 = enumParam83;
                    case PreciousLoot(enumParam84):
                        var17 = enumParam84;
                    case Meta(enumParam85):
                        var17 = enumParam85;
                    case Perk(enumParam86):
                        var17 = enumParam86;
                    case Skin(enumParam87):
                        var17 = enumParam87;
                    case Head(enumParam88):
                        var17 = enumParam88;
                    case Aspect(enumParam89):
                        var17 = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        var17 = enumParam90;
                }
                item3._itemData = dataItem.byId.get(var17);
            }
            var20 = item3._itemData;
            this._baseInfCache = var20;
        } else {
            var20 = this._baseInfCache;
        }
        var propsFrict: Null<Float> = var20.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        var var63: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(689963008);
        if (get2 == null || !(var63 < get2.frames) || !false) {
            if (var63 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var63;
                } else {
                    cdInst = new tool.Cooldown.CdInst(689963008, var63);
                    cd2.fastCheck.set(689963008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "owl", 0.5, 0.5, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.onFront = false;
        super.set_easeSpritePos(true);
        this.spr.get_anim().registerStateAnim("owl", 0, null, null);
    }

    public override function playIdleAnim(): Void {
        this.spr.get_anim().play("owl", null, null).setPlayRatio(0.0);
    }

    public override function interruptSkills(): Void {
        if (this.shoot.chargeF > 0.0) {
            this.shoot.interrupt();
        }
    }

    public override function init(): Void {
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var11: String = "";
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        var shoot2: OldSkill = this.shoot;
        if (this._baseInfCache == null) {
            var item21: tool.InventItem = this.item;
            if (item21._itemData == null) {
                dataItem12 = Data.item;
                kind13 = item21.kind;
                switch (kind13) {
                    case Weapon(enumParam107):
                        var11 = enumParam107;
                    case Active(enumParam108):
                        var11 = enumParam108;
                    case Talisman(enumParam109):
                        var11 = enumParam109;
                    case BagItem(enumParam110):
                        var11 = enumParam110;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam111):
                        var11 = enumParam111;
                    case PreciousLoot(enumParam112):
                        var11 = enumParam112;
                    case Meta(enumParam113):
                        var11 = enumParam113;
                    case Perk(enumParam114):
                        var11 = enumParam114;
                    case Skin(enumParam115):
                        var11 = enumParam115;
                    case Head(enumParam116):
                        var11 = enumParam116;
                    case Aspect(enumParam117):
                        var11 = enumParam117;
                    case BossRushStatueUnlock(enumParam118):
                        var11 = enumParam118;
                }
                item21._itemData = dataItem12.byId.get(var11);
            }
            var14 = item21._itemData;
            this._baseInfCache = var14;
        } else {
            var14 = this._baseInfCache;
        }
        var propsEffectCharge2: Null<Float> = var14.props.effectCharge;
        if (this._baseInfCache == null) {
            var item22: tool.InventItem = this.item;
            if (item22._itemData == null) {
                dataItem13 = Data.item;
                kind14 = item22.kind;
                switch (kind14) {
                    case Weapon(enumParam119):
                        var11 = enumParam119;
                    case Active(enumParam120):
                        var11 = enumParam120;
                    case Talisman(enumParam121):
                        var11 = enumParam121;
                    case BagItem(enumParam122):
                        var11 = enumParam122;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam123):
                        var11 = enumParam123;
                    case PreciousLoot(enumParam124):
                        var11 = enumParam124;
                    case Meta(enumParam125):
                        var11 = enumParam125;
                    case Perk(enumParam126):
                        var11 = enumParam126;
                    case Skin(enumParam127):
                        var11 = enumParam127;
                    case Head(enumParam128):
                        var11 = enumParam128;
                    case Aspect(enumParam129):
                        var11 = enumParam129;
                    case BossRushStatueUnlock(enumParam130):
                        var11 = enumParam130;
                }
                item22._itemData = dataItem13.byId.get(var11);
            }
            var17 = item22._itemData;
            this._baseInfCache = var17;
        } else {
            var17 = this._baseInfCache;
        }
        shoot2.setTimers(cast(propsEffectCharge2, Float), cast(var17.props.effectCD, Float), null);
        var shootAng: Array<Float> = [0.0];
        this.shoot.dynOnChargeStart = () -> {
        var var4: Float;
        var target2: Entity = this.target;
        if (target2 == null) {
            var4 = 0.0;
        } else {
            var4 = Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - this.get_shootY(), (target2.cx + target2.xr) * 24.0 - this.get_shootX());
        }
        var var8: Array<Float> = shootAng;
        var8[0] = var4;
        return;
    };
        this.shoot.dynOnExecute = (this_) -> {
        var var77: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var17: String = "";
        var var96: en.pet.Owl;
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var124: en.pet.Owl;
        var var125: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var153: en.pet.Owl;
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var155: en.pet.Owl;
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var161: tool.InventItem;
        var var164: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var165: tool.InventItemKind;
        var var183: en.pet.Owl;
        var var184: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var198: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var224: en.pet.Owl;
        var var225: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps4: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var254: en.pet.Owl;
        var var255: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var283: en.pet.Owl;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var285: en.pet.Owl;
        var commonProps5: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var291: tool.InventItem;
        var var294: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var295: tool.InventItemKind;
        var var313: en.pet.Owl;
        var var314: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var335: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item13: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var361: en.pet.Owl;
        var var362: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps6: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item15: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var391: en.pet.Owl;
        var var392: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item16: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var420: en.pet.Owl;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var422: en.pet.Owl;
        var commonProps7: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var31: Dynamic;
        var var429: tool.InventItem;
        var var432: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var433: tool.InventItemKind;
        var var451: en.pet.Owl;
        var var452: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var456: Float;
        var var568: String;
        var var41: Array<Float>;
        var var471: Float;
        var var45: Float;
        var var481: Float;
        var var493: Float;
        var var507: Float;
        var var525: Float;
        var var541: Float;
        var var549: Float;
        var var578: en.pet.Owl;
        var var55: en.pet.Owl;
        var item18: tool.InventItem;
        var atk: tool.atk.AttackData;
        var var583: Null<Float>;
        var b: en.Bullet;
        var shootX: Float;
        var shootY: Float;
        var var607: Float;
        var shootY2: Float;
        var var624: Float;
        var item19: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var653: en.pet.Owl;
        var var654: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var705: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var cdInst: tool.Cooldown.CdInst;
        this.cancelVelocities();
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var77 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam765):
                                    var17 = enumParam765;
                                case Active(enumParam766):
                                    var17 = enumParam766;
                                case Talisman(enumParam767):
                                    var17 = enumParam767;
                                case BagItem(enumParam768):
                                    var17 = enumParam768;
                                case __D_Passive:
                                    var17 = null;
                                case Consumable(enumParam769):
                                    var17 = enumParam769;
                                case PreciousLoot(enumParam770):
                                    var17 = enumParam770;
                                case Meta(enumParam771):
                                    var17 = enumParam771;
                                case Perk(enumParam772):
                                    var17 = enumParam772;
                                case Skin(enumParam773):
                                    var17 = enumParam773;
                                case Head(enumParam774):
                                    var17 = enumParam774;
                                case Aspect(enumParam775):
                                    var17 = enumParam775;
                                case BossRushStatueUnlock(enumParam776):
                                    var17 = enumParam776;
                            }
                            item3._itemData = dataItem.byId.get(var17);
                        }
                        var96 = this;
                        var20 = item3._itemData;
                        var96._baseInfCache = var20;
                    } else {
                        var20 = this._baseInfCache;
                    }
                    commonProps2 = var20.commonProps;
                    item4 = (commonProps2 : Data.Item_commonProps).item;
                    if (item4 == null) {
                        if (this._baseInfCache == null) {
                            item5 = this.item;
                            if (item5._itemData == null) {
                                dataItem2 = Data.item;
                                kind3 = item5.kind;
                                switch (kind3) {
                                    case Weapon(enumParam777):
                                        var17 = enumParam777;
                                    case Active(enumParam778):
                                        var17 = enumParam778;
                                    case Talisman(enumParam779):
                                        var17 = enumParam779;
                                    case BagItem(enumParam780):
                                        var17 = enumParam780;
                                    case __D_Passive:
                                        var17 = null;
                                    case Consumable(enumParam781):
                                        var17 = enumParam781;
                                    case PreciousLoot(enumParam782):
                                        var17 = enumParam782;
                                    case Meta(enumParam783):
                                        var17 = enumParam783;
                                    case Perk(enumParam784):
                                        var17 = enumParam784;
                                    case Skin(enumParam785):
                                        var17 = enumParam785;
                                    case Head(enumParam786):
                                        var17 = enumParam786;
                                    case Aspect(enumParam787):
                                        var17 = enumParam787;
                                    case BossRushStatueUnlock(enumParam788):
                                        var17 = enumParam788;
                                }
                                item5._itemData = dataItem2.byId.get(var17);
                            }
                            var124 = this;
                            var125 = item5._itemData;
                            var124._baseInfCache = var125;
                            var77 = var125;
                        } else {
                            var77 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item6 = this.item;
                            if (item6._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = item6.kind;
                                switch (kind4) {
                                    case Weapon(enumParam789):
                                        var17 = enumParam789;
                                    case Active(enumParam790):
                                        var17 = enumParam790;
                                    case Talisman(enumParam791):
                                        var17 = enumParam791;
                                    case BagItem(enumParam792):
                                        var17 = enumParam792;
                                    case __D_Passive:
                                        var17 = null;
                                    case Consumable(enumParam793):
                                        var17 = enumParam793;
                                    case PreciousLoot(enumParam794):
                                        var17 = enumParam794;
                                    case Meta(enumParam795):
                                        var17 = enumParam795;
                                    case Perk(enumParam796):
                                        var17 = enumParam796;
                                    case Skin(enumParam797):
                                        var17 = enumParam797;
                                    case Head(enumParam798):
                                        var17 = enumParam798;
                                    case Aspect(enumParam799):
                                        var17 = enumParam799;
                                    case BossRushStatueUnlock(enumParam800):
                                        var17 = enumParam800;
                                }
                                item6._itemData = dataItem3.byId.get(var17);
                            }
                            var153 = this;
                            var22 = item6._itemData;
                            var153._baseInfCache = var22;
                        } else {
                            var22 = this._baseInfCache;
                        }
                        var155 = this;
                        commonProps3 = var22.commonProps;
                        item7 = (commonProps3 : Data.Item_commonProps).item;
                        var155._buffedInfCache = item7;
                        var77 = item7;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    var161 = this.item;
                    if (var161._itemData == null) {
                        var164 = Data.item;
                        var165 = var161.kind;
                        switch (var165) {
                            case Weapon(enumParam801):
                                var17 = enumParam801;
                            case Active(enumParam802):
                                var17 = enumParam802;
                            case Talisman(enumParam803):
                                var17 = enumParam803;
                            case BagItem(enumParam804):
                                var17 = enumParam804;
                            case __D_Passive:
                                var17 = null;
                            case Consumable(enumParam805):
                                var17 = enumParam805;
                            case PreciousLoot(enumParam806):
                                var17 = enumParam806;
                            case Meta(enumParam807):
                                var17 = enumParam807;
                            case Perk(enumParam808):
                                var17 = enumParam808;
                            case Skin(enumParam809):
                                var17 = enumParam809;
                            case Head(enumParam810):
                                var17 = enumParam810;
                            case Aspect(enumParam811):
                                var17 = enumParam811;
                            case BossRushStatueUnlock(enumParam812):
                                var17 = enumParam812;
                        }
                        var161._itemData = var164.byId.get(var17);
                    }
                    var183 = this;
                    var184 = var161._itemData;
                    var183._baseInfCache = var184;
                    var77 = var184;
                } else {
                    var77 = this._baseInfCache;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                var161 = this.item;
                if (var161._itemData == null) {
                    var164 = Data.item;
                    var165 = var161.kind;
                    switch (var165) {
                        case Weapon(enumParam813):
                            var17 = enumParam813;
                        case Active(enumParam814):
                            var17 = enumParam814;
                        case Talisman(enumParam815):
                            var17 = enumParam815;
                        case BagItem(enumParam816):
                            var17 = enumParam816;
                        case __D_Passive:
                            var17 = null;
                        case Consumable(enumParam817):
                            var17 = enumParam817;
                        case PreciousLoot(enumParam818):
                            var17 = enumParam818;
                        case Meta(enumParam819):
                            var17 = enumParam819;
                        case Perk(enumParam820):
                            var17 = enumParam820;
                        case Skin(enumParam821):
                            var17 = enumParam821;
                        case Head(enumParam822):
                            var17 = enumParam822;
                        case Aspect(enumParam823):
                            var17 = enumParam823;
                        case BossRushStatueUnlock(enumParam824):
                            var17 = enumParam824;
                    }
                    var161._itemData = var164.byId.get(var17);
                }
                var183 = this;
                var184 = var161._itemData;
                var183._baseInfCache = var184;
                var77 = var184;
            } else {
                var77 = this._baseInfCache;
            }
        }
        var propsEffectCharge: Null<Float> = var77.props.effectCharge;
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var198 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item8.kind;
                            switch (kind5) {
                                case Weapon(enumParam825):
                                    var17 = enumParam825;
                                case Active(enumParam826):
                                    var17 = enumParam826;
                                case Talisman(enumParam827):
                                    var17 = enumParam827;
                                case BagItem(enumParam828):
                                    var17 = enumParam828;
                                case __D_Passive:
                                    var17 = null;
                                case Consumable(enumParam829):
                                    var17 = enumParam829;
                                case PreciousLoot(enumParam830):
                                    var17 = enumParam830;
                                case Meta(enumParam831):
                                    var17 = enumParam831;
                                case Perk(enumParam832):
                                    var17 = enumParam832;
                                case Skin(enumParam833):
                                    var17 = enumParam833;
                                case Head(enumParam834):
                                    var17 = enumParam834;
                                case Aspect(enumParam835):
                                    var17 = enumParam835;
                                case BossRushStatueUnlock(enumParam836):
                                    var17 = enumParam836;
                            }
                            item8._itemData = dataItem4.byId.get(var17);
                        }
                        var224 = this;
                        var225 = item8._itemData;
                        var224._baseInfCache = var225;
                    } else {
                        var225 = this._baseInfCache;
                    }
                    commonProps4 = var225.commonProps;
                    item9 = (commonProps4 : Data.Item_commonProps).item;
                    if (item9 == null) {
                        if (this._baseInfCache == null) {
                            item10 = this.item;
                            if (item10._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item10.kind;
                                switch (kind6) {
                                    case Weapon(enumParam837):
                                        var17 = enumParam837;
                                    case Active(enumParam838):
                                        var17 = enumParam838;
                                    case Talisman(enumParam839):
                                        var17 = enumParam839;
                                    case BagItem(enumParam840):
                                        var17 = enumParam840;
                                    case __D_Passive:
                                        var17 = null;
                                    case Consumable(enumParam841):
                                        var17 = enumParam841;
                                    case PreciousLoot(enumParam842):
                                        var17 = enumParam842;
                                    case Meta(enumParam843):
                                        var17 = enumParam843;
                                    case Perk(enumParam844):
                                        var17 = enumParam844;
                                    case Skin(enumParam845):
                                        var17 = enumParam845;
                                    case Head(enumParam846):
                                        var17 = enumParam846;
                                    case Aspect(enumParam847):
                                        var17 = enumParam847;
                                    case BossRushStatueUnlock(enumParam848):
                                        var17 = enumParam848;
                                }
                                item10._itemData = dataItem5.byId.get(var17);
                            }
                            var254 = this;
                            var255 = item10._itemData;
                            var254._baseInfCache = var255;
                            var198 = var255;
                        } else {
                            var198 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item11 = this.item;
                            if (item11._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item11.kind;
                                switch (kind7) {
                                    case Weapon(enumParam849):
                                        var17 = enumParam849;
                                    case Active(enumParam850):
                                        var17 = enumParam850;
                                    case Talisman(enumParam851):
                                        var17 = enumParam851;
                                    case BagItem(enumParam852):
                                        var17 = enumParam852;
                                    case __D_Passive:
                                        var17 = null;
                                    case Consumable(enumParam853):
                                        var17 = enumParam853;
                                    case PreciousLoot(enumParam854):
                                        var17 = enumParam854;
                                    case Meta(enumParam855):
                                        var17 = enumParam855;
                                    case Perk(enumParam856):
                                        var17 = enumParam856;
                                    case Skin(enumParam857):
                                        var17 = enumParam857;
                                    case Head(enumParam858):
                                        var17 = enumParam858;
                                    case Aspect(enumParam859):
                                        var17 = enumParam859;
                                    case BossRushStatueUnlock(enumParam860):
                                        var17 = enumParam860;
                                }
                                item11._itemData = dataItem6.byId.get(var17);
                            }
                            var283 = this;
                            var25 = item11._itemData;
                            var283._baseInfCache = var25;
                        } else {
                            var25 = this._baseInfCache;
                        }
                        var285 = this;
                        commonProps5 = var25.commonProps;
                        item12 = (commonProps5 : Data.Item_commonProps).item;
                        var285._buffedInfCache = item12;
                        var198 = item12;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    var291 = this.item;
                    if (var291._itemData == null) {
                        var294 = Data.item;
                        var295 = var291.kind;
                        switch (var295) {
                            case Weapon(enumParam861):
                                var17 = enumParam861;
                            case Active(enumParam862):
                                var17 = enumParam862;
                            case Talisman(enumParam863):
                                var17 = enumParam863;
                            case BagItem(enumParam864):
                                var17 = enumParam864;
                            case __D_Passive:
                                var17 = null;
                            case Consumable(enumParam865):
                                var17 = enumParam865;
                            case PreciousLoot(enumParam866):
                                var17 = enumParam866;
                            case Meta(enumParam867):
                                var17 = enumParam867;
                            case Perk(enumParam868):
                                var17 = enumParam868;
                            case Skin(enumParam869):
                                var17 = enumParam869;
                            case Head(enumParam870):
                                var17 = enumParam870;
                            case Aspect(enumParam871):
                                var17 = enumParam871;
                            case BossRushStatueUnlock(enumParam872):
                                var17 = enumParam872;
                        }
                        var291._itemData = var294.byId.get(var17);
                    }
                    var313 = this;
                    var314 = var291._itemData;
                    var313._baseInfCache = var314;
                    var198 = var314;
                } else {
                    var198 = this._baseInfCache;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                var291 = this.item;
                if (var291._itemData == null) {
                    var294 = Data.item;
                    var295 = var291.kind;
                    switch (var295) {
                        case Weapon(enumParam873):
                            var17 = enumParam873;
                        case Active(enumParam874):
                            var17 = enumParam874;
                        case Talisman(enumParam875):
                            var17 = enumParam875;
                        case BagItem(enumParam876):
                            var17 = enumParam876;
                        case __D_Passive:
                            var17 = null;
                        case Consumable(enumParam877):
                            var17 = enumParam877;
                        case PreciousLoot(enumParam878):
                            var17 = enumParam878;
                        case Meta(enumParam879):
                            var17 = enumParam879;
                        case Perk(enumParam880):
                            var17 = enumParam880;
                        case Skin(enumParam881):
                            var17 = enumParam881;
                        case Head(enumParam882):
                            var17 = enumParam882;
                        case Aspect(enumParam883):
                            var17 = enumParam883;
                        case BossRushStatueUnlock(enumParam884):
                            var17 = enumParam884;
                    }
                    var291._itemData = var294.byId.get(var17);
                }
                var313 = this;
                var314 = var291._itemData;
                var313._baseInfCache = var314;
                var198 = var314;
            } else {
                var198 = this._baseInfCache;
            }
        }
        var t: Float = cast(propsEffectCharge, Float) + cast(var198.props.effectCD, Float);
        var n: Int = (this.cd != null && this.cd.fastCheck.exists(230686720) ? 2 : 1);
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var335 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item13 = this.item;
                        if (item13._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = item13.kind;
                            switch (kind8) {
                                case Weapon(enumParam885):
                                    var17 = enumParam885;
                                case Active(enumParam886):
                                    var17 = enumParam886;
                                case Talisman(enumParam887):
                                    var17 = enumParam887;
                                case BagItem(enumParam888):
                                    var17 = enumParam888;
                                case __D_Passive:
                                    var17 = null;
                                case Consumable(enumParam889):
                                    var17 = enumParam889;
                                case PreciousLoot(enumParam890):
                                    var17 = enumParam890;
                                case Meta(enumParam891):
                                    var17 = enumParam891;
                                case Perk(enumParam892):
                                    var17 = enumParam892;
                                case Skin(enumParam893):
                                    var17 = enumParam893;
                                case Head(enumParam894):
                                    var17 = enumParam894;
                                case Aspect(enumParam895):
                                    var17 = enumParam895;
                                case BossRushStatueUnlock(enumParam896):
                                    var17 = enumParam896;
                            }
                            item13._itemData = dataItem7.byId.get(var17);
                        }
                        var361 = this;
                        var362 = item13._itemData;
                        var361._baseInfCache = var362;
                    } else {
                        var362 = this._baseInfCache;
                    }
                    commonProps6 = var362.commonProps;
                    item14 = (commonProps6 : Data.Item_commonProps).item;
                    if (item14 == null) {
                        if (this._baseInfCache == null) {
                            item15 = this.item;
                            if (item15._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = item15.kind;
                                switch (kind9) {
                                    case Weapon(enumParam897):
                                        var17 = enumParam897;
                                    case Active(enumParam898):
                                        var17 = enumParam898;
                                    case Talisman(enumParam899):
                                        var17 = enumParam899;
                                    case BagItem(enumParam900):
                                        var17 = enumParam900;
                                    case __D_Passive:
                                        var17 = null;
                                    case Consumable(enumParam901):
                                        var17 = enumParam901;
                                    case PreciousLoot(enumParam902):
                                        var17 = enumParam902;
                                    case Meta(enumParam903):
                                        var17 = enumParam903;
                                    case Perk(enumParam904):
                                        var17 = enumParam904;
                                    case Skin(enumParam905):
                                        var17 = enumParam905;
                                    case Head(enumParam906):
                                        var17 = enumParam906;
                                    case Aspect(enumParam907):
                                        var17 = enumParam907;
                                    case BossRushStatueUnlock(enumParam908):
                                        var17 = enumParam908;
                                }
                                item15._itemData = dataItem8.byId.get(var17);
                            }
                            var391 = this;
                            var392 = item15._itemData;
                            var391._baseInfCache = var392;
                            var335 = var392;
                        } else {
                            var335 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item16 = this.item;
                            if (item16._itemData == null) {
                                dataItem9 = Data.item;
                                kind10 = item16.kind;
                                switch (kind10) {
                                    case Weapon(enumParam909):
                                        var17 = enumParam909;
                                    case Active(enumParam910):
                                        var17 = enumParam910;
                                    case Talisman(enumParam911):
                                        var17 = enumParam911;
                                    case BagItem(enumParam912):
                                        var17 = enumParam912;
                                    case __D_Passive:
                                        var17 = null;
                                    case Consumable(enumParam913):
                                        var17 = enumParam913;
                                    case PreciousLoot(enumParam914):
                                        var17 = enumParam914;
                                    case Meta(enumParam915):
                                        var17 = enumParam915;
                                    case Perk(enumParam916):
                                        var17 = enumParam916;
                                    case Skin(enumParam917):
                                        var17 = enumParam917;
                                    case Head(enumParam918):
                                        var17 = enumParam918;
                                    case Aspect(enumParam919):
                                        var17 = enumParam919;
                                    case BossRushStatueUnlock(enumParam920):
                                        var17 = enumParam920;
                                }
                                item16._itemData = dataItem9.byId.get(var17);
                            }
                            var420 = this;
                            var30 = item16._itemData;
                            var420._baseInfCache = var30;
                        } else {
                            var30 = this._baseInfCache;
                        }
                        var422 = this;
                        commonProps7 = var30.commonProps;
                        item17 = (commonProps7 : Data.Item_commonProps).item;
                        var422._buffedInfCache = item17;
                        var335 = item17;
                    }
                }
                var31 = var335.props.dps2;
            } else {
                if (this._baseInfCache == null) {
                    var429 = this.item;
                    if (var429._itemData == null) {
                        var432 = Data.item;
                        var433 = var429.kind;
                        switch (var433) {
                            case Weapon(enumParam921):
                                var17 = enumParam921;
                            case Active(enumParam922):
                                var17 = enumParam922;
                            case Talisman(enumParam923):
                                var17 = enumParam923;
                            case BagItem(enumParam924):
                                var17 = enumParam924;
                            case __D_Passive:
                                var17 = null;
                            case Consumable(enumParam925):
                                var17 = enumParam925;
                            case PreciousLoot(enumParam926):
                                var17 = enumParam926;
                            case Meta(enumParam927):
                                var17 = enumParam927;
                            case Perk(enumParam928):
                                var17 = enumParam928;
                            case Skin(enumParam929):
                                var17 = enumParam929;
                            case Head(enumParam930):
                                var17 = enumParam930;
                            case Aspect(enumParam931):
                                var17 = enumParam931;
                            case BossRushStatueUnlock(enumParam932):
                                var17 = enumParam932;
                        }
                        var429._itemData = var432.byId.get(var17);
                    }
                    var451 = this;
                    var452 = var429._itemData;
                    var451._baseInfCache = var452;
                } else {
                    var452 = this._baseInfCache;
                }
                var31 = var452.props.dps;
            }
        } else {
            if (this._baseInfCache == null) {
                var429 = this.item;
                if (var429._itemData == null) {
                    var432 = Data.item;
                    var433 = var429.kind;
                    switch (var433) {
                        case Weapon(enumParam933):
                            var17 = enumParam933;
                        case Active(enumParam934):
                            var17 = enumParam934;
                        case Talisman(enumParam935):
                            var17 = enumParam935;
                        case BagItem(enumParam936):
                            var17 = enumParam936;
                        case __D_Passive:
                            var17 = null;
                        case Consumable(enumParam937):
                            var17 = enumParam937;
                        case PreciousLoot(enumParam938):
                            var17 = enumParam938;
                        case Meta(enumParam939):
                            var17 = enumParam939;
                        case Perk(enumParam940):
                            var17 = enumParam940;
                        case Skin(enumParam941):
                            var17 = enumParam941;
                        case Head(enumParam942):
                            var17 = enumParam942;
                        case Aspect(enumParam943):
                            var17 = enumParam943;
                        case BossRushStatueUnlock(enumParam944):
                            var17 = enumParam944;
                    }
                    var429._itemData = var432.byId.get(var17);
                }
                var451 = this;
                var452 = var429._itemData;
                var451._baseInfCache = var452;
            } else {
                var452 = this._baseInfCache;
            }
            var31 = var452.props.dps;
        }
        if (var31 == null) {
            var456 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(var31);
            switch (typeof2) {
                case TInt, TFloat:
                    var456 = cast(var31, Float);
                case TBool:
                    var456 = (cast(var31, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var456 = 0.0;
                        } else {
                            if (var31 == null) {
                                var568 = null;
                            } else {
                                var568 = Std.string(var31);
                            }
                            var17 = var568.substr(1, 999);
                            var456 = cast(Std.parseInt("0x" + var17), Int);
                        }
                    } else {
                        var41 = var31;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var471 = var41[0];
                                if (null == null) {
                                    var45 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var481 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var481;
                                    var45 = 0.9 + ((Std.int(var481) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var493 = var471 * var45;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var507 = Std.int((var493 > 0.0 ? var493 + 0.5 : (var493 < 0.0 ? var493 - 0.5 : 0.0)));
                                } else {
                                    var507 = var493;
                                }
                                var456 = var507;
                            } else {
                                var456 = var41[0];
                            }
                        } else {
                            if (false) {
                                var456 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var525 = var41[0];
                                    var456 = var525 + Math.random() * (var41[1] - var525);
                                } else {
                                    var541 = var41[0];
                                    var549 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var549;
                                    var456 = var541 + ((Std.int(var549) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var541);
                                }
                            }
                        }
                    }
                default:
                    var456 = 0.0;
            }
        }
        var dps: Float = var456 / n;
        for (i in 0...n) {
            var578 = this;
            var55 = this;
            item18 = var55.item;
            atk = tool.atk.AttackUtils.createFromHeroItem(var578, var55.item, dps * t);
            var583 = 0.9;
            if (var583 == null) {
                var583 = 1.0;
            }
            b = new en.Bullet(this.parent, atk, shootAng[0], var583, "smallArrow");
            b.init();
            if (n == 1) {
                shootX = this.get_shootX();
                shootY = this.get_shootY();
                b.initOrigin(shootX, shootY);
            } else {
                var607 = this.get_shootX() + 4 * i / (n - 1);
                shootY2 = this.get_shootY();
                b.initOrigin(var607, shootY2 - 4 * i / (n - 1));
                var624 = 0.06 * i / (n - 1);
                b.bulletDelayF = (var624 <= 0.0 ? 0.0 : 60.0 * var624);
            }
            if (this._baseInfCache == null) {
                item19 = this.item;
                if (item19._itemData == null) {
                    dataItem10 = Data.item;
                    kind11 = item19.kind;
                    switch (kind11) {
                        case Weapon(enumParam945):
                            var17 = enumParam945;
                        case Active(enumParam946):
                            var17 = enumParam946;
                        case Talisman(enumParam947):
                            var17 = enumParam947;
                        case BagItem(enumParam948):
                            var17 = enumParam948;
                        case __D_Passive:
                            var17 = null;
                        case Consumable(enumParam949):
                            var17 = enumParam949;
                        case PreciousLoot(enumParam950):
                            var17 = enumParam950;
                        case Meta(enumParam951):
                            var17 = enumParam951;
                        case Perk(enumParam952):
                            var17 = enumParam952;
                        case Skin(enumParam953):
                            var17 = enumParam953;
                        case Head(enumParam954):
                            var17 = enumParam954;
                        case Aspect(enumParam955):
                            var17 = enumParam955;
                        case BossRushStatueUnlock(enumParam956):
                            var17 = enumParam956;
                    }
                    item19._itemData = dataItem10.byId.get(var17);
                }
                var653 = this;
                var654 = item19._itemData;
                var653._baseInfCache = var654;
            } else {
                var654 = this._baseInfCache;
            }
            b.maxDist = cast(var654.props.range, Float) * 2.0 * 24.0;
            b.onScreenPadding = 150;
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                b.tail = en.BulletTail.Line(16728064, 1.0, cast 2);
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var cd2: tool.Cooldown = this.cd;
        if (this._baseInfCache == null) {
            var item20: tool.InventItem = this.item;
            if (item20._itemData == null) {
                dataItem11 = Data.item;
                kind12 = item20.kind;
                switch (kind12) {
                    case Weapon(enumParam957):
                        var17 = enumParam957;
                    case Active(enumParam958):
                        var17 = enumParam958;
                    case Talisman(enumParam959):
                        var17 = enumParam959;
                    case BagItem(enumParam960):
                        var17 = enumParam960;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam961):
                        var17 = enumParam961;
                    case PreciousLoot(enumParam962):
                        var17 = enumParam962;
                    case Meta(enumParam963):
                        var17 = enumParam963;
                    case Perk(enumParam964):
                        var17 = enumParam964;
                    case Skin(enumParam965):
                        var17 = enumParam965;
                    case Head(enumParam966):
                        var17 = enumParam966;
                    case Aspect(enumParam967):
                        var17 = enumParam967;
                    case BossRushStatueUnlock(enumParam968):
                        var17 = enumParam968;
                }
                item20._itemData = dataItem11.byId.get(var17);
            }
            var var704: en.pet.Owl = this;
            var705 = item20._itemData;
            var704._baseInfCache = var705;
        } else {
            var705 = this._baseInfCache;
        }
        var var716: Float = Math.ffloor(cast(var705.props.lock, Float) * cd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd3.fastCheck.get(689963008);
        if (get2 == null || !(var716 < get2.frames) || !false) {
            if (var716 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd3.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd3.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var716;
                } else {
                    cdInst = new tool.Cooldown.CdInst(689963008, var716);
                    cd3.fastCheck.set(689963008, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventAt((cast loader1.loadCache("sfx/active/active_owl_shot.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        return;
    };
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_owl_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
    }

    public override function depop(): Void {
        var var23: Int;
        super.depop();
        var parent2: Entity = this.parent;
        var fx2: Fx = this._level.fx;
        var var12: Float = this.cx + this.xr;
        var var22: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (parent2 == null) {
            var23 = this.dir;
        } else {
            var23 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.frostExplosion(var12 * 24.0, var22, -var23, 24.0, this.color);
    }

    public override function onBuff(buffItem: tool.InventItem): Void {
        var var66: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var23: String = "";
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var107: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var137: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var161: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var187: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps5: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var223: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item13: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var247: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps6: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item15: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var273: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item16: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps7: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item18: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var323: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        super.onBuff(buffItem);
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16754176);
        var var11: Null<Float> = 0.15;
        var var12: Null<Float> = 0.1;
        if (var12 == null) {
            var12 = 0.1;
        }
        if (var11 == null) {
            var11 = 0.35;
        }
        this._level.fx.customMask(16754176, cast(var11, Float), 0.04, cast(var12, Float), cast(var12, Float) * 1.5, null);
        var shoot2: OldSkill = this.shoot;
        if (this._buffedInfCache != null) {
            var66 = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam352):
                            var23 = enumParam352;
                        case Active(enumParam353):
                            var23 = enumParam353;
                        case Talisman(enumParam354):
                            var23 = enumParam354;
                        case BagItem(enumParam355):
                            var23 = enumParam355;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(enumParam356):
                            var23 = enumParam356;
                        case PreciousLoot(enumParam357):
                            var23 = enumParam357;
                        case Meta(enumParam358):
                            var23 = enumParam358;
                        case Perk(enumParam359):
                            var23 = enumParam359;
                        case Skin(enumParam360):
                            var23 = enumParam360;
                        case Head(enumParam361):
                            var23 = enumParam361;
                        case Aspect(enumParam362):
                            var23 = enumParam362;
                        case BossRushStatueUnlock(enumParam363):
                            var23 = enumParam363;
                    }
                    item3._itemData = dataItem.byId.get(var23);
                }
                var26 = item3._itemData;
                this._baseInfCache = var26;
            } else {
                var26 = this._baseInfCache;
            }
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = var26.commonProps;
            var item4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = (commonProps2 : Data.Item_commonProps).item;
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item5.kind;
                        switch (kind3) {
                            case Weapon(enumParam364):
                                var23 = enumParam364;
                            case Active(enumParam365):
                                var23 = enumParam365;
                            case Talisman(enumParam366):
                                var23 = enumParam366;
                            case BagItem(enumParam367):
                                var23 = enumParam367;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam368):
                                var23 = enumParam368;
                            case PreciousLoot(enumParam369):
                                var23 = enumParam369;
                            case Meta(enumParam370):
                                var23 = enumParam370;
                            case Perk(enumParam371):
                                var23 = enumParam371;
                            case Skin(enumParam372):
                                var23 = enumParam372;
                            case Head(enumParam373):
                                var23 = enumParam373;
                            case Aspect(enumParam374):
                                var23 = enumParam374;
                            case BossRushStatueUnlock(enumParam375):
                                var23 = enumParam375;
                        }
                        item5._itemData = dataItem2.byId.get(var23);
                    }
                    var107 = item5._itemData;
                    this._baseInfCache = var107;
                    var66 = var107;
                } else {
                    var66 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item6 = this.item;
                    if (item6._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item6.kind;
                        switch (kind4) {
                            case Weapon(enumParam376):
                                var23 = enumParam376;
                            case Active(enumParam377):
                                var23 = enumParam377;
                            case Talisman(enumParam378):
                                var23 = enumParam378;
                            case BagItem(enumParam379):
                                var23 = enumParam379;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam380):
                                var23 = enumParam380;
                            case PreciousLoot(enumParam381):
                                var23 = enumParam381;
                            case Meta(enumParam382):
                                var23 = enumParam382;
                            case Perk(enumParam383):
                                var23 = enumParam383;
                            case Skin(enumParam384):
                                var23 = enumParam384;
                            case Head(enumParam385):
                                var23 = enumParam385;
                            case Aspect(enumParam386):
                                var23 = enumParam386;
                            case BossRushStatueUnlock(enumParam387):
                                var23 = enumParam387;
                        }
                        item6._itemData = dataItem3.byId.get(var23);
                    }
                    var28 = item6._itemData;
                    this._baseInfCache = var28;
                } else {
                    var28 = this._baseInfCache;
                }
                commonProps3 = var28.commonProps;
                item7 = (commonProps3 : Data.Item_commonProps).item;
                this._buffedInfCache = item7;
                var66 = item7;
            }
        }
        var propsEffectCharge: Null<Float> = var66.props.effectCharge;
        if (this._buffedInfCache != null) {
            var137 = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item8.kind;
                    switch (kind5) {
                        case Weapon(enumParam388):
                            var23 = enumParam388;
                        case Active(enumParam389):
                            var23 = enumParam389;
                        case Talisman(enumParam390):
                            var23 = enumParam390;
                        case BagItem(enumParam391):
                            var23 = enumParam391;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(enumParam392):
                            var23 = enumParam392;
                        case PreciousLoot(enumParam393):
                            var23 = enumParam393;
                        case Meta(enumParam394):
                            var23 = enumParam394;
                        case Perk(enumParam395):
                            var23 = enumParam395;
                        case Skin(enumParam396):
                            var23 = enumParam396;
                        case Head(enumParam397):
                            var23 = enumParam397;
                        case Aspect(enumParam398):
                            var23 = enumParam398;
                        case BossRushStatueUnlock(enumParam399):
                            var23 = enumParam399;
                    }
                    item8._itemData = dataItem4.byId.get(var23);
                }
                var161 = item8._itemData;
                this._baseInfCache = var161;
            } else {
                var161 = this._baseInfCache;
            }
            var commonProps4: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = var161.commonProps;
            var item9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = (commonProps4 : Data.Item_commonProps).item;
            if (item9 == null) {
                if (this._baseInfCache == null) {
                    item10 = this.item;
                    if (item10._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item10.kind;
                        switch (kind6) {
                            case Weapon(enumParam400):
                                var23 = enumParam400;
                            case Active(enumParam401):
                                var23 = enumParam401;
                            case Talisman(enumParam402):
                                var23 = enumParam402;
                            case BagItem(enumParam403):
                                var23 = enumParam403;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam404):
                                var23 = enumParam404;
                            case PreciousLoot(enumParam405):
                                var23 = enumParam405;
                            case Meta(enumParam406):
                                var23 = enumParam406;
                            case Perk(enumParam407):
                                var23 = enumParam407;
                            case Skin(enumParam408):
                                var23 = enumParam408;
                            case Head(enumParam409):
                                var23 = enumParam409;
                            case Aspect(enumParam410):
                                var23 = enumParam410;
                            case BossRushStatueUnlock(enumParam411):
                                var23 = enumParam411;
                        }
                        item10._itemData = dataItem5.byId.get(var23);
                    }
                    var187 = item10._itemData;
                    this._baseInfCache = var187;
                    var137 = var187;
                } else {
                    var137 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item11 = this.item;
                    if (item11._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = item11.kind;
                        switch (kind7) {
                            case Weapon(enumParam412):
                                var23 = enumParam412;
                            case Active(enumParam413):
                                var23 = enumParam413;
                            case Talisman(enumParam414):
                                var23 = enumParam414;
                            case BagItem(enumParam415):
                                var23 = enumParam415;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam416):
                                var23 = enumParam416;
                            case PreciousLoot(enumParam417):
                                var23 = enumParam417;
                            case Meta(enumParam418):
                                var23 = enumParam418;
                            case Perk(enumParam419):
                                var23 = enumParam419;
                            case Skin(enumParam420):
                                var23 = enumParam420;
                            case Head(enumParam421):
                                var23 = enumParam421;
                            case Aspect(enumParam422):
                                var23 = enumParam422;
                            case BossRushStatueUnlock(enumParam423):
                                var23 = enumParam423;
                        }
                        item11._itemData = dataItem6.byId.get(var23);
                    }
                    var30 = item11._itemData;
                    this._baseInfCache = var30;
                } else {
                    var30 = this._baseInfCache;
                }
                commonProps5 = var30.commonProps;
                item12 = (commonProps5 : Data.Item_commonProps).item;
                this._buffedInfCache = item12;
                var137 = item12;
            }
        }
        shoot2.setTimers(cast(propsEffectCharge, Float), cast(var137.props.effectCD, Float), null);
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                var223 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item13 = this.item;
                    if (item13._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = item13.kind;
                        switch (kind8) {
                            case Weapon(enumParam424):
                                var23 = enumParam424;
                            case Active(enumParam425):
                                var23 = enumParam425;
                            case Talisman(enumParam426):
                                var23 = enumParam426;
                            case BagItem(enumParam427):
                                var23 = enumParam427;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam428):
                                var23 = enumParam428;
                            case PreciousLoot(enumParam429):
                                var23 = enumParam429;
                            case Meta(enumParam430):
                                var23 = enumParam430;
                            case Perk(enumParam431):
                                var23 = enumParam431;
                            case Skin(enumParam432):
                                var23 = enumParam432;
                            case Head(enumParam433):
                                var23 = enumParam433;
                            case Aspect(enumParam434):
                                var23 = enumParam434;
                            case BossRushStatueUnlock(enumParam435):
                                var23 = enumParam435;
                        }
                        item13._itemData = dataItem7.byId.get(var23);
                    }
                    var247 = item13._itemData;
                    this._baseInfCache = var247;
                } else {
                    var247 = this._baseInfCache;
                }
                commonProps6 = var247.commonProps;
                item14 = (commonProps6 : Data.Item_commonProps).item;
                if (item14 == null) {
                    if (this._baseInfCache == null) {
                        item15 = this.item;
                        if (item15._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = item15.kind;
                            switch (kind9) {
                                case Weapon(enumParam436):
                                    var23 = enumParam436;
                                case Active(enumParam437):
                                    var23 = enumParam437;
                                case Talisman(enumParam438):
                                    var23 = enumParam438;
                                case BagItem(enumParam439):
                                    var23 = enumParam439;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam440):
                                    var23 = enumParam440;
                                case PreciousLoot(enumParam441):
                                    var23 = enumParam441;
                                case Meta(enumParam442):
                                    var23 = enumParam442;
                                case Perk(enumParam443):
                                    var23 = enumParam443;
                                case Skin(enumParam444):
                                    var23 = enumParam444;
                                case Head(enumParam445):
                                    var23 = enumParam445;
                                case Aspect(enumParam446):
                                    var23 = enumParam446;
                                case BossRushStatueUnlock(enumParam447):
                                    var23 = enumParam447;
                            }
                            item15._itemData = dataItem8.byId.get(var23);
                        }
                        var273 = item15._itemData;
                        this._baseInfCache = var273;
                        var223 = var273;
                    } else {
                        var223 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        if (item16._itemData == null) {
                            dataItem9 = Data.item;
                            kind10 = item16.kind;
                            switch (kind10) {
                                case Weapon(enumParam448):
                                    var23 = enumParam448;
                                case Active(enumParam449):
                                    var23 = enumParam449;
                                case Talisman(enumParam450):
                                    var23 = enumParam450;
                                case BagItem(enumParam451):
                                    var23 = enumParam451;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam452):
                                    var23 = enumParam452;
                                case PreciousLoot(enumParam453):
                                    var23 = enumParam453;
                                case Meta(enumParam454):
                                    var23 = enumParam454;
                                case Perk(enumParam455):
                                    var23 = enumParam455;
                                case Skin(enumParam456):
                                    var23 = enumParam456;
                                case Head(enumParam457):
                                    var23 = enumParam457;
                                case Aspect(enumParam458):
                                    var23 = enumParam458;
                                case BossRushStatueUnlock(enumParam459):
                                    var23 = enumParam459;
                            }
                            item16._itemData = dataItem9.byId.get(var23);
                        }
                        var34 = item16._itemData;
                        this._baseInfCache = var34;
                    } else {
                        var34 = this._baseInfCache;
                    }
                    commonProps7 = var34.commonProps;
                    item17 = (commonProps7 : Data.Item_commonProps).item;
                    this._buffedInfCache = item17;
                    var223 = item17;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item18 = this.item;
                if (item18._itemData == null) {
                    dataItem10 = Data.item;
                    kind11 = item18.kind;
                    switch (kind11) {
                        case Weapon(enumParam460):
                            var23 = enumParam460;
                        case Active(enumParam461):
                            var23 = enumParam461;
                        case Talisman(enumParam462):
                            var23 = enumParam462;
                        case BagItem(enumParam463):
                            var23 = enumParam463;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(enumParam464):
                            var23 = enumParam464;
                        case PreciousLoot(enumParam465):
                            var23 = enumParam465;
                        case Meta(enumParam466):
                            var23 = enumParam466;
                        case Perk(enumParam467):
                            var23 = enumParam467;
                        case Skin(enumParam468):
                            var23 = enumParam468;
                        case Head(enumParam469):
                            var23 = enumParam469;
                        case Aspect(enumParam470):
                            var23 = enumParam470;
                        case BossRushStatueUnlock(enumParam471):
                            var23 = enumParam471;
                    }
                    item18._itemData = dataItem10.byId.get(var23);
                }
                var323 = item18._itemData;
                this._baseInfCache = var323;
                var223 = var323;
            } else {
                var223 = this._baseInfCache;
            }
        }
        var propsFrict: Null<Float> = var223.props.frict;
        this.frict = cast(propsFrict, Float);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_owl_use.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
    }

    public override function onDebuff(buffItem: tool.InventItem): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String = "";
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var89: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var29: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var137: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var187: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        super.onDebuff(buffItem);
        var shoot2: OldSkill = this.shoot;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam193):
                        var11 = enumParam193;
                    case Active(enumParam194):
                        var11 = enumParam194;
                    case Talisman(enumParam195):
                        var11 = enumParam195;
                    case BagItem(enumParam196):
                        var11 = enumParam196;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam197):
                        var11 = enumParam197;
                    case PreciousLoot(enumParam198):
                        var11 = enumParam198;
                    case Meta(enumParam199):
                        var11 = enumParam199;
                    case Perk(enumParam200):
                        var11 = enumParam200;
                    case Skin(enumParam201):
                        var11 = enumParam201;
                    case Head(enumParam202):
                        var11 = enumParam202;
                    case Aspect(enumParam203):
                        var11 = enumParam203;
                    case BossRushStatueUnlock(enumParam204):
                        var11 = enumParam204;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var14 = item3._itemData;
            this._baseInfCache = var14;
        } else {
            var14 = this._baseInfCache;
        }
        var propsEffectCharge: Null<Float> = var14.props.effectCharge;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam205):
                        var11 = enumParam205;
                    case Active(enumParam206):
                        var11 = enumParam206;
                    case Talisman(enumParam207):
                        var11 = enumParam207;
                    case BagItem(enumParam208):
                        var11 = enumParam208;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam209):
                        var11 = enumParam209;
                    case PreciousLoot(enumParam210):
                        var11 = enumParam210;
                    case Meta(enumParam211):
                        var11 = enumParam211;
                    case Perk(enumParam212):
                        var11 = enumParam212;
                    case Skin(enumParam213):
                        var11 = enumParam213;
                    case Head(enumParam214):
                        var11 = enumParam214;
                    case Aspect(enumParam215):
                        var11 = enumParam215;
                    case BossRushStatueUnlock(enumParam216):
                        var11 = enumParam216;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var17 = item4._itemData;
            this._baseInfCache = var17;
        } else {
            var17 = this._baseInfCache;
        }
        shoot2.setTimers(cast(propsEffectCharge, Float), cast(var17.props.effectCD, Float), null);
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                var89 = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam217):
                                var11 = enumParam217;
                            case Active(enumParam218):
                                var11 = enumParam218;
                            case Talisman(enumParam219):
                                var11 = enumParam219;
                            case BagItem(enumParam220):
                                var11 = enumParam220;
                            case __D_Passive:
                                var11 = null;
                            case Consumable(enumParam221):
                                var11 = enumParam221;
                            case PreciousLoot(enumParam222):
                                var11 = enumParam222;
                            case Meta(enumParam223):
                                var11 = enumParam223;
                            case Perk(enumParam224):
                                var11 = enumParam224;
                            case Skin(enumParam225):
                                var11 = enumParam225;
                            case Head(enumParam226):
                                var11 = enumParam226;
                            case Aspect(enumParam227):
                                var11 = enumParam227;
                            case BossRushStatueUnlock(enumParam228):
                                var11 = enumParam228;
                        }
                        item5._itemData = dataItem3.byId.get(var11);
                    }
                    var29 = item5._itemData;
                    this._baseInfCache = var29;
                } else {
                    var29 = this._baseInfCache;
                }
                commonProps2 = var29.commonProps;
                item6 = (commonProps2 : Data.Item_commonProps).item;
                if (item6 == null) {
                    if (this._baseInfCache == null) {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam229):
                                    var11 = enumParam229;
                                case Active(enumParam230):
                                    var11 = enumParam230;
                                case Talisman(enumParam231):
                                    var11 = enumParam231;
                                case BagItem(enumParam232):
                                    var11 = enumParam232;
                                case __D_Passive:
                                    var11 = null;
                                case Consumable(enumParam233):
                                    var11 = enumParam233;
                                case PreciousLoot(enumParam234):
                                    var11 = enumParam234;
                                case Meta(enumParam235):
                                    var11 = enumParam235;
                                case Perk(enumParam236):
                                    var11 = enumParam236;
                                case Skin(enumParam237):
                                    var11 = enumParam237;
                                case Head(enumParam238):
                                    var11 = enumParam238;
                                case Aspect(enumParam239):
                                    var11 = enumParam239;
                                case BossRushStatueUnlock(enumParam240):
                                    var11 = enumParam240;
                            }
                            item7._itemData = dataItem4.byId.get(var11);
                        }
                        var137 = item7._itemData;
                        this._baseInfCache = var137;
                        var89 = var137;
                    } else {
                        var89 = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam241):
                                    var11 = enumParam241;
                                case Active(enumParam242):
                                    var11 = enumParam242;
                                case Talisman(enumParam243):
                                    var11 = enumParam243;
                                case BagItem(enumParam244):
                                    var11 = enumParam244;
                                case __D_Passive:
                                    var11 = null;
                                case Consumable(enumParam245):
                                    var11 = enumParam245;
                                case PreciousLoot(enumParam246):
                                    var11 = enumParam246;
                                case Meta(enumParam247):
                                    var11 = enumParam247;
                                case Perk(enumParam248):
                                    var11 = enumParam248;
                                case Skin(enumParam249):
                                    var11 = enumParam249;
                                case Head(enumParam250):
                                    var11 = enumParam250;
                                case Aspect(enumParam251):
                                    var11 = enumParam251;
                                case BossRushStatueUnlock(enumParam252):
                                    var11 = enumParam252;
                            }
                            item8._itemData = dataItem5.byId.get(var11);
                        }
                        var31 = item8._itemData;
                        this._baseInfCache = var31;
                    } else {
                        var31 = this._baseInfCache;
                    }
                    commonProps3 = var31.commonProps;
                    item9 = (commonProps3 : Data.Item_commonProps).item;
                    this._buffedInfCache = item9;
                    var89 = item9;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item10 = this.item;
                if (item10._itemData == null) {
                    dataItem6 = Data.item;
                    kind7 = item10.kind;
                    switch (kind7) {
                        case Weapon(enumParam253):
                            var11 = enumParam253;
                        case Active(enumParam254):
                            var11 = enumParam254;
                        case Talisman(enumParam255):
                            var11 = enumParam255;
                        case BagItem(enumParam256):
                            var11 = enumParam256;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam257):
                            var11 = enumParam257;
                        case PreciousLoot(enumParam258):
                            var11 = enumParam258;
                        case Meta(enumParam259):
                            var11 = enumParam259;
                        case Perk(enumParam260):
                            var11 = enumParam260;
                        case Skin(enumParam261):
                            var11 = enumParam261;
                        case Head(enumParam262):
                            var11 = enumParam262;
                        case Aspect(enumParam263):
                            var11 = enumParam263;
                        case BossRushStatueUnlock(enumParam264):
                            var11 = enumParam264;
                    }
                    item10._itemData = dataItem6.byId.get(var11);
                }
                var187 = item10._itemData;
                this._baseInfCache = var187;
                var89 = var187;
            } else {
                var89 = this._baseInfCache;
            }
        }
        var propsFrict: Null<Float> = var89.props.frict;
        this.frict = cast(propsFrict, Float);
    }

    public override function postUpdate(): Void {
        var var2: LevelMap;
        var var14: Bool;
        var var125: Bool;
        var var8: LevelMap;
        var var206: Bool;
        var var207: Bool;
        var var212: LevelMap;
        var var292: Bool;
        var var293: Bool;
        var var357: Bool;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var46: Bool;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var55: Bool;
        super.postUpdate();
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
            if (cx2 < 0 || cx2 >= var2.wid || cy2 < 0 || cy2 >= var2.hei || var2.collisions[cx2 + cy2 * var2.wid] & 225 == 1) {
                if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
                    if (var2.collisions[cx2 + cy2 * var2.wid] & 8 != 0) {
                        if (cx2 < 0 || cx2 >= var2.wid || cy2 + 1 < 0 || cy2 + 1 >= var2.hei || var2.collisions[cx2 + (cy2 + 1) * var2.wid] & 1 != 0) {
                            var14 = cx2 >= 0 && cx2 < var2.wid && cy2 - 1 >= 0 && cy2 - 1 < var2.hei && var2.collisions[cx2 + (cy2 - 1) * var2.wid] & 512 != 0;
                        } else {
                            var14 = true;
                        }
                    } else {
                        var14 = false;
                    }
                } else {
                    var14 = false;
                }
                var125 = !var14;
            } else {
                var125 = false;
            }
        } else {
            var125 = false;
        }
        if (!var125) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var cx3: Int = this.cx;
            var var133: Int = this.cy - 1;
            if (cx3 >= 0 && cx3 < var8.wid && var133 >= 0 && var133 < var8.hei) {
                if (cx3 < 0 || cx3 >= var8.wid || var133 < 0 || var133 >= var8.hei || var8.collisions[cx3 + var133 * var8.wid] & 225 == 1) {
                    if (cx3 >= 0 && cx3 < var8.wid && var133 >= 0 && var133 < var8.hei) {
                        if (var8.collisions[cx3 + var133 * var8.wid] & 8 != 0) {
                            if (cx3 < 0 || cx3 >= var8.wid || var133 + 1 < 0 || var133 + 1 >= var8.hei || var8.collisions[cx3 + (var133 + 1) * var8.wid] & 1 != 0) {
                                var206 = cx3 >= 0 && cx3 < var8.wid && var133 - 1 >= 0 && var133 - 1 < var8.hei && var8.collisions[cx3 + (var133 - 1) * var8.wid] & 512 != 0;
                            } else {
                                var206 = true;
                            }
                        } else {
                            var206 = false;
                        }
                    } else {
                        var206 = false;
                    }
                    var207 = !var206;
                } else {
                    var207 = false;
                }
            } else {
                var207 = false;
            }
        } else {
            var207 = true;
        }
        if (!var207) {
            if (this._level == null) {
                var212 = null;
            } else {
                var212 = this._level.map;
            }
            var cx4: Int = this.cx;
            var var217: Int = this.cy - 2;
            if (cx4 >= 0 && cx4 < var212.wid && var217 >= 0 && var217 < var212.hei) {
                if (cx4 < 0 || cx4 >= var212.wid || var217 < 0 || var217 >= var212.hei || var212.collisions[cx4 + var217 * var212.wid] & 225 == 1) {
                    if (cx4 >= 0 && cx4 < var212.wid && var217 >= 0 && var217 < var212.hei) {
                        if (var212.collisions[cx4 + var217 * var212.wid] & 8 != 0) {
                            if (cx4 < 0 || cx4 >= var212.wid || var217 + 1 < 0 || var217 + 1 >= var212.hei || var212.collisions[cx4 + (var217 + 1) * var212.wid] & 1 != 0) {
                                var292 = cx4 >= 0 && cx4 < var212.wid && var217 - 1 >= 0 && var217 - 1 < var212.hei && var212.collisions[cx4 + (var217 - 1) * var212.wid] & 512 != 0;
                            } else {
                                var292 = true;
                            }
                        } else {
                            var292 = false;
                        }
                    } else {
                        var292 = false;
                    }
                    var293 = !var292;
                } else {
                    var293 = false;
                }
            } else {
                var293 = false;
            }
        } else {
            var293 = true;
        }
        if (var293) {
            if (!this.onFront) {
                this.onFront = true;
                super.setDepth(Const.DP_FOREGROUND);
            }
        } else {
            if (this.onFront) {
                this.onFront = false;
                super.setDepth(Const.DP_ROOM_MAIN_BACK);
            }
        }
        var anim: AnimManager = this.spr.get_anim();
        var var307: Float = (this.cx + this.xr) * 24.0;
        var var311: Float = (this.cy + this.yr) * 24.0;
        var var26: Float = this.tx;
        var var27: Float = this.ty;
        var var28: Float = Math.sqrt((var307 - var26) * (var307 - var26) + (var311 - var27) * (var311 - var27));
        var28 = (var28 >= 40.0 ? 0.8 : 0.25);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28;
        }
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var var335: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.posChanged = true;
        spr3.x = var335;
        var spr4: HSprite = this.spr;
        var y2: Float = spr4.y;
        var var343: Float = Math.sin(pr.Game.ME.ftime * 0.041);
        spr4.posChanged = true;
        spr4.y = y2 + var343 * 2.0;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var cd2: tool.Cooldown = this.cd;
            var var353: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1910505472)) {
                var357 = true;
            } else {
                var26 = Math.ffloor(var353 * 1000.0);
                var26 /= 1000.0;
                get2 = cd2.fastCheck.get(-1910505472);
                if (get2 == null || !(var26 < get2.frames) || !false) {
                    if (var26 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var26;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1910505472, var26);
                            cd2.fastCheck.set(-1910505472, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var357 = false;
            }
            if (!var357) {
                this._level.fx.buffedOwl(this, 44799);
            }
            var cd3: tool.Cooldown = this.cd;
            var var376: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(597688320)) {
                var46 = true;
            } else {
                var27 = Math.ffloor(var376 * 1000.0);
                var27 /= 1000.0;
                get3 = cd3.fastCheck.get(597688320);
                if (get3 == null || !(var27 < get3.frames) || !false) {
                    if (var27 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var27;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(597688320, var27);
                            cd3.fastCheck.set(597688320, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var46 = false;
            }
            if (!var46) {
                tool.OnionSkin.fromEntity(this, null, 44799, 0.4);
            }
            var27 = this.dx + this.bdx;
            var28 = (var27 < 0.0 ? -var27 : var27);
            if (!(var28 >= 0.1)) {
                var28 = this.dy + this.bdy;
                var55 = (var28 < 0.0 ? -var28 : var28) >= 0.1;
            } else {
                var55 = true;
            }
            if (var55) {
                this._level.fx.tailLine(this, 44799, 0.5, 2.0, 1.0, cast 0, this.hei * 0.5);
            }
        } else {
            this._level.fx.tailLine(this, this.color, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        }
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initTarget(): Void {
        var e: tool.Team.TeamIterator;
        var e1Affects2: Array<Dynamic>;
        var parent3: Entity;
        var var17: Float;
        var var108: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var111: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var115: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var119: Float;
        var hei2: Float;
        var var121: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var125: Float;
        var e1Hei: Float;
        var var127: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var31: String = "";
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var34: Bool;
        var var43: Bool;
        var var41: LevelMap;
        var e1Cx3: Int;
        var e1Cy3: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var170: Int;
        var e1Cy4: Int;
        var var180: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var189: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var195: Float;
        var hei3: Float;
        var var202: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var211: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var217: Float;
        var e1Hei2: Float;
        var var224: Int;
        var var225: Int;
        var var53: Int;
        var var54: Int;
        var var55: Int;
        var var227: LevelMap;
        var wid3: Int;
        var var246: Bool;
        var wid5: Int;
        var var46: LevelMap;
        var var61: Bool;
        var var313: LevelMap;
        var var315: Int;
        var wid6: Int;
        var var318: Int;
        var var63: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var64: SpotFlags;
        var var326: Int;
        var var332: LevelMap;
        var wid7: Int;
        var var354: Bool;
        var wid8: Int;
        var var59: LevelMap;
        var var65: Bool;
        var var423: LevelMap;
        var var425: Int;
        var wid9: Int;
        var var428: Int;
        var var66: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var433: SpotFlags;
        var var437: Int;
        var var442: Bool;
        var var445: Int;
        var var446: Int;
        var var448: Int;
        var var450: Int;
        var var451: Bool;
        var var452: Int;
        var var453: Int;
        var var454: Int;
        var var455: Int;
        var var457: Int;
        var var461: Int;
        var var70: Int;
        var var71: Int;
        var var462: Bool;
        var var73: Int;
        var var465: LevelMap;
        var wid4: Int;
        var var484: Bool;
        var wid10: Int;
        var var498: LevelMap;
        var var79: Bool;
        var var552: LevelMap;
        var var554: Int;
        var wid11: Int;
        var var557: Int;
        var var81: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var562: SpotFlags;
        var var566: Int;
        var var572: Int;
        var var578: Int;
        var var581: LevelMap;
        var wid12: Int;
        var var603: Bool;
        var wid13: Int;
        var var617: LevelMap;
        var var672: Bool;
        var var674: LevelMap;
        var var676: Int;
        var wid14: Int;
        var var679: Int;
        var var682: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var685: SpotFlags;
        var var689: Int;
        var var695: Int;
        var var699: Int;
        var var700: Int;
        var var701: Int;
        var var702: Int;
        var var82: ((Int, Int) -> Bool);
        var var706: Int;
        var var707: Int;
        var var709: Int;
        var var711: Int;
        var var712: Bool;
        var var713: Int;
        var var714: Int;
        var var715: Int;
        var var716: Int;
        var var720: Int;
        var var724: Int;
        var var725: Int;
        var var726: Int;
        var var727: Bool;
        var var730: Int;
        var var734: Int;
        var var740: Int;
        var var744: Int;
        var e1Cd4: tool.Cooldown;
        var e1Cd2: tool.Cooldown;
        var var762: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var766: Bool;
        var var771: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var e1Cd5: tool.Cooldown;
        var var791: Int;
        var var794: Int;
        var e1Cd3: tool.Cooldown;
        var var802: Float;
        var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get3: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst2: tool.Cooldown.CdInst;
        var fastCheck6: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        super.initTarget();
        var secondChoice: Entity = null;
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var89: tool.Team = parent2._team;
            e = var89.opponentsIterator.reset(var89);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && Std.is(e1, en.Mob) && e1.canBeHitBy(this.parent)) {
                var e1Affects: Array<Dynamic> = e1.affects;
                if (e1.affects[28].length <= 0) {
                    e1Affects2 = e1.affects;
                    if (e1.affects[76].length <= 0) {
                        parent3 = this.parent;
                        if (e1 == null) {
                            var17 = 99999.0;
                        } else {
                            if (e1 == null) {
                                var108 = 99999.0;
                            } else {
                                cx3 = parent3.cx;
                                cx2 = parent3.cx;
                                xr2 = parent3.xr;
                                var111 = cx2 + parent3.xr;
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var115 = var111 - (e1Cx2 + e1.xr);
                                cy2 = parent3.cy;
                                cy3 = parent3.cy;
                                yr2 = parent3.yr;
                                var119 = cy3 + parent3.yr;
                                hei2 = parent3.hei;
                                var121 = var119 - 0.020833333333333332 * parent3.hei;
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var125 = e1Cy2 + e1.yr;
                                e1Hei = e1.hei;
                                var127 = var125 - 0.020833333333333332 * e1.hei;
                                var108 = var115 * var115 + (var121 - var127) * (var121 - var127);
                            }
                            var17 = Math.sqrt(var108);
                        }
                        if (this._baseInfCache == null) {
                            item3 = this.item;
                            if (item3._itemData == null) {
                                dataItem = Data.item;
                                kind2 = item3.kind;
                                switch (kind2) {
                                    case Weapon(enumParam821):
                                        var31 = enumParam821;
                                    case Active(enumParam822):
                                        var31 = enumParam822;
                                    case Talisman(enumParam823):
                                        var31 = enumParam823;
                                    case BagItem(enumParam824):
                                        var31 = enumParam824;
                                    case __D_Passive:
                                        var31 = null;
                                    case Consumable(enumParam825):
                                        var31 = enumParam825;
                                    case PreciousLoot(enumParam826):
                                        var31 = enumParam826;
                                    case Meta(enumParam827):
                                        var31 = enumParam827;
                                    case Perk(enumParam828):
                                        var31 = enumParam828;
                                    case Skin(enumParam829):
                                        var31 = enumParam829;
                                    case Head(enumParam830):
                                        var31 = enumParam830;
                                    case Aspect(enumParam831):
                                        var31 = enumParam831;
                                    case BossRushStatueUnlock(enumParam832):
                                        var31 = enumParam832;
                                }
                                byId2 = dataItem.byId;
                                item3._itemData = dataItem.byId.get(var31);
                            }
                            var33 = item3._itemData;
                            this._baseInfCache = var33;
                        } else {
                            var33 = this._baseInfCache;
                        }
                        props2 = var33.props;
                        var34 = var17 <= cast(var33.props.range, Float);
                    } else {
                        var34 = false;
                    }
                } else {
                    var34 = false;
                }
            } else {
                var34 = false;
            }
            if (var34) {
                var parent4: Entity = this.parent;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var43 = false;
                } else {
                    if (parent4._level == null) {
                        var41 = null;
                    } else {
                        var41 = parent4._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var41.wid && e1Cy3 >= 0 && e1Cy3 < var41.hei) {
                        wid2 = var41.wid;
                        var43 = var41.collisions[e1Cx3 + e1Cy3 * var41.wid] & 1 != 0;
                    } else {
                        var43 = true;
                    }
                }
                if (var43) {
                    e1Cx4 = e1.cx;
                    var170 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var180 = parent4.sightCheckCase(var170, e1.cy, false, null) || parent4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx4 = parent4.cx;
                    cx5 = parent4.cx;
                    xr3 = parent4.xr;
                    var189 = Std.int((cx5 + parent4.xr) * 24.0 / 24.0);
                    cy4 = parent4.cy;
                    cy5 = parent4.cy;
                    yr3 = parent4.yr;
                    var195 = (cy5 + parent4.yr) * 24.0;
                    hei3 = parent4.hei;
                    var202 = Std.int((var195 - parent4.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var211 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var217 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var224 = Std.int((var217 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var225 = var189;
                        var53 = var202;
                        var54 = var211;
                        var55 = var224;
                        if (parent4._level == null) {
                            var227 = null;
                        } else {
                            var227 = parent4._level.map;
                        }
                        if (var189 >= 0 && var189 < var227.wid && var202 >= 0 && var202 < var227.hei) {
                            if (var189 >= 0 && var189 < var227.wid && var202 >= 0 && var202 < var227.hei) {
                                wid3 = var227.wid;
                                var246 = var227.collisions[var189 + var202 * var227.wid] & 1 != 0;
                            } else {
                                var246 = true;
                            }
                            if (var246) {
                                wid5 = var227.wid;
                                if (var227.collisions[var189 + var202 * var227.wid] & 4 == 0) {
                                    if (false) {
                                        if (parent4._level == null) {
                                            var46 = null;
                                        } else {
                                            var46 = parent4._level.map;
                                        }
                                        if (var189 >= 0 && var189 < var46.wid && var202 >= 0 && var202 < var46.hei) {
                                            if (var46.collisions[var189 + var202 * var46.wid] & 8 != 0) {
                                                if (var189 < 0 || var189 >= var46.wid || var202 + 1 < 0 || var202 + 1 >= var46.hei || var46.collisions[var189 + (var202 + 1) * var46.wid] & 1 != 0) {
                                                    var61 = var189 >= 0 && var189 < var46.wid && var202 - 1 >= 0 && var202 - 1 < var46.hei && var46.collisions[var189 + (var202 - 1) * var46.wid] & 512 != 0;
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
                                        var61 = false;
                                    }
                                } else {
                                    var61 = true;
                                }
                            } else {
                                var61 = true;
                            }
                        } else {
                            if (false) {
                                if (parent4._level == null) {
                                    var46 = null;
                                } else {
                                    var46 = parent4._level.map;
                                }
                                if (var189 >= 0 && var189 < var46.wid && var202 >= 0 && var202 < var46.hei) {
                                    if (var46.collisions[var189 + var202 * var46.wid] & 8 != 0) {
                                        if (var189 < 0 || var189 >= var46.wid || var202 + 1 < 0 || var202 + 1 >= var46.hei || var46.collisions[var189 + (var202 + 1) * var46.wid] & 1 != 0) {
                                            var61 = var189 >= 0 && var189 < var46.wid && var202 - 1 >= 0 && var202 - 1 < var46.hei && var46.collisions[var189 + (var202 - 1) * var46.wid] & 512 != 0;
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
                                var61 = false;
                            }
                        }
                        if (!var61) {
                            if (parent4._level == null) {
                                var313 = null;
                            } else {
                                var313 = parent4._level.map;
                            }
                            var315 = cast(null, Int);
                            wid6 = var313.wid;
                            var318 = var189 + var202 * var313.wid;
                            if (var318 >= var313.fastSpots.length) {
                                var63 = false;
                            } else {
                                fastSpots2 = cast var313.fastSpots;
                                var64 = var313.fastSpots[var318];
                                if (var64 != null) {
                                    if (var315 > 31) {
                                        var326 = var64.high;
                                    } else {
                                        var326 = var64.low;
                                    }
                                    var63 = var326 & 1 << var315 != 0;
                                } else {
                                    var63 = false;
                                }
                            }
                        } else {
                            var63 = true;
                        }
                        if (var63) {
                            if (parent4._level == null) {
                                var332 = null;
                            } else {
                                var332 = parent4._level.map;
                            }
                            if (var211 >= 0 && var211 < var332.wid && var224 >= 0 && var224 < var332.hei) {
                                if (var211 >= 0 && var211 < var332.wid && var224 >= 0 && var224 < var332.hei) {
                                    wid7 = var332.wid;
                                    var354 = var332.collisions[var211 + var224 * var332.wid] & 1 != 0;
                                } else {
                                    var354 = true;
                                }
                                if (var354) {
                                    wid8 = var332.wid;
                                    if (var332.collisions[var211 + var224 * var332.wid] & 4 == 0) {
                                        if (false) {
                                            if (parent4._level == null) {
                                                var59 = null;
                                            } else {
                                                var59 = parent4._level.map;
                                            }
                                            if (var211 >= 0 && var211 < var59.wid && var224 >= 0 && var224 < var59.hei) {
                                                if (var59.collisions[var211 + var224 * var59.wid] & 8 != 0) {
                                                    if (var211 < 0 || var211 >= var59.wid || var224 + 1 < 0 || var224 + 1 >= var59.hei || var59.collisions[var211 + (var224 + 1) * var59.wid] & 1 != 0) {
                                                        var65 = var211 >= 0 && var211 < var59.wid && var224 - 1 >= 0 && var224 - 1 < var59.hei && var59.collisions[var211 + (var224 - 1) * var59.wid] & 512 != 0;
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
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (false) {
                                    if (parent4._level == null) {
                                        var59 = null;
                                    } else {
                                        var59 = parent4._level.map;
                                    }
                                    if (var211 >= 0 && var211 < var59.wid && var224 >= 0 && var224 < var59.hei) {
                                        if (var59.collisions[var211 + var224 * var59.wid] & 8 != 0) {
                                            if (var211 < 0 || var211 >= var59.wid || var224 + 1 < 0 || var224 + 1 >= var59.hei || var59.collisions[var211 + (var224 + 1) * var59.wid] & 1 != 0) {
                                                var65 = var211 >= 0 && var211 < var59.wid && var224 - 1 >= 0 && var224 - 1 < var59.hei && var59.collisions[var211 + (var224 - 1) * var59.wid] & 512 != 0;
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
                                    var65 = false;
                                }
                            }
                            if (!var65) {
                                if (parent4._level == null) {
                                    var423 = null;
                                } else {
                                    var423 = parent4._level.map;
                                }
                                var425 = cast(null, Int);
                                wid9 = var423.wid;
                                var428 = var211 + var224 * var423.wid;
                                if (var428 >= var423.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    fastSpots3 = cast var423.fastSpots;
                                    var433 = var423.fastSpots[var428];
                                    if (var433 != null) {
                                        if (var425 > 31) {
                                            var437 = var433.high;
                                        } else {
                                            var437 = var433.low;
                                        }
                                        var66 = var437 & 1 << var425 != 0;
                                    } else {
                                        var66 = false;
                                    }
                                }
                            } else {
                                var66 = true;
                            }
                            var442 = !var66;
                        } else {
                            var442 = true;
                        }
                        if (var442) {
                            var180 = false;
                        } else {
                            var445 = var224 - var202;
                            var446 = var211 - var189;
                            var448 = (var445 < 0 ? -var445 : var445);
                            var450 = (var446 < 0 ? -var446 : var446);
                            var451 = var448 > var450;
                            if (var448 > var450) {
                                var225 = var202;
                                var53 = var189;
                                var54 = var224;
                                var55 = var211;
                            }
                            if (var54 < var225) {
                                var452 = var225;
                                var225 = var54;
                                var54 = var452;
                                var453 = var53;
                                var53 = var55;
                                var55 = var453;
                            }
                            var454 = var54 - var225;
                            var455 = var55 - var53;
                            var457 = Math.floor((var55 - var53 < 0 ? -var455 : var455));
                            var461 = Math.floor(var454 / 2.0);
                            var70 = var53;
                            var71 = (var53 < var55 ? 1 : -1);
                            var462 = true;
                            if (var451) {
                                var73 = var54 + 1;
                                for (var463 in var225...var73) {
                                    if (parent4._level == null) {
                                        var465 = null;
                                    } else {
                                        var465 = parent4._level.map;
                                    }
                                    if (var70 >= 0 && var70 < var465.wid && var463 >= 0 && var463 < var465.hei) {
                                        if (var70 >= 0 && var70 < var465.wid && var463 >= 0 && var463 < var465.hei) {
                                            wid4 = var465.wid;
                                            var484 = var465.collisions[var70 + var463 * var465.wid] & 1 != 0;
                                        } else {
                                            var484 = true;
                                        }
                                        if (var484) {
                                            wid10 = var465.wid;
                                            if (var465.collisions[var70 + var463 * var465.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent4._level == null) {
                                                        var498 = null;
                                                    } else {
                                                        var498 = parent4._level.map;
                                                    }
                                                    if (var70 >= 0 && var70 < var498.wid && var463 >= 0 && var463 < var498.hei) {
                                                        if (var498.collisions[var70 + var463 * var498.wid] & 8 != 0) {
                                                            if (var70 < 0 || var70 >= var498.wid || var463 + 1 < 0 || var463 + 1 >= var498.hei || var498.collisions[var70 + (var463 + 1) * var498.wid] & 1 != 0) {
                                                                var79 = var70 >= 0 && var70 < var498.wid && var463 - 1 >= 0 && var463 - 1 < var498.hei && var498.collisions[var70 + (var463 - 1) * var498.wid] & 512 != 0;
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
                                                    var79 = false;
                                                }
                                            } else {
                                                var79 = true;
                                            }
                                        } else {
                                            var79 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent4._level == null) {
                                                var498 = null;
                                            } else {
                                                var498 = parent4._level.map;
                                            }
                                            if (var70 >= 0 && var70 < var498.wid && var463 >= 0 && var463 < var498.hei) {
                                                if (var498.collisions[var70 + var463 * var498.wid] & 8 != 0) {
                                                    if (var70 < 0 || var70 >= var498.wid || var463 + 1 < 0 || var463 + 1 >= var498.hei || var498.collisions[var70 + (var463 + 1) * var498.wid] & 1 != 0) {
                                                        var79 = var70 >= 0 && var70 < var498.wid && var463 - 1 >= 0 && var463 - 1 < var498.hei && var498.collisions[var70 + (var463 - 1) * var498.wid] & 512 != 0;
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
                                            var79 = false;
                                        }
                                    }
                                    if (!var79) {
                                        if (parent4._level == null) {
                                            var552 = null;
                                        } else {
                                            var552 = parent4._level.map;
                                        }
                                        var554 = cast(null, Int);
                                        wid11 = var552.wid;
                                        var557 = var70 + var463 * var552.wid;
                                        if (var557 >= var552.fastSpots.length) {
                                            var81 = false;
                                        } else {
                                            fastSpots4 = cast var552.fastSpots;
                                            var562 = var552.fastSpots[var557];
                                            if (var562 != null) {
                                                if (var554 > 31) {
                                                    var566 = var562.high;
                                                } else {
                                                    var566 = var562.low;
                                                }
                                                var81 = var566 & 1 << var554 != 0;
                                            } else {
                                                var81 = false;
                                            }
                                        }
                                    } else {
                                        var81 = true;
                                    }
                                    if (!var81) {
                                        var462 = false;
                                        break;
                                    }
                                    var572 = var461 - var457;
                                    var461 = var572;
                                    if (var572 < 0) {
                                        var70 += var71;
                                        var461 += var454;
                                    }
                                }
                            } else {
                                var578 = var54 + 1;
                                for (var579 in var225...var578) {
                                    if (parent4._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = parent4._level.map;
                                    }
                                    if (var579 >= 0 && var579 < var581.wid && var70 >= 0 && var70 < var581.hei) {
                                        if (var579 >= 0 && var579 < var581.wid && var70 >= 0 && var70 < var581.hei) {
                                            wid12 = var581.wid;
                                            var603 = var581.collisions[var579 + var70 * var581.wid] & 1 != 0;
                                        } else {
                                            var603 = true;
                                        }
                                        if (var603) {
                                            wid13 = var581.wid;
                                            if (var581.collisions[var579 + var70 * var581.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent4._level == null) {
                                                        var617 = null;
                                                    } else {
                                                        var617 = parent4._level.map;
                                                    }
                                                    if (var579 >= 0 && var579 < var617.wid && var70 >= 0 && var70 < var617.hei) {
                                                        if (var617.collisions[var579 + var70 * var617.wid] & 8 != 0) {
                                                            if (var579 < 0 || var579 >= var617.wid || var70 + 1 < 0 || var70 + 1 >= var617.hei || var617.collisions[var579 + (var70 + 1) * var617.wid] & 1 != 0) {
                                                                var672 = var579 >= 0 && var579 < var617.wid && var70 - 1 >= 0 && var70 - 1 < var617.hei && var617.collisions[var579 + (var70 - 1) * var617.wid] & 512 != 0;
                                                            } else {
                                                                var672 = true;
                                                            }
                                                        } else {
                                                            var672 = false;
                                                        }
                                                    } else {
                                                        var672 = false;
                                                    }
                                                } else {
                                                    var672 = false;
                                                }
                                            } else {
                                                var672 = true;
                                            }
                                        } else {
                                            var672 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent4._level == null) {
                                                var617 = null;
                                            } else {
                                                var617 = parent4._level.map;
                                            }
                                            if (var579 >= 0 && var579 < var617.wid && var70 >= 0 && var70 < var617.hei) {
                                                if (var617.collisions[var579 + var70 * var617.wid] & 8 != 0) {
                                                    if (var579 < 0 || var579 >= var617.wid || var70 + 1 < 0 || var70 + 1 >= var617.hei || var617.collisions[var579 + (var70 + 1) * var617.wid] & 1 != 0) {
                                                        var672 = var579 >= 0 && var579 < var617.wid && var70 - 1 >= 0 && var70 - 1 < var617.hei && var617.collisions[var579 + (var70 - 1) * var617.wid] & 512 != 0;
                                                    } else {
                                                        var672 = true;
                                                    }
                                                } else {
                                                    var672 = false;
                                                }
                                            } else {
                                                var672 = false;
                                            }
                                        } else {
                                            var672 = false;
                                        }
                                    }
                                    if (!var672) {
                                        if (parent4._level == null) {
                                            var674 = null;
                                        } else {
                                            var674 = parent4._level.map;
                                        }
                                        var676 = cast(null, Int);
                                        wid14 = var674.wid;
                                        var679 = var579 + var70 * var674.wid;
                                        if (var679 >= var674.fastSpots.length) {
                                            var682 = false;
                                        } else {
                                            fastSpots5 = cast var674.fastSpots;
                                            var685 = var674.fastSpots[var679];
                                            if (var685 != null) {
                                                if (var676 > 31) {
                                                    var689 = var685.high;
                                                } else {
                                                    var689 = var685.low;
                                                }
                                                var682 = var689 & 1 << var676 != 0;
                                            } else {
                                                var682 = false;
                                            }
                                        }
                                    } else {
                                        var682 = true;
                                    }
                                    if (!var682) {
                                        var462 = false;
                                        break;
                                    }
                                    var695 = var461 - var457;
                                    var461 = var695;
                                    if (var695 < 0) {
                                        var70 += var71;
                                        var461 += var454;
                                    }
                                }
                            }
                            var180 = var462;
                        }
                    } else {
                        var699 = var189;
                        var700 = var202;
                        var701 = var211;
                        var702 = var224;
                        if (false) {
                            var82 = parent4.isPositionEmptyWithoutOneWay;
                        } else {
                            var82 = parent4.isPositionEmpty;
                        }
                        if (var82(var189, var202) && var82(var211, var224)) {
                            var706 = var224 - var202;
                            var707 = var211 - var189;
                            var709 = (var706 < 0 ? -var706 : var706);
                            var711 = (var707 < 0 ? -var707 : var707);
                            var712 = var709 > var711;
                            if (var709 > var711) {
                                var699 = var202;
                                var700 = var189;
                                var701 = var224;
                                var702 = var211;
                            }
                            if (var701 < var699) {
                                var713 = var699;
                                var699 = var701;
                                var701 = var713;
                                var714 = var700;
                                var700 = var702;
                                var702 = var714;
                            }
                            var715 = var701 - var699;
                            var716 = var702 - var700;
                            var720 = Math.floor((var702 - var700 < 0 ? -var716 : var716));
                            var724 = Math.floor(var715 / 2.0);
                            var725 = var700;
                            var726 = (var700 < var702 ? 1 : -1);
                            var727 = true;
                            if (var712) {
                                var730 = var701 + 1;
                                for (var731 in var699...var730) {
                                    if (!var82(var725, var731)) {
                                        var727 = false;
                                        break;
                                    }
                                    var734 = var724 - var720;
                                    var724 = var734;
                                    if (var734 < 0) {
                                        var725 += var726;
                                        var724 += var715;
                                    }
                                }
                            } else {
                                var740 = var701 + 1;
                                for (var741 in var699...var740) {
                                    if (!var82(var741, var725)) {
                                        var727 = false;
                                        break;
                                    }
                                    var744 = var724 - var720;
                                    var724 = var744;
                                    if (var744 < 0) {
                                        var725 += var726;
                                        var724 += var715;
                                    }
                                }
                            }
                            var180 = var727;
                        } else {
                            var180 = false;
                        }
                    }
                }
            } else {
                var180 = false;
            }
            if (var180) {
                var e1Cd: tool.Cooldown = e1.cd;
                if (e1.cd.fastCheck.exists(-1908408320) && !e1.cd.fastCheck.exists(-1906311168 | (this.__uid & 2097151))) {
                    secondChoice = e1;
                } else {
                    this.target = e1;
                    e1Cd4 = e1.cd;
                    e1Cd2 = e1.cd;
                    var762 = 0.8 * e1.cd.baseFps;
                    fastCheck2 = e1Cd4.fastCheck;
                    if (e1Cd4.fastCheck.exists(-1908408320)) {
                        var766 = true;
                    } else {
                        var771 = Math.ffloor(var762 * 1000.0) / 1000.0;
                        fastCheck3 = e1Cd4.fastCheck;
                        get2 = e1Cd4.fastCheck.get(-1908408320);
                        if (get2 == null || !(var771 < get2.frames) || !false) {
                            if (var771 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cdList2 = cast e1Cd4.cdList;
                                    e1Cd4.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd4.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var771;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-1908408320, var771);
                                    fastCheck4 = e1Cd4.fastCheck;
                                    e1Cd4.fastCheck.set(-1908408320, cdInst);
                                    e1Cd4.cdList.push(cdInst);
                                }
                            }
                        }
                        var766 = false;
                    }
                    if (!var766) {
                        e1Cd5 = e1.cd;
                        var791 = this.__uid;
                        var794 = -1906311168 | (this.__uid & 2097151);
                        e1Cd3 = e1.cd;
                        var802 = Math.ffloor(0.8 * e1.cd.baseFps * 1000.0) / 1000.0;
                        fastCheck5 = e1Cd5.fastCheck;
                        get3 = e1Cd5.fastCheck.get(var794);
                        if (get3 == null || !(var802 < get3.frames) || !false) {
                            if (var802 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cdList3 = cast e1Cd5.cdList;
                                    e1Cd5.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    e1Cd5.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var802;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(var794, var802);
                                    fastCheck6 = e1Cd5.fastCheck;
                                    e1Cd5.fastCheck.set(var794, cdInst2);
                                    e1Cd5.cdList.push(cdInst2);
                                }
                            }
                        }
                    }
                    break;
                }
            }
        }
        if (this.target == null && secondChoice != null) {
            this.target = secondChoice;
        }
    }

    public override function onParentAttackResultReceived(a: tool.atk.AttackData): Void {
        if (this.life <= 0 || this.destroyed || !Std.is(this.parent, en.Hero)) {
            return;
        }
        super.onParentAttackResultReceived(a);
        if (a.isSuccess()) {
            this.depop();
        }
    }

    public override function fixedUpdate(): Void {
        var parent2: Entity;
        var target2: Entity;
        var var8: Float;
        var var106: Float;
        var var112: Float;
        var var125: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var23: String = "";
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var27: Bool;
        var parent3: Entity;
        var target3: Entity;
        var var36: Bool;
        var var34: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var178: Bool;
        var var187: Int;
        var var200: Int;
        var var209: Int;
        var var222: Int;
        var var223: Int;
        var var46: Int;
        var var47: Int;
        var var48: Int;
        var var225: LevelMap;
        var var39: LevelMap;
        var var54: Bool;
        var var311: LevelMap;
        var var313: Int;
        var var316: Int;
        var var57: Bool;
        var var58: SpotFlags;
        var var322: Int;
        var var328: LevelMap;
        var var52: LevelMap;
        var var60: Bool;
        var var419: LevelMap;
        var var421: Int;
        var var424: Int;
        var var61: Bool;
        var var429: SpotFlags;
        var var433: Int;
        var var438: Bool;
        var var441: Int;
        var var442: Int;
        var var444: Int;
        var var446: Int;
        var var447: Bool;
        var var448: Int;
        var var449: Int;
        var var450: Int;
        var var451: Int;
        var var453: Int;
        var var457: Int;
        var var65: Int;
        var var66: Int;
        var var458: Bool;
        var var68: Int;
        var var461: LevelMap;
        var wid2: Int;
        var var480: Bool;
        var wid3: Int;
        var var494: LevelMap;
        var var500: Array<Int>;
        var var501: Int;
        var var503: Int;
        var var505: Int;
        var var74: Bool;
        var var548: LevelMap;
        var var550: Int;
        var wid4: Int;
        var var553: Int;
        var var76: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var558: SpotFlags;
        var var562: Int;
        var var568: Int;
        var var574: Int;
        var var577: LevelMap;
        var wid5: Int;
        var var599: Bool;
        var wid6: Int;
        var var613: LevelMap;
        var var619: Array<Int>;
        var var620: Int;
        var var622: Int;
        var var624: Int;
        var var668: Bool;
        var var670: LevelMap;
        var var672: Int;
        var wid7: Int;
        var var675: Int;
        var var678: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var681: SpotFlags;
        var var685: Int;
        var var691: Int;
        var var695: Int;
        var var696: Int;
        var var697: Int;
        var var698: Int;
        var var77: ((Int, Int) -> Bool);
        var var702: Int;
        var var703: Int;
        var var705: Int;
        var var707: Int;
        var var708: Bool;
        var var709: Int;
        var var710: Int;
        var var711: Int;
        var var712: Int;
        var var716: Int;
        var var720: Int;
        var var721: Int;
        var var722: Int;
        var var723: Bool;
        var var726: Int;
        var var728: Bool;
        var var730: Int;
        var var736: Int;
        var var738: Bool;
        var var740: Int;
        var var745: Bool;
        var var773: Bool;
        var var774: Bool;
        var var796: Bool;
        var var801: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var820: Bool;
        var parent4: Entity;
        var target5: Entity;
        var target6: Entity;
        var parent5: Entity;
        var var878: Float;
        var parent6: Entity;
        var var883: Float;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var909: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var915: Float;
        var var918: Float;
        var farDist: Int;
        var a: Float;
        var dx2: Float;
        var var965: Float;
        var var973: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var85: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var1021: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var87: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var1071: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1075: Float;
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var1099: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1100: Float;
        var dy2: Float;
        var var1108: Float;
        var var1116: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps4: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item14: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var1165: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item15: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var96: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps5: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item17: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var1215: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1220: Float;
        var item18: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var1244: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1246: Float;
        var target7: Entity;
        var var1274: Int;
        var var1288: Int;
        var target8: Entity;
        var var1355: Bool;
        var var1335: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var1371: Bool;
        var var1380: Int;
        var var1393: Int;
        var var1402: Int;
        var var1415: Int;
        var var1416: Int;
        var var1417: Int;
        var var1418: Int;
        var var1419: Int;
        var var1421: LevelMap;
        var var1457: LevelMap;
        var var1512: Bool;
        var var1514: LevelMap;
        var var1516: Int;
        var var1519: Int;
        var var1522: Bool;
        var var1525: SpotFlags;
        var var1529: Int;
        var var1535: LevelMap;
        var var1571: LevelMap;
        var var1626: Bool;
        var var1628: LevelMap;
        var var1630: Int;
        var var1633: Int;
        var var1636: Bool;
        var var1639: SpotFlags;
        var var1643: Int;
        var var1649: Bool;
        var var1652: Int;
        var var1653: Int;
        var var1655: Int;
        var var1657: Int;
        var var1658: Bool;
        var var1659: Int;
        var var1660: Int;
        var var1661: Int;
        var var1662: Int;
        var var1666: Int;
        var var1670: Int;
        var var1671: Int;
        var var1672: Int;
        var var1673: Bool;
        var var1676: Int;
        var var1679: LevelMap;
        var wid8: Int;
        var var1701: Bool;
        var wid9: Int;
        var var1715: LevelMap;
        var var1721: Array<Int>;
        var var1722: Int;
        var var1724: Int;
        var var1726: Int;
        var var103: Bool;
        var var1771: LevelMap;
        var var1773: Int;
        var wid10: Int;
        var var1776: Int;
        var var104: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1781: SpotFlags;
        var var1785: Int;
        var var1791: Int;
        var var1797: Int;
        var var1800: LevelMap;
        var wid11: Int;
        var var1822: Bool;
        var wid12: Int;
        var var1836: LevelMap;
        var var1842: Array<Int>;
        var var1843: Int;
        var var1845: Int;
        var var1847: Int;
        var var1891: Bool;
        var var1893: LevelMap;
        var var1895: Int;
        var wid13: Int;
        var var1898: Int;
        var var1901: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1904: SpotFlags;
        var var1908: Int;
        var var1914: Int;
        var var1918: Int;
        var var1919: Int;
        var var1920: Int;
        var var1921: Int;
        var var1922: ((Int, Int) -> Bool);
        var var1926: Int;
        var var1927: Int;
        var var1929: Int;
        var var1931: Int;
        var var1932: Bool;
        var var1933: Int;
        var var1934: Int;
        var var1935: Int;
        var var1936: Int;
        var var1940: Int;
        var var1944: Int;
        var var1945: Int;
        var var1946: Int;
        var var1947: Bool;
        var var1950: Int;
        var var1952: Bool;
        var var1954: Int;
        var var1960: Int;
        var var1962: Bool;
        var var1964: Int;
        super.fixedUpdate();
        if (this.target != null) {
            if (!this._level.game.hasCinematic()) {
                parent2 = this.parent;
                target2 = this.target;
                if (target2 == null) {
                    var8 = 99999.0;
                } else {
                    if (target2 == null) {
                        var106 = 99999.0;
                    } else {
                        var112 = parent2.cx + parent2.xr - (target2.cx + target2.xr);
                        var125 = parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei - (target2.cy + target2.yr - 0.020833333333333332 * target2.hei);
                        var106 = var112 * var112 + var125 * var125;
                    }
                    var8 = Math.sqrt(var106);
                }
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam1985):
                                var23 = enumParam1985;
                            case Active(enumParam1986):
                                var23 = enumParam1986;
                            case Talisman(enumParam1987):
                                var23 = enumParam1987;
                            case BagItem(enumParam1988):
                                var23 = enumParam1988;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam1989):
                                var23 = enumParam1989;
                            case PreciousLoot(enumParam1990):
                                var23 = enumParam1990;
                            case Meta(enumParam1991):
                                var23 = enumParam1991;
                            case Perk(enumParam1992):
                                var23 = enumParam1992;
                            case Skin(enumParam1993):
                                var23 = enumParam1993;
                            case Head(enumParam1994):
                                var23 = enumParam1994;
                            case Aspect(enumParam1995):
                                var23 = enumParam1995;
                            case BossRushStatueUnlock(enumParam1996):
                                var23 = enumParam1996;
                        }
                        item3._itemData = dataItem.byId.get(var23);
                    }
                    var26 = item3._itemData;
                    this._baseInfCache = var26;
                } else {
                    var26 = this._baseInfCache;
                }
                var27 = var8 > cast(var26.props.range, Float) * 1.33;
            } else {
                var27 = true;
            }
            if (!var27) {
                parent3 = this.parent;
                target3 = this.target;
                if (!Std.is(target3, en.inter.Door) && !Std.is(target3, en.active.EtheralDoorSocle)) {
                    var36 = false;
                } else {
                    if (parent3._level == null) {
                        var34 = null;
                    } else {
                        var34 = parent3._level.map;
                    }
                    cx2 = target3.cx;
                    cy2 = target3.cy;
                    var36 = cx2 < 0 || cx2 >= var34.wid || cy2 < 0 || cy2 >= var34.hei || var34.collisions[cx2 + cy2 * var34.wid] & 1 != 0;
                }
                if (var36) {
                    var178 = parent3.sightCheckCase(target3.cx - 1, target3.cy, false, null) || parent3.sightCheckCase(target3.cx + 1, target3.cy, false, null);
                } else {
                    var187 = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
                    var200 = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
                    var209 = Std.int((target3.cx + target3.xr) * 24.0 / 24.0);
                    var222 = Std.int(((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5) / 24.0);
                    if (null != null) {
                        var223 = var187;
                        var46 = var200;
                        var47 = var209;
                        var48 = var222;
                        if (parent3._level == null) {
                            var225 = null;
                        } else {
                            var225 = parent3._level.map;
                        }
                        if (var187 >= 0 && var187 < var225.wid && var200 >= 0 && var200 < var225.hei) {
                            if (var187 < 0 || var187 >= var225.wid || var200 < 0 || var200 >= var225.hei || var225.collisions[var187 + var200 * var225.wid] & 1 != 0 && var225.collisions[var187 + var200 * var225.wid] & 4 == 0) {
                                if (false) {
                                    if (parent3._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = parent3._level.map;
                                    }
                                    if (var187 >= 0 && var187 < var39.wid && var200 >= 0 && var200 < var39.hei) {
                                        if (var39.collisions[var187 + var200 * var39.wid] & 8 != 0) {
                                            if (var187 < 0 || var187 >= var39.wid || var200 + 1 < 0 || var200 + 1 >= var39.hei || var39.collisions[var187 + (var200 + 1) * var39.wid] & 1 != 0) {
                                                var54 = var187 >= 0 && var187 < var39.wid && var200 - 1 >= 0 && var200 - 1 < var39.hei && var39.collisions[var187 + (var200 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var54 = true;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = true;
                            }
                        } else {
                            if (false) {
                                if (parent3._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = parent3._level.map;
                                }
                                if (var187 >= 0 && var187 < var39.wid && var200 >= 0 && var200 < var39.hei) {
                                    if (var39.collisions[var187 + var200 * var39.wid] & 8 != 0) {
                                        if (var187 < 0 || var187 >= var39.wid || var200 + 1 < 0 || var200 + 1 >= var39.hei || var39.collisions[var187 + (var200 + 1) * var39.wid] & 1 != 0) {
                                            var54 = var187 >= 0 && var187 < var39.wid && var200 - 1 >= 0 && var200 - 1 < var39.hei && var39.collisions[var187 + (var200 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = false;
                            }
                        }
                        if (!var54) {
                            if (parent3._level == null) {
                                var311 = null;
                            } else {
                                var311 = parent3._level.map;
                            }
                            var313 = cast(null, Int);
                            var316 = var187 + var200 * var311.wid;
                            if (var316 >= var311.fastSpots.length) {
                                var57 = false;
                            } else {
                                var58 = var311.fastSpots[var316];
                                if (var58 != null) {
                                    if (var313 > 31) {
                                        var322 = var58.high;
                                    } else {
                                        var322 = var58.low;
                                    }
                                    var57 = var322 & 1 << var313 != 0;
                                } else {
                                    var57 = false;
                                }
                            }
                        } else {
                            var57 = true;
                        }
                        if (var57) {
                            if (parent3._level == null) {
                                var328 = null;
                            } else {
                                var328 = parent3._level.map;
                            }
                            if (var209 >= 0 && var209 < var328.wid && var222 >= 0 && var222 < var328.hei) {
                                if (var209 < 0 || var209 >= var328.wid || var222 < 0 || var222 >= var328.hei || var328.collisions[var209 + var222 * var328.wid] & 1 != 0 && var328.collisions[var209 + var222 * var328.wid] & 4 == 0) {
                                    if (false) {
                                        if (parent3._level == null) {
                                            var52 = null;
                                        } else {
                                            var52 = parent3._level.map;
                                        }
                                        if (var209 >= 0 && var209 < var52.wid && var222 >= 0 && var222 < var52.hei) {
                                            if (var52.collisions[var209 + var222 * var52.wid] & 8 != 0) {
                                                if (var209 < 0 || var209 >= var52.wid || var222 + 1 < 0 || var222 + 1 >= var52.hei || var52.collisions[var209 + (var222 + 1) * var52.wid] & 1 != 0) {
                                                    var60 = var209 >= 0 && var209 < var52.wid && var222 - 1 >= 0 && var222 - 1 < var52.hei && var52.collisions[var209 + (var222 - 1) * var52.wid] & 512 != 0;
                                                } else {
                                                    var60 = true;
                                                }
                                            } else {
                                                var60 = false;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                            } else {
                                if (false) {
                                    if (parent3._level == null) {
                                        var52 = null;
                                    } else {
                                        var52 = parent3._level.map;
                                    }
                                    if (var209 >= 0 && var209 < var52.wid && var222 >= 0 && var222 < var52.hei) {
                                        if (var52.collisions[var209 + var222 * var52.wid] & 8 != 0) {
                                            if (var209 < 0 || var209 >= var52.wid || var222 + 1 < 0 || var222 + 1 >= var52.hei || var52.collisions[var209 + (var222 + 1) * var52.wid] & 1 != 0) {
                                                var60 = var209 >= 0 && var209 < var52.wid && var222 - 1 >= 0 && var222 - 1 < var52.hei && var52.collisions[var209 + (var222 - 1) * var52.wid] & 512 != 0;
                                            } else {
                                                var60 = true;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = false;
                                }
                            }
                            if (!var60) {
                                if (parent3._level == null) {
                                    var419 = null;
                                } else {
                                    var419 = parent3._level.map;
                                }
                                var421 = cast(null, Int);
                                var424 = var209 + var222 * var419.wid;
                                if (var424 >= var419.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var429 = var419.fastSpots[var424];
                                    if (var429 != null) {
                                        if (var421 > 31) {
                                            var433 = var429.high;
                                        } else {
                                            var433 = var429.low;
                                        }
                                        var61 = var433 & 1 << var421 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            var438 = !var61;
                        } else {
                            var438 = true;
                        }
                        if (var438) {
                            var178 = false;
                        } else {
                            var441 = var222 - var200;
                            var442 = var209 - var187;
                            var444 = (var441 < 0 ? -var441 : var441);
                            var446 = (var442 < 0 ? -var442 : var442);
                            var447 = var444 > var446;
                            if (var444 > var446) {
                                var223 = var200;
                                var46 = var187;
                                var47 = var222;
                                var48 = var209;
                            }
                            if (var47 < var223) {
                                var448 = var223;
                                var223 = var47;
                                var47 = var448;
                                var449 = var46;
                                var46 = var48;
                                var48 = var449;
                            }
                            var450 = var47 - var223;
                            var451 = var48 - var46;
                            var453 = Math.floor((var48 - var46 < 0 ? -var451 : var451));
                            var457 = Math.floor(var450 / 2.0);
                            var65 = var46;
                            var66 = (var46 < var48 ? 1 : -1);
                            var458 = true;
                            if (var447) {
                                var68 = var47 + 1;
                                for (var459 in var223...var68) {
                                    if (parent3._level == null) {
                                        var461 = null;
                                    } else {
                                        var461 = parent3._level.map;
                                    }
                                    if (var65 >= 0 && var65 < var461.wid && var459 >= 0 && var459 < var461.hei) {
                                        if (var65 >= 0 && var65 < var461.wid && var459 >= 0 && var459 < var461.hei) {
                                            wid2 = var461.wid;
                                            var480 = var461.collisions[var65 + var459 * var461.wid] & 1 != 0;
                                        } else {
                                            var480 = true;
                                        }
                                        if (var480) {
                                            wid3 = var461.wid;
                                            if (var461.collisions[var65 + var459 * var461.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent3._level == null) {
                                                        var494 = null;
                                                    } else {
                                                        var494 = parent3._level.map;
                                                    }
                                                    if (var65 >= 0 && var65 < var494.wid && var459 >= 0 && var459 < var494.hei) {
                                                        var500 = var494.collisions;
                                                        var501 = var494.wid;
                                                        var503 = var65 + var459 * var501;
                                                        var505 = var500[var503];
                                                        if (var505 & 8 != 0) {
                                                            if (var65 < 0 || var65 >= var494.wid || var459 + 1 < 0 || var459 + 1 >= var494.hei || var494.collisions[var65 + (var459 + 1) * var494.wid] & 1 != 0) {
                                                                var74 = var65 >= 0 && var65 < var494.wid && var459 - 1 >= 0 && var459 - 1 < var494.hei && var494.collisions[var65 + (var459 - 1) * var494.wid] & 512 != 0;
                                                            } else {
                                                                var74 = true;
                                                            }
                                                        } else {
                                                            var74 = false;
                                                        }
                                                    } else {
                                                        var74 = false;
                                                    }
                                                } else {
                                                    var74 = false;
                                                }
                                            } else {
                                                var74 = true;
                                            }
                                        } else {
                                            var74 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent3._level == null) {
                                                var494 = null;
                                            } else {
                                                var494 = parent3._level.map;
                                            }
                                            if (var65 >= 0 && var65 < var494.wid && var459 >= 0 && var459 < var494.hei) {
                                                var500 = var494.collisions;
                                                var501 = var494.wid;
                                                var503 = var65 + var459 * var501;
                                                var505 = var500[var503];
                                                if (var505 & 8 != 0) {
                                                    if (var65 < 0 || var65 >= var494.wid || var459 + 1 < 0 || var459 + 1 >= var494.hei || var494.collisions[var65 + (var459 + 1) * var494.wid] & 1 != 0) {
                                                        var74 = var65 >= 0 && var65 < var494.wid && var459 - 1 >= 0 && var459 - 1 < var494.hei && var494.collisions[var65 + (var459 - 1) * var494.wid] & 512 != 0;
                                                    } else {
                                                        var74 = true;
                                                    }
                                                } else {
                                                    var74 = false;
                                                }
                                            } else {
                                                var74 = false;
                                            }
                                        } else {
                                            var74 = false;
                                        }
                                    }
                                    if (!var74) {
                                        if (parent3._level == null) {
                                            var548 = null;
                                        } else {
                                            var548 = parent3._level.map;
                                        }
                                        var550 = cast(null, Int);
                                        wid4 = var548.wid;
                                        var553 = var65 + var459 * var548.wid;
                                        if (var553 >= var548.fastSpots.length) {
                                            var76 = false;
                                        } else {
                                            fastSpots2 = cast var548.fastSpots;
                                            var558 = var548.fastSpots[var553];
                                            if (var558 != null) {
                                                if (var550 > 31) {
                                                    var562 = var558.high;
                                                } else {
                                                    var562 = var558.low;
                                                }
                                                var76 = var562 & 1 << var550 != 0;
                                            } else {
                                                var76 = false;
                                            }
                                        }
                                    } else {
                                        var76 = true;
                                    }
                                    if (!var76) {
                                        var458 = false;
                                        break;
                                    }
                                    var568 = var457 - var453;
                                    var457 = var568;
                                    if (var568 < 0) {
                                        var65 += var66;
                                        var457 += var450;
                                    }
                                }
                            } else {
                                var574 = var47 + 1;
                                for (var575 in var223...var574) {
                                    if (parent3._level == null) {
                                        var577 = null;
                                    } else {
                                        var577 = parent3._level.map;
                                    }
                                    if (var575 >= 0 && var575 < var577.wid && var65 >= 0 && var65 < var577.hei) {
                                        if (var575 >= 0 && var575 < var577.wid && var65 >= 0 && var65 < var577.hei) {
                                            wid5 = var577.wid;
                                            var599 = var577.collisions[var575 + var65 * var577.wid] & 1 != 0;
                                        } else {
                                            var599 = true;
                                        }
                                        if (var599) {
                                            wid6 = var577.wid;
                                            if (var577.collisions[var575 + var65 * var577.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent3._level == null) {
                                                        var613 = null;
                                                    } else {
                                                        var613 = parent3._level.map;
                                                    }
                                                    if (var575 >= 0 && var575 < var613.wid && var65 >= 0 && var65 < var613.hei) {
                                                        var619 = var613.collisions;
                                                        var620 = var613.wid;
                                                        var622 = var575 + var65 * var620;
                                                        var624 = var619[var622];
                                                        if (var624 & 8 != 0) {
                                                            if (var575 < 0 || var575 >= var613.wid || var65 + 1 < 0 || var65 + 1 >= var613.hei || var613.collisions[var575 + (var65 + 1) * var613.wid] & 1 != 0) {
                                                                var668 = var575 >= 0 && var575 < var613.wid && var65 - 1 >= 0 && var65 - 1 < var613.hei && var613.collisions[var575 + (var65 - 1) * var613.wid] & 512 != 0;
                                                            } else {
                                                                var668 = true;
                                                            }
                                                        } else {
                                                            var668 = false;
                                                        }
                                                    } else {
                                                        var668 = false;
                                                    }
                                                } else {
                                                    var668 = false;
                                                }
                                            } else {
                                                var668 = true;
                                            }
                                        } else {
                                            var668 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent3._level == null) {
                                                var613 = null;
                                            } else {
                                                var613 = parent3._level.map;
                                            }
                                            if (var575 >= 0 && var575 < var613.wid && var65 >= 0 && var65 < var613.hei) {
                                                var619 = var613.collisions;
                                                var620 = var613.wid;
                                                var622 = var575 + var65 * var620;
                                                var624 = var619[var622];
                                                if (var624 & 8 != 0) {
                                                    if (var575 < 0 || var575 >= var613.wid || var65 + 1 < 0 || var65 + 1 >= var613.hei || var613.collisions[var575 + (var65 + 1) * var613.wid] & 1 != 0) {
                                                        var668 = var575 >= 0 && var575 < var613.wid && var65 - 1 >= 0 && var65 - 1 < var613.hei && var613.collisions[var575 + (var65 - 1) * var613.wid] & 512 != 0;
                                                    } else {
                                                        var668 = true;
                                                    }
                                                } else {
                                                    var668 = false;
                                                }
                                            } else {
                                                var668 = false;
                                            }
                                        } else {
                                            var668 = false;
                                        }
                                    }
                                    if (!var668) {
                                        if (parent3._level == null) {
                                            var670 = null;
                                        } else {
                                            var670 = parent3._level.map;
                                        }
                                        var672 = cast(null, Int);
                                        wid7 = var670.wid;
                                        var675 = var575 + var65 * var670.wid;
                                        if (var675 >= var670.fastSpots.length) {
                                            var678 = false;
                                        } else {
                                            fastSpots3 = cast var670.fastSpots;
                                            var681 = var670.fastSpots[var675];
                                            if (var681 != null) {
                                                if (var672 > 31) {
                                                    var685 = var681.high;
                                                } else {
                                                    var685 = var681.low;
                                                }
                                                var678 = var685 & 1 << var672 != 0;
                                            } else {
                                                var678 = false;
                                            }
                                        }
                                    } else {
                                        var678 = true;
                                    }
                                    if (!var678) {
                                        var458 = false;
                                        break;
                                    }
                                    var691 = var457 - var453;
                                    var457 = var691;
                                    if (var691 < 0) {
                                        var65 += var66;
                                        var457 += var450;
                                    }
                                }
                            }
                            var178 = var458;
                        }
                    } else {
                        var695 = var187;
                        var696 = var200;
                        var697 = var209;
                        var698 = var222;
                        if (false) {
                            var77 = parent3.isPositionEmptyWithoutOneWay;
                        } else {
                            var77 = parent3.isPositionEmpty;
                        }
                        if (var77(var187, var200) && var77(var209, var222)) {
                            var702 = var222 - var200;
                            var703 = var209 - var187;
                            var705 = (var702 < 0 ? -var702 : var702);
                            var707 = (var703 < 0 ? -var703 : var703);
                            var708 = var705 > var707;
                            if (var705 > var707) {
                                var695 = var200;
                                var696 = var187;
                                var697 = var222;
                                var698 = var209;
                            }
                            if (var697 < var695) {
                                var709 = var695;
                                var695 = var697;
                                var697 = var709;
                                var710 = var696;
                                var696 = var698;
                                var698 = var710;
                            }
                            var711 = var697 - var695;
                            var712 = var698 - var696;
                            var716 = Math.floor((var698 - var696 < 0 ? -var712 : var712));
                            var720 = Math.floor(var711 / 2.0);
                            var721 = var696;
                            var722 = (var696 < var698 ? 1 : -1);
                            var723 = true;
                            if (var708) {
                                var726 = var697 + 1;
                                for (var727 in var695...var726) {
                                    var728 = var77(var721, var727);
                                    if (!var728) {
                                        var723 = false;
                                        break;
                                    }
                                    var730 = var720 - var716;
                                    var720 = var730;
                                    if (var730 < 0) {
                                        var721 += var722;
                                        var720 += var711;
                                    }
                                }
                            } else {
                                var736 = var697 + 1;
                                for (var737 in var695...var736) {
                                    var738 = var77(var737, var721);
                                    if (!var738) {
                                        var723 = false;
                                        break;
                                    }
                                    var740 = var720 - var716;
                                    var720 = var740;
                                    if (var740 < 0) {
                                        var721 += var722;
                                        var720 += var711;
                                    }
                                }
                            }
                            var178 = var723;
                        } else {
                            var178 = false;
                        }
                    }
                }
                var745 = !var178;
            } else {
                var745 = true;
            }
        } else {
            var745 = false;
        }
        if (var745) {
            this.target = null;
        }
        if (this.target != null) {
            var target4: Entity = this.target;
            if (target4.life > 0 && !target4.destroyed && Std.is(target4, en.Mob) && target4.canBeHitBy(this.parent)) {
                var773 = target4.affects[28].length <= 0 && target4.affects[76].length <= 0;
            } else {
                var773 = false;
            }
            var774 = !var773;
        } else {
            var774 = false;
        }
        if (var774) {
            this.target = null;
        }
        if (this.target != null && this.target.cd.fastCheck.exists(-1908408320) && !this.target.cd.fastCheck.exists(-1906311168 | (this.__uid & 2097151))) {
            var cd2: tool.Cooldown = this.cd;
            var var792: Float = 0.3 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1904214016)) {
                var796 = true;
            } else {
                var801 = Math.ffloor(var792 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1904214016);
                if (get2 == null || !(var801 < get2.frames) || !false) {
                    if (var801 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var801;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1904214016, var801);
                            cd2.fastCheck.set(-1904214016, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var796 = false;
            }
            var820 = !var796;
        } else {
            var820 = false;
        }
        if (var820) {
            this.initTarget();
        }
        if (!super.aiLocked()) {
            if (this.target != null) {
                parent4 = this.parent;
                target5 = this.target;
                target6 = this.target;
                this.tx = ((parent4.cx + parent4.xr) * 24.0 + (target5.cx + target5.xr) * 24.0) * 0.5 + this.petIdx * 24;
                this.ty = (target6.cy + target6.yr) * 24.0 - 60.0;
            } else {
                parent5 = this.parent;
                var878 = (parent5.cx + parent5.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1) + this.petIdx * 24;
                parent6 = this.parent;
                var883 = parent6.cy + parent6.yr;
                if (this._baseInfCache == null) {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam1997):
                                var23 = enumParam1997;
                            case Active(enumParam1998):
                                var23 = enumParam1998;
                            case Talisman(enumParam1999):
                                var23 = enumParam1999;
                            case BagItem(enumParam2000):
                                var23 = enumParam2000;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam2001):
                                var23 = enumParam2001;
                            case PreciousLoot(enumParam2002):
                                var23 = enumParam2002;
                            case Meta(enumParam2003):
                                var23 = enumParam2003;
                            case Perk(enumParam2004):
                                var23 = enumParam2004;
                            case Skin(enumParam2005):
                                var23 = enumParam2005;
                            case Head(enumParam2006):
                                var23 = enumParam2006;
                            case Aspect(enumParam2007):
                                var23 = enumParam2007;
                            case BossRushStatueUnlock(enumParam2008):
                                var23 = enumParam2008;
                        }
                        item4._itemData = dataItem2.byId.get(var23);
                    }
                    var909 = item4._itemData;
                    this._baseInfCache = var909;
                } else {
                    var909 = this._baseInfCache;
                }
                var915 = var883 * 24.0 - cast(var909.props.distance, Float) * 24.0;
                var918 = Math.random() * 20.0;
                this.tx = var878;
                this.ty = var915 - var918 + (this.petIdx : Int) % 2 * -24;
            }
            var var932: Float = (this.cx + this.xr) * 24.0;
            var var938: Float = (this.cy + this.yr) * 24.0;
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var d: Float = Math.sqrt((var932 - tx2) * (var932 - tx2) + (var938 - ty2) * (var938 - ty2));
            if (d > 5.0) {
                farDist = 240;
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                dx2 = this.dx;
                var965 = Math.cos(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        var973 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item5 = this.item;
                            if (item5._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = item5.kind;
                                switch (kind4) {
                                    case Weapon(enumParam2009):
                                        var23 = enumParam2009;
                                    case Active(enumParam2010):
                                        var23 = enumParam2010;
                                    case Talisman(enumParam2011):
                                        var23 = enumParam2011;
                                    case BagItem(enumParam2012):
                                        var23 = enumParam2012;
                                    case __D_Passive:
                                        var23 = null;
                                    case Consumable(enumParam2013):
                                        var23 = enumParam2013;
                                    case PreciousLoot(enumParam2014):
                                        var23 = enumParam2014;
                                    case Meta(enumParam2015):
                                        var23 = enumParam2015;
                                    case Perk(enumParam2016):
                                        var23 = enumParam2016;
                                    case Skin(enumParam2017):
                                        var23 = enumParam2017;
                                    case Head(enumParam2018):
                                        var23 = enumParam2018;
                                    case Aspect(enumParam2019):
                                        var23 = enumParam2019;
                                    case BossRushStatueUnlock(enumParam2020):
                                        var23 = enumParam2020;
                                }
                                item5._itemData = dataItem3.byId.get(var23);
                            }
                            var85 = item5._itemData;
                            this._baseInfCache = var85;
                        } else {
                            var85 = this._baseInfCache;
                        }
                        commonProps2 = var85.commonProps;
                        item6 = (commonProps2 : Data.Item_commonProps).item;
                        if (item6 == null) {
                            if (this._baseInfCache == null) {
                                item7 = this.item;
                                if (item7._itemData == null) {
                                    dataItem4 = Data.item;
                                    kind5 = item7.kind;
                                    switch (kind5) {
                                        case Weapon(enumParam2021):
                                            var23 = enumParam2021;
                                        case Active(enumParam2022):
                                            var23 = enumParam2022;
                                        case Talisman(enumParam2023):
                                            var23 = enumParam2023;
                                        case BagItem(enumParam2024):
                                            var23 = enumParam2024;
                                        case __D_Passive:
                                            var23 = null;
                                        case Consumable(enumParam2025):
                                            var23 = enumParam2025;
                                        case PreciousLoot(enumParam2026):
                                            var23 = enumParam2026;
                                        case Meta(enumParam2027):
                                            var23 = enumParam2027;
                                        case Perk(enumParam2028):
                                            var23 = enumParam2028;
                                        case Skin(enumParam2029):
                                            var23 = enumParam2029;
                                        case Head(enumParam2030):
                                            var23 = enumParam2030;
                                        case Aspect(enumParam2031):
                                            var23 = enumParam2031;
                                        case BossRushStatueUnlock(enumParam2032):
                                            var23 = enumParam2032;
                                    }
                                    item7._itemData = dataItem4.byId.get(var23);
                                }
                                var1021 = item7._itemData;
                                this._baseInfCache = var1021;
                                var973 = var1021;
                            } else {
                                var973 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item8 = this.item;
                                if (item8._itemData == null) {
                                    dataItem5 = Data.item;
                                    kind6 = item8.kind;
                                    switch (kind6) {
                                        case Weapon(enumParam2033):
                                            var23 = enumParam2033;
                                        case Active(enumParam2034):
                                            var23 = enumParam2034;
                                        case Talisman(enumParam2035):
                                            var23 = enumParam2035;
                                        case BagItem(enumParam2036):
                                            var23 = enumParam2036;
                                        case __D_Passive:
                                            var23 = null;
                                        case Consumable(enumParam2037):
                                            var23 = enumParam2037;
                                        case PreciousLoot(enumParam2038):
                                            var23 = enumParam2038;
                                        case Meta(enumParam2039):
                                            var23 = enumParam2039;
                                        case Perk(enumParam2040):
                                            var23 = enumParam2040;
                                        case Skin(enumParam2041):
                                            var23 = enumParam2041;
                                        case Head(enumParam2042):
                                            var23 = enumParam2042;
                                        case Aspect(enumParam2043):
                                            var23 = enumParam2043;
                                        case BossRushStatueUnlock(enumParam2044):
                                            var23 = enumParam2044;
                                    }
                                    item8._itemData = dataItem5.byId.get(var23);
                                }
                                var87 = item8._itemData;
                                this._baseInfCache = var87;
                            } else {
                                var87 = this._baseInfCache;
                            }
                            commonProps3 = var87.commonProps;
                            item9 = (commonProps3 : Data.Item_commonProps).item;
                            this._buffedInfCache = item9;
                            var973 = item9;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item10 = this.item;
                        if (item10._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = item10.kind;
                            switch (kind7) {
                                case Weapon(enumParam2045):
                                    var23 = enumParam2045;
                                case Active(enumParam2046):
                                    var23 = enumParam2046;
                                case Talisman(enumParam2047):
                                    var23 = enumParam2047;
                                case BagItem(enumParam2048):
                                    var23 = enumParam2048;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam2049):
                                    var23 = enumParam2049;
                                case PreciousLoot(enumParam2050):
                                    var23 = enumParam2050;
                                case Meta(enumParam2051):
                                    var23 = enumParam2051;
                                case Perk(enumParam2052):
                                    var23 = enumParam2052;
                                case Skin(enumParam2053):
                                    var23 = enumParam2053;
                                case Head(enumParam2054):
                                    var23 = enumParam2054;
                                case Aspect(enumParam2055):
                                    var23 = enumParam2055;
                                case BossRushStatueUnlock(enumParam2056):
                                    var23 = enumParam2056;
                            }
                            item10._itemData = dataItem6.byId.get(var23);
                        }
                        var1071 = item10._itemData;
                        this._baseInfCache = var1071;
                        var973 = var1071;
                    } else {
                        var973 = this._baseInfCache;
                    }
                }
                var1075 = var965 * cast(var973.props.speed, Float);
                if (this._baseInfCache == null) {
                    item11 = this.item;
                    if (item11._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = item11.kind;
                        switch (kind8) {
                            case Weapon(enumParam2057):
                                var23 = enumParam2057;
                            case Active(enumParam2058):
                                var23 = enumParam2058;
                            case Talisman(enumParam2059):
                                var23 = enumParam2059;
                            case BagItem(enumParam2060):
                                var23 = enumParam2060;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam2061):
                                var23 = enumParam2061;
                            case PreciousLoot(enumParam2062):
                                var23 = enumParam2062;
                            case Meta(enumParam2063):
                                var23 = enumParam2063;
                            case Perk(enumParam2064):
                                var23 = enumParam2064;
                            case Skin(enumParam2065):
                                var23 = enumParam2065;
                            case Head(enumParam2066):
                                var23 = enumParam2066;
                            case Aspect(enumParam2067):
                                var23 = enumParam2067;
                            case BossRushStatueUnlock(enumParam2068):
                                var23 = enumParam2068;
                        }
                        item11._itemData = dataItem7.byId.get(var23);
                    }
                    var1099 = item11._itemData;
                    this._baseInfCache = var1099;
                } else {
                    var1099 = this._baseInfCache;
                }
                var1100 = d / farDist;
                this.dx = dx2 + var1075 * (1.0 + cast(var1099.props.bonus, Float) * (var1100 < 0.0 ? 0.0 : (var1100 > 1.0 ? 1.0 : var1100)));
                dy2 = this.dy;
                var1108 = Math.sin(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        var1116 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item12 = this.item;
                            if (item12._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = item12.kind;
                                switch (kind9) {
                                    case Weapon(enumParam2069):
                                        var23 = enumParam2069;
                                    case Active(enumParam2070):
                                        var23 = enumParam2070;
                                    case Talisman(enumParam2071):
                                        var23 = enumParam2071;
                                    case BagItem(enumParam2072):
                                        var23 = enumParam2072;
                                    case __D_Passive:
                                        var23 = null;
                                    case Consumable(enumParam2073):
                                        var23 = enumParam2073;
                                    case PreciousLoot(enumParam2074):
                                        var23 = enumParam2074;
                                    case Meta(enumParam2075):
                                        var23 = enumParam2075;
                                    case Perk(enumParam2076):
                                        var23 = enumParam2076;
                                    case Skin(enumParam2077):
                                        var23 = enumParam2077;
                                    case Head(enumParam2078):
                                        var23 = enumParam2078;
                                    case Aspect(enumParam2079):
                                        var23 = enumParam2079;
                                    case BossRushStatueUnlock(enumParam2080):
                                        var23 = enumParam2080;
                                }
                                item12._itemData = dataItem8.byId.get(var23);
                            }
                            var95 = item12._itemData;
                            this._baseInfCache = var95;
                        } else {
                            var95 = this._baseInfCache;
                        }
                        commonProps4 = var95.commonProps;
                        item13 = (commonProps4 : Data.Item_commonProps).item;
                        if (item13 == null) {
                            if (this._baseInfCache == null) {
                                item14 = this.item;
                                if (item14._itemData == null) {
                                    dataItem9 = Data.item;
                                    kind10 = item14.kind;
                                    switch (kind10) {
                                        case Weapon(enumParam2081):
                                            var23 = enumParam2081;
                                        case Active(enumParam2082):
                                            var23 = enumParam2082;
                                        case Talisman(enumParam2083):
                                            var23 = enumParam2083;
                                        case BagItem(enumParam2084):
                                            var23 = enumParam2084;
                                        case __D_Passive:
                                            var23 = null;
                                        case Consumable(enumParam2085):
                                            var23 = enumParam2085;
                                        case PreciousLoot(enumParam2086):
                                            var23 = enumParam2086;
                                        case Meta(enumParam2087):
                                            var23 = enumParam2087;
                                        case Perk(enumParam2088):
                                            var23 = enumParam2088;
                                        case Skin(enumParam2089):
                                            var23 = enumParam2089;
                                        case Head(enumParam2090):
                                            var23 = enumParam2090;
                                        case Aspect(enumParam2091):
                                            var23 = enumParam2091;
                                        case BossRushStatueUnlock(enumParam2092):
                                            var23 = enumParam2092;
                                    }
                                    item14._itemData = dataItem9.byId.get(var23);
                                }
                                var1165 = item14._itemData;
                                this._baseInfCache = var1165;
                                var1116 = var1165;
                            } else {
                                var1116 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item15 = this.item;
                                if (item15._itemData == null) {
                                    dataItem10 = Data.item;
                                    kind11 = item15.kind;
                                    switch (kind11) {
                                        case Weapon(enumParam2093):
                                            var23 = enumParam2093;
                                        case Active(enumParam2094):
                                            var23 = enumParam2094;
                                        case Talisman(enumParam2095):
                                            var23 = enumParam2095;
                                        case BagItem(enumParam2096):
                                            var23 = enumParam2096;
                                        case __D_Passive:
                                            var23 = null;
                                        case Consumable(enumParam2097):
                                            var23 = enumParam2097;
                                        case PreciousLoot(enumParam2098):
                                            var23 = enumParam2098;
                                        case Meta(enumParam2099):
                                            var23 = enumParam2099;
                                        case Perk(enumParam2100):
                                            var23 = enumParam2100;
                                        case Skin(enumParam2101):
                                            var23 = enumParam2101;
                                        case Head(enumParam2102):
                                            var23 = enumParam2102;
                                        case Aspect(enumParam2103):
                                            var23 = enumParam2103;
                                        case BossRushStatueUnlock(enumParam2104):
                                            var23 = enumParam2104;
                                    }
                                    item15._itemData = dataItem10.byId.get(var23);
                                }
                                var96 = item15._itemData;
                                this._baseInfCache = var96;
                            } else {
                                var96 = this._baseInfCache;
                            }
                            commonProps5 = var96.commonProps;
                            item16 = (commonProps5 : Data.Item_commonProps).item;
                            this._buffedInfCache = item16;
                            var1116 = item16;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item17 = this.item;
                        if (item17._itemData == null) {
                            dataItem11 = Data.item;
                            kind12 = item17.kind;
                            switch (kind12) {
                                case Weapon(enumParam2105):
                                    var23 = enumParam2105;
                                case Active(enumParam2106):
                                    var23 = enumParam2106;
                                case Talisman(enumParam2107):
                                    var23 = enumParam2107;
                                case BagItem(enumParam2108):
                                    var23 = enumParam2108;
                                case __D_Passive:
                                    var23 = null;
                                case Consumable(enumParam2109):
                                    var23 = enumParam2109;
                                case PreciousLoot(enumParam2110):
                                    var23 = enumParam2110;
                                case Meta(enumParam2111):
                                    var23 = enumParam2111;
                                case Perk(enumParam2112):
                                    var23 = enumParam2112;
                                case Skin(enumParam2113):
                                    var23 = enumParam2113;
                                case Head(enumParam2114):
                                    var23 = enumParam2114;
                                case Aspect(enumParam2115):
                                    var23 = enumParam2115;
                                case BossRushStatueUnlock(enumParam2116):
                                    var23 = enumParam2116;
                            }
                            item17._itemData = dataItem11.byId.get(var23);
                        }
                        var1215 = item17._itemData;
                        this._baseInfCache = var1215;
                        var1116 = var1215;
                    } else {
                        var1116 = this._baseInfCache;
                    }
                }
                var1220 = var1108 * cast(var1116.props.speed, Float);
                if (this._baseInfCache == null) {
                    item18 = this.item;
                    if (item18._itemData == null) {
                        dataItem12 = Data.item;
                        kind13 = item18.kind;
                        switch (kind13) {
                            case Weapon(enumParam2117):
                                var23 = enumParam2117;
                            case Active(enumParam2118):
                                var23 = enumParam2118;
                            case Talisman(enumParam2119):
                                var23 = enumParam2119;
                            case BagItem(enumParam2120):
                                var23 = enumParam2120;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam2121):
                                var23 = enumParam2121;
                            case PreciousLoot(enumParam2122):
                                var23 = enumParam2122;
                            case Meta(enumParam2123):
                                var23 = enumParam2123;
                            case Perk(enumParam2124):
                                var23 = enumParam2124;
                            case Skin(enumParam2125):
                                var23 = enumParam2125;
                            case Head(enumParam2126):
                                var23 = enumParam2126;
                            case Aspect(enumParam2127):
                                var23 = enumParam2127;
                            case BossRushStatueUnlock(enumParam2128):
                                var23 = enumParam2128;
                        }
                        item18._itemData = dataItem12.byId.get(var23);
                    }
                    var1244 = item18._itemData;
                    this._baseInfCache = var1244;
                } else {
                    var1244 = this._baseInfCache;
                }
                var1246 = d / farDist;
                this.dy = dy2 + var1220 * (1.0 + cast(var1244.props.bonus, Float) * (var1246 < 0.0 ? 0.0 : (var1246 > 1.0 ? 1.0 : var1246)));
            }
            if (d <= 30.0) {
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    this.dx *= 0.6;
                    this.dy *= 0.6;
                } else {
                    this.dx *= 0.85;
                    this.dy *= 0.85;
                }
            }
            if (this.target != null) {
                target7 = this.target;
                if (target7 == null) {
                    var1274 = this.dir;
                } else {
                    var1274 = ((target7.cx + target7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var1288 = (var1274 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var1288) {
                    this.onDirChange(var1288);
                }
                this.dir = var1288;
            } else {
                if (this.tx >= (this.cx + this.xr) * 24.0 + 30.0) {
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    this.dir = 1;
                } else {
                    if ((this.cx + this.xr) * 24.0 - 30.0 >= this.tx) {
                        if (this.onDirChange != null && this.dir != -1) {
                            this.onDirChange(-1);
                        }
                        this.dir = -1;
                    }
                }
            }
            if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(689963008) && this.target != null && this.shoot.isReady()) {
                target8 = this.target;
                if (!Std.is(target8, en.inter.Door) && !Std.is(target8, en.active.EtheralDoorSocle)) {
                    var1355 = false;
                } else {
                    if (this._level == null) {
                        var1335 = null;
                    } else {
                        var1335 = this._level.map;
                    }
                    cx3 = target8.cx;
                    cy3 = target8.cy;
                    var1355 = cx3 < 0 || cx3 >= var1335.wid || cy3 < 0 || cy3 >= var1335.hei || var1335.collisions[cx3 + cy3 * var1335.wid] & 1 != 0;
                }
                if (var1355) {
                    var1371 = super.sightCheckCase(target8.cx - 1, target8.cy, false, null) || super.sightCheckCase(target8.cx + 1, target8.cy, false, null);
                } else {
                    var1380 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var1393 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var1402 = Std.int((target8.cx + target8.xr) * 24.0 / 24.0);
                    var1415 = Std.int(((target8.cy + target8.yr) * 24.0 - target8.hei * 0.5) / 24.0);
                    if (null != null) {
                        var1416 = var1380;
                        var1417 = var1393;
                        var1418 = var1402;
                        var1419 = var1415;
                        if (this._level == null) {
                            var1421 = null;
                        } else {
                            var1421 = this._level.map;
                        }
                        if (var1380 >= 0 && var1380 < var1421.wid && var1393 >= 0 && var1393 < var1421.hei) {
                            if (var1380 < 0 || var1380 >= var1421.wid || var1393 < 0 || var1393 >= var1421.hei || var1421.collisions[var1380 + var1393 * var1421.wid] & 1 != 0 && var1421.collisions[var1380 + var1393 * var1421.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1457 = null;
                                    } else {
                                        var1457 = this._level.map;
                                    }
                                    if (var1380 >= 0 && var1380 < var1457.wid && var1393 >= 0 && var1393 < var1457.hei) {
                                        if (var1457.collisions[var1380 + var1393 * var1457.wid] & 8 != 0) {
                                            if (var1380 < 0 || var1380 >= var1457.wid || var1393 + 1 < 0 || var1393 + 1 >= var1457.hei || var1457.collisions[var1380 + (var1393 + 1) * var1457.wid] & 1 != 0) {
                                                var1512 = var1380 >= 0 && var1380 < var1457.wid && var1393 - 1 >= 0 && var1393 - 1 < var1457.hei && var1457.collisions[var1380 + (var1393 - 1) * var1457.wid] & 512 != 0;
                                            } else {
                                                var1512 = true;
                                            }
                                        } else {
                                            var1512 = false;
                                        }
                                    } else {
                                        var1512 = false;
                                    }
                                } else {
                                    var1512 = false;
                                }
                            } else {
                                var1512 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1457 = null;
                                } else {
                                    var1457 = this._level.map;
                                }
                                if (var1380 >= 0 && var1380 < var1457.wid && var1393 >= 0 && var1393 < var1457.hei) {
                                    if (var1457.collisions[var1380 + var1393 * var1457.wid] & 8 != 0) {
                                        if (var1380 < 0 || var1380 >= var1457.wid || var1393 + 1 < 0 || var1393 + 1 >= var1457.hei || var1457.collisions[var1380 + (var1393 + 1) * var1457.wid] & 1 != 0) {
                                            var1512 = var1380 >= 0 && var1380 < var1457.wid && var1393 - 1 >= 0 && var1393 - 1 < var1457.hei && var1457.collisions[var1380 + (var1393 - 1) * var1457.wid] & 512 != 0;
                                        } else {
                                            var1512 = true;
                                        }
                                    } else {
                                        var1512 = false;
                                    }
                                } else {
                                    var1512 = false;
                                }
                            } else {
                                var1512 = false;
                            }
                        }
                        if (!var1512) {
                            if (this._level == null) {
                                var1514 = null;
                            } else {
                                var1514 = this._level.map;
                            }
                            var1516 = cast(null, Int);
                            var1519 = var1380 + var1393 * var1514.wid;
                            if (var1519 >= var1514.fastSpots.length) {
                                var1522 = false;
                            } else {
                                var1525 = var1514.fastSpots[var1519];
                                if (var1525 != null) {
                                    if (var1516 > 31) {
                                        var1529 = var1525.high;
                                    } else {
                                        var1529 = var1525.low;
                                    }
                                    var1522 = var1529 & 1 << var1516 != 0;
                                } else {
                                    var1522 = false;
                                }
                            }
                        } else {
                            var1522 = true;
                        }
                        if (var1522) {
                            if (this._level == null) {
                                var1535 = null;
                            } else {
                                var1535 = this._level.map;
                            }
                            if (var1402 >= 0 && var1402 < var1535.wid && var1415 >= 0 && var1415 < var1535.hei) {
                                if (var1402 < 0 || var1402 >= var1535.wid || var1415 < 0 || var1415 >= var1535.hei || var1535.collisions[var1402 + var1415 * var1535.wid] & 1 != 0 && var1535.collisions[var1402 + var1415 * var1535.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var1571 = null;
                                        } else {
                                            var1571 = this._level.map;
                                        }
                                        if (var1402 >= 0 && var1402 < var1571.wid && var1415 >= 0 && var1415 < var1571.hei) {
                                            if (var1571.collisions[var1402 + var1415 * var1571.wid] & 8 != 0) {
                                                if (var1402 < 0 || var1402 >= var1571.wid || var1415 + 1 < 0 || var1415 + 1 >= var1571.hei || var1571.collisions[var1402 + (var1415 + 1) * var1571.wid] & 1 != 0) {
                                                    var1626 = var1402 >= 0 && var1402 < var1571.wid && var1415 - 1 >= 0 && var1415 - 1 < var1571.hei && var1571.collisions[var1402 + (var1415 - 1) * var1571.wid] & 512 != 0;
                                                } else {
                                                    var1626 = true;
                                                }
                                            } else {
                                                var1626 = false;
                                            }
                                        } else {
                                            var1626 = false;
                                        }
                                    } else {
                                        var1626 = false;
                                    }
                                } else {
                                    var1626 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var1571 = null;
                                    } else {
                                        var1571 = this._level.map;
                                    }
                                    if (var1402 >= 0 && var1402 < var1571.wid && var1415 >= 0 && var1415 < var1571.hei) {
                                        if (var1571.collisions[var1402 + var1415 * var1571.wid] & 8 != 0) {
                                            if (var1402 < 0 || var1402 >= var1571.wid || var1415 + 1 < 0 || var1415 + 1 >= var1571.hei || var1571.collisions[var1402 + (var1415 + 1) * var1571.wid] & 1 != 0) {
                                                var1626 = var1402 >= 0 && var1402 < var1571.wid && var1415 - 1 >= 0 && var1415 - 1 < var1571.hei && var1571.collisions[var1402 + (var1415 - 1) * var1571.wid] & 512 != 0;
                                            } else {
                                                var1626 = true;
                                            }
                                        } else {
                                            var1626 = false;
                                        }
                                    } else {
                                        var1626 = false;
                                    }
                                } else {
                                    var1626 = false;
                                }
                            }
                            if (!var1626) {
                                if (this._level == null) {
                                    var1628 = null;
                                } else {
                                    var1628 = this._level.map;
                                }
                                var1630 = cast(null, Int);
                                var1633 = var1402 + var1415 * var1628.wid;
                                if (var1633 >= var1628.fastSpots.length) {
                                    var1636 = false;
                                } else {
                                    var1639 = var1628.fastSpots[var1633];
                                    if (var1639 != null) {
                                        if (var1630 > 31) {
                                            var1643 = var1639.high;
                                        } else {
                                            var1643 = var1639.low;
                                        }
                                        var1636 = var1643 & 1 << var1630 != 0;
                                    } else {
                                        var1636 = false;
                                    }
                                }
                            } else {
                                var1636 = true;
                            }
                            var1649 = !var1636;
                        } else {
                            var1649 = true;
                        }
                        if (var1649) {
                            var1371 = false;
                        } else {
                            var1652 = var1415 - var1393;
                            var1653 = var1402 - var1380;
                            var1655 = (var1652 < 0 ? -var1652 : var1652);
                            var1657 = (var1653 < 0 ? -var1653 : var1653);
                            var1658 = var1655 > var1657;
                            if (var1655 > var1657) {
                                var1416 = var1393;
                                var1417 = var1380;
                                var1418 = var1415;
                                var1419 = var1402;
                            }
                            if (var1418 < var1416) {
                                var1659 = var1416;
                                var1416 = var1418;
                                var1418 = var1659;
                                var1660 = var1417;
                                var1417 = var1419;
                                var1419 = var1660;
                            }
                            var1661 = var1418 - var1416;
                            var1662 = var1419 - var1417;
                            var1666 = Math.floor((var1419 - var1417 < 0 ? -var1662 : var1662));
                            var1670 = Math.floor(var1661 / 2.0);
                            var1671 = var1417;
                            var1672 = (var1417 < var1419 ? 1 : -1);
                            var1673 = true;
                            if (var1658) {
                                var1676 = var1418 + 1;
                                for (var1677 in var1416...var1676) {
                                    if (this._level == null) {
                                        var1679 = null;
                                    } else {
                                        var1679 = this._level.map;
                                    }
                                    if (var1671 >= 0 && var1671 < var1679.wid && var1677 >= 0 && var1677 < var1679.hei) {
                                        if (var1671 >= 0 && var1671 < var1679.wid && var1677 >= 0 && var1677 < var1679.hei) {
                                            wid8 = var1679.wid;
                                            var1701 = var1679.collisions[var1671 + var1677 * var1679.wid] & 1 != 0;
                                        } else {
                                            var1701 = true;
                                        }
                                        if (var1701) {
                                            wid9 = var1679.wid;
                                            if (var1679.collisions[var1671 + var1677 * var1679.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1715 = null;
                                                    } else {
                                                        var1715 = this._level.map;
                                                    }
                                                    if (var1671 >= 0 && var1671 < var1715.wid && var1677 >= 0 && var1677 < var1715.hei) {
                                                        var1721 = var1715.collisions;
                                                        var1722 = var1715.wid;
                                                        var1724 = var1671 + var1677 * var1722;
                                                        var1726 = var1721[var1724];
                                                        if (var1726 & 8 != 0) {
                                                            if (var1671 < 0 || var1671 >= var1715.wid || var1677 + 1 < 0 || var1677 + 1 >= var1715.hei || var1715.collisions[var1671 + (var1677 + 1) * var1715.wid] & 1 != 0) {
                                                                var103 = var1671 >= 0 && var1671 < var1715.wid && var1677 - 1 >= 0 && var1677 - 1 < var1715.hei && var1715.collisions[var1671 + (var1677 - 1) * var1715.wid] & 512 != 0;
                                                            } else {
                                                                var103 = true;
                                                            }
                                                        } else {
                                                            var103 = false;
                                                        }
                                                    } else {
                                                        var103 = false;
                                                    }
                                                } else {
                                                    var103 = false;
                                                }
                                            } else {
                                                var103 = true;
                                            }
                                        } else {
                                            var103 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1715 = null;
                                            } else {
                                                var1715 = this._level.map;
                                            }
                                            if (var1671 >= 0 && var1671 < var1715.wid && var1677 >= 0 && var1677 < var1715.hei) {
                                                var1721 = var1715.collisions;
                                                var1722 = var1715.wid;
                                                var1724 = var1671 + var1677 * var1722;
                                                var1726 = var1721[var1724];
                                                if (var1726 & 8 != 0) {
                                                    if (var1671 < 0 || var1671 >= var1715.wid || var1677 + 1 < 0 || var1677 + 1 >= var1715.hei || var1715.collisions[var1671 + (var1677 + 1) * var1715.wid] & 1 != 0) {
                                                        var103 = var1671 >= 0 && var1671 < var1715.wid && var1677 - 1 >= 0 && var1677 - 1 < var1715.hei && var1715.collisions[var1671 + (var1677 - 1) * var1715.wid] & 512 != 0;
                                                    } else {
                                                        var103 = true;
                                                    }
                                                } else {
                                                    var103 = false;
                                                }
                                            } else {
                                                var103 = false;
                                            }
                                        } else {
                                            var103 = false;
                                        }
                                    }
                                    if (!var103) {
                                        if (this._level == null) {
                                            var1771 = null;
                                        } else {
                                            var1771 = this._level.map;
                                        }
                                        var1773 = cast(null, Int);
                                        wid10 = var1771.wid;
                                        var1776 = var1671 + var1677 * var1771.wid;
                                        if (var1776 >= var1771.fastSpots.length) {
                                            var104 = false;
                                        } else {
                                            fastSpots4 = cast var1771.fastSpots;
                                            var1781 = var1771.fastSpots[var1776];
                                            if (var1781 != null) {
                                                if (var1773 > 31) {
                                                    var1785 = var1781.high;
                                                } else {
                                                    var1785 = var1781.low;
                                                }
                                                var104 = var1785 & 1 << var1773 != 0;
                                            } else {
                                                var104 = false;
                                            }
                                        }
                                    } else {
                                        var104 = true;
                                    }
                                    if (!var104) {
                                        var1673 = false;
                                        break;
                                    }
                                    var1791 = var1670 - var1666;
                                    var1670 = var1791;
                                    if (var1791 < 0) {
                                        var1671 += var1672;
                                        var1670 += var1661;
                                    }
                                }
                            } else {
                                var1797 = var1418 + 1;
                                for (var1798 in var1416...var1797) {
                                    if (this._level == null) {
                                        var1800 = null;
                                    } else {
                                        var1800 = this._level.map;
                                    }
                                    if (var1798 >= 0 && var1798 < var1800.wid && var1671 >= 0 && var1671 < var1800.hei) {
                                        if (var1798 >= 0 && var1798 < var1800.wid && var1671 >= 0 && var1671 < var1800.hei) {
                                            wid11 = var1800.wid;
                                            var1822 = var1800.collisions[var1798 + var1671 * var1800.wid] & 1 != 0;
                                        } else {
                                            var1822 = true;
                                        }
                                        if (var1822) {
                                            wid12 = var1800.wid;
                                            if (var1800.collisions[var1798 + var1671 * var1800.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1836 = null;
                                                    } else {
                                                        var1836 = this._level.map;
                                                    }
                                                    if (var1798 >= 0 && var1798 < var1836.wid && var1671 >= 0 && var1671 < var1836.hei) {
                                                        var1842 = var1836.collisions;
                                                        var1843 = var1836.wid;
                                                        var1845 = var1798 + var1671 * var1843;
                                                        var1847 = var1842[var1845];
                                                        if (var1847 & 8 != 0) {
                                                            if (var1798 < 0 || var1798 >= var1836.wid || var1671 + 1 < 0 || var1671 + 1 >= var1836.hei || var1836.collisions[var1798 + (var1671 + 1) * var1836.wid] & 1 != 0) {
                                                                var1891 = var1798 >= 0 && var1798 < var1836.wid && var1671 - 1 >= 0 && var1671 - 1 < var1836.hei && var1836.collisions[var1798 + (var1671 - 1) * var1836.wid] & 512 != 0;
                                                            } else {
                                                                var1891 = true;
                                                            }
                                                        } else {
                                                            var1891 = false;
                                                        }
                                                    } else {
                                                        var1891 = false;
                                                    }
                                                } else {
                                                    var1891 = false;
                                                }
                                            } else {
                                                var1891 = true;
                                            }
                                        } else {
                                            var1891 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1836 = null;
                                            } else {
                                                var1836 = this._level.map;
                                            }
                                            if (var1798 >= 0 && var1798 < var1836.wid && var1671 >= 0 && var1671 < var1836.hei) {
                                                var1842 = var1836.collisions;
                                                var1843 = var1836.wid;
                                                var1845 = var1798 + var1671 * var1843;
                                                var1847 = var1842[var1845];
                                                if (var1847 & 8 != 0) {
                                                    if (var1798 < 0 || var1798 >= var1836.wid || var1671 + 1 < 0 || var1671 + 1 >= var1836.hei || var1836.collisions[var1798 + (var1671 + 1) * var1836.wid] & 1 != 0) {
                                                        var1891 = var1798 >= 0 && var1798 < var1836.wid && var1671 - 1 >= 0 && var1671 - 1 < var1836.hei && var1836.collisions[var1798 + (var1671 - 1) * var1836.wid] & 512 != 0;
                                                    } else {
                                                        var1891 = true;
                                                    }
                                                } else {
                                                    var1891 = false;
                                                }
                                            } else {
                                                var1891 = false;
                                            }
                                        } else {
                                            var1891 = false;
                                        }
                                    }
                                    if (!var1891) {
                                        if (this._level == null) {
                                            var1893 = null;
                                        } else {
                                            var1893 = this._level.map;
                                        }
                                        var1895 = cast(null, Int);
                                        wid13 = var1893.wid;
                                        var1898 = var1798 + var1671 * var1893.wid;
                                        if (var1898 >= var1893.fastSpots.length) {
                                            var1901 = false;
                                        } else {
                                            fastSpots5 = cast var1893.fastSpots;
                                            var1904 = var1893.fastSpots[var1898];
                                            if (var1904 != null) {
                                                if (var1895 > 31) {
                                                    var1908 = var1904.high;
                                                } else {
                                                    var1908 = var1904.low;
                                                }
                                                var1901 = var1908 & 1 << var1895 != 0;
                                            } else {
                                                var1901 = false;
                                            }
                                        }
                                    } else {
                                        var1901 = true;
                                    }
                                    if (!var1901) {
                                        var1673 = false;
                                        break;
                                    }
                                    var1914 = var1670 - var1666;
                                    var1670 = var1914;
                                    if (var1914 < 0) {
                                        var1671 += var1672;
                                        var1670 += var1661;
                                    }
                                }
                            }
                            var1371 = var1673;
                        }
                    } else {
                        var1918 = var1380;
                        var1919 = var1393;
                        var1920 = var1402;
                        var1921 = var1415;
                        if (false) {
                            var1922 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var1922 = this.isPositionEmpty;
                        }
                        if (var1922(var1380, var1393) && var1922(var1402, var1415)) {
                            var1926 = var1415 - var1393;
                            var1927 = var1402 - var1380;
                            var1929 = (var1926 < 0 ? -var1926 : var1926);
                            var1931 = (var1927 < 0 ? -var1927 : var1927);
                            var1932 = var1929 > var1931;
                            if (var1929 > var1931) {
                                var1918 = var1393;
                                var1919 = var1380;
                                var1920 = var1415;
                                var1921 = var1402;
                            }
                            if (var1920 < var1918) {
                                var1933 = var1918;
                                var1918 = var1920;
                                var1920 = var1933;
                                var1934 = var1919;
                                var1919 = var1921;
                                var1921 = var1934;
                            }
                            var1935 = var1920 - var1918;
                            var1936 = var1921 - var1919;
                            var1940 = Math.floor((var1921 - var1919 < 0 ? -var1936 : var1936));
                            var1944 = Math.floor(var1935 / 2.0);
                            var1945 = var1919;
                            var1946 = (var1919 < var1921 ? 1 : -1);
                            var1947 = true;
                            if (var1932) {
                                var1950 = var1920 + 1;
                                for (var1951 in var1918...var1950) {
                                    var1952 = var1922(var1945, var1951);
                                    if (!var1952) {
                                        var1947 = false;
                                        break;
                                    }
                                    var1954 = var1944 - var1940;
                                    var1944 = var1954;
                                    if (var1954 < 0) {
                                        var1945 += var1946;
                                        var1944 += var1935;
                                    }
                                }
                            } else {
                                var1960 = var1920 + 1;
                                for (var1961 in var1918...var1960) {
                                    var1962 = var1922(var1961, var1945);
                                    if (!var1962) {
                                        var1947 = false;
                                        break;
                                    }
                                    var1964 = var1944 - var1940;
                                    var1944 = var1964;
                                    if (var1964 < 0) {
                                        var1945 += var1946;
                                        var1944 += var1935;
                                    }
                                }
                            }
                            var1371 = var1947;
                        } else {
                            var1371 = false;
                        }
                    }
                }
            } else {
                var1371 = false;
            }
            if (var1371) {
                if (this.parent.affects[48].length <= 0) {
                    this.shoot.prepare(null);
                }
            }
        }
    }

    public override function onBeginLongPress(): Void {
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var parent3: en.Hero = (cast this.parent : en.Hero);
        this.tx = (parent2.cx + parent2.xr) * 24.0 + (cast this.parent : en.Hero).dir * 24;
        this.ty = (parent3.cy + parent3.yr) * 24.0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.Owl.__eclids;
    }

    public override function getCLID(): Int {
        return en.pet.Owl.__clid;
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
        var tx2: Float = this.tx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), tx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var ty2: Float = this.ty;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), ty2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ty2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.pet.Owl.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 2415519;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var10: Int = __ctx.input.get(__ctx.inPos++);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var10;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float2;
    }
}
