// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class StandardTurret extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.StandardTurret);
    public static var __eclids: Array<Int> = [6999, 41031, 30318, 38538];

    public var rangeCase: Int;
    public var ammo: Int;
    public var bow: HSprite;
    public var saws: Array<HSprite>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var var9: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String = "";
        super(h, cx, cy, i);
        this.hei = 28.799999999999997;
        this.radius = 15.600000000000001;
        if (this.item == null) {
            var9 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam37):
                        var14 = enumParam37;
                    case Active(enumParam38):
                        var14 = enumParam38;
                    case Talisman(enumParam39):
                        var14 = enumParam39;
                    case BagItem(enumParam40):
                        var14 = enumParam40;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam41):
                        var14 = enumParam41;
                    case PreciousLoot(enumParam42):
                        var14 = enumParam42;
                    case Meta(enumParam43):
                        var14 = enumParam43;
                    case Perk(enumParam44):
                        var14 = enumParam44;
                    case Skin(enumParam45):
                        var14 = enumParam45;
                    case Head(enumParam46):
                        var14 = enumParam46;
                    case Aspect(enumParam47):
                        var14 = enumParam47;
                    case BossRushStatueUnlock(enumParam48):
                        var14 = enumParam48;
                }
                item3._itemData = dataItem.byId.get(var14);
            }
            var9 = item3._itemData;
        }
        this.ammo = cast(var9.props.count, Int);
    }

    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.StandardTurret {
        var e: en.active.StandardTurret = new en.active.StandardTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        super.initGfx();
        this.saws = ([] : Array<HSprite>);
        var i: Int = 0;
        if (this.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam104):
                        var13 = enumParam104;
                    case Active(enumParam105):
                        var13 = enumParam105;
                    case Talisman(enumParam106):
                        var13 = enumParam106;
                    case BagItem(enumParam107):
                        var13 = enumParam107;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam108):
                        var13 = enumParam108;
                    case PreciousLoot(enumParam109):
                        var13 = enumParam109;
                    case Meta(enumParam110):
                        var13 = enumParam110;
                    case Perk(enumParam111):
                        var13 = enumParam111;
                    case Skin(enumParam112):
                        var13 = enumParam112;
                    case Head(enumParam113):
                        var13 = enumParam113;
                    case Aspect(enumParam114):
                        var13 = enumParam114;
                    case BossRushStatueUnlock(enumParam115):
                        var13 = enumParam115;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        var propsCount: Null<Int> = var7.props.count;
        while (i < cast(propsCount, Int)) {
            i++;
            var var18: Null<Int> = 0;
            var var21: Null<Float> = 0.5;
            var var22: Null<Float> = 0.5;
            if (var22 == null) {
                var22 = 0.0;
            }
            if (var21 == null) {
                var21 = 0.0;
            }
            if (var18 == null) {
                var18 = 0;
            }
            var e: HSprite = new HSprite(Assets.gameElements, "flyingSaw", var18, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = cast(var21, Float);
            ePivot.centerFactorY = cast(var22, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            this.saws.push(e);
        }
        super.initSprite(Assets.gameElements, "sawThrower", 0.5, cast 1, null, null, null, null);
        var var75: Null<Int> = 0;
        var var77: Null<Float> = 0.5;
        var var79: Null<Float> = 0.5;
        if (var79 == null) {
            var79 = 0.0;
        }
        if (var77 == null) {
            var77 = 0.0;
        }
        if (var75 == null) {
            var75 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "sawThrowerBow", var75, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var77, Float);
        pivot2.centerFactorY = cast(var79, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.bow = hSprite;
        this._level.scroller.addChildAt(this.bow, Const.DP_ROOM_MAIN);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.bow != null) {
            this.bow.set_visible(!this.isOutOfGame && this.visible);
        }
        for (s in this.saws) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 10;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 14.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var bow2: HSprite = this.bow;
        if (bow2 != null && bow2.parent != null) {
            bow2.parent.removeChild(bow2);
        }
        for (e in this.saws) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.saws = null;
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int(Std.int(cast 11) * 1.5);
        var var14: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var14) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, false, null);
        t.filterUntargetables();
        t.filterByClass(en.Mob);
        t.importantMob(3.0);
        t.weaks(2.5);
        t.wounded(0.5);
        return t.getBest();
    }

    public override function shoot(e: Entity): Void {
        var sdir: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var26: String = "";
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var235: Float;
        var var347: String;
        var var46: Array<Float>;
        var var251: Float;
        var var49: Float;
        var var261: Float;
        var var273: Float;
        var var286: Float;
        var var304: Float;
        var var320: Float;
        var var328: Float;
        var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var385: Int;
        var pivot2: SpritePivot;
        var var63: LibGroup;
        var var443: LibGroup;
        var var66: FrameData;
        var var499: Float;
        var cdInst3: tool.Cooldown.CdInst;
        var var91: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var92: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var cdInst4: tool.Cooldown.CdInst;
        var var644: Float;
        var cdInst2: tool.Cooldown.CdInst;
        super.shoot(e);
        if (e == null) {
            sdir = this.dir;
        } else {
            sdir = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var7: Int = (sdir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var7) {
            this.onDirChange(var7);
        }
        this.dir = var7;
        var bow2: HSprite = this.bow;
        bow2.posChanged = true;
        bow2.scaleX = 0.5 * -this.dir;
        var bow3: HSprite = this.bow;
        bow3.posChanged = true;
        bow3.scaleY += 0.5;
        var cd2: tool.Cooldown = this.cd;
        var var122: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var122 >= get2.frames || !false) {
            if (var122 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var122;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var122);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item == null) {
            var21 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item3.kind;
                switch (kind4) {
                    case Weapon(enumParam679):
                        var26 = enumParam679;
                    case Active(enumParam680):
                        var26 = enumParam680;
                    case Talisman(enumParam681):
                        var26 = enumParam681;
                    case BagItem(enumParam682):
                        var26 = enumParam682;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam683):
                        var26 = enumParam683;
                    case PreciousLoot(enumParam684):
                        var26 = enumParam684;
                    case Meta(enumParam685):
                        var26 = enumParam685;
                    case Perk(enumParam686):
                        var26 = enumParam686;
                    case Skin(enumParam687):
                        var26 = enumParam687;
                    case Head(enumParam688):
                        var26 = enumParam688;
                    case Aspect(enumParam689):
                        var26 = enumParam689;
                    case BossRushStatueUnlock(enumParam690):
                        var26 = enumParam690;
                }
                item3._itemData = dataItem3.byId.get(var26);
            }
            var21 = item3._itemData;
        }
        var propsEffectCD: Null<Float> = var21.props.effectCD;
        if (this.item == null) {
            var31 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item4.kind;
                switch (kind5) {
                    case Weapon(enumParam691):
                        var26 = enumParam691;
                    case Active(enumParam692):
                        var26 = enumParam692;
                    case Talisman(enumParam693):
                        var26 = enumParam693;
                    case BagItem(enumParam694):
                        var26 = enumParam694;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam695):
                        var26 = enumParam695;
                    case PreciousLoot(enumParam696):
                        var26 = enumParam696;
                    case Meta(enumParam697):
                        var26 = enumParam697;
                    case Perk(enumParam698):
                        var26 = enumParam698;
                    case Skin(enumParam699):
                        var26 = enumParam699;
                    case Head(enumParam700):
                        var26 = enumParam700;
                    case Aspect(enumParam701):
                        var26 = enumParam701;
                    case BossRushStatueUnlock(enumParam702):
                        var26 = enumParam702;
                }
                item4._itemData = dataItem4.byId.get(var26);
            }
            var31 = item4._itemData;
        }
        var var183: Float = cast(propsEffectCD, Float) * ((cast(var31.props.count, Int) : Int) - 1);
        if (this.item == null) {
            var34 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item5.kind;
                switch (kind6) {
                    case Weapon(enumParam703):
                        var26 = enumParam703;
                    case Active(enumParam704):
                        var26 = enumParam704;
                    case Talisman(enumParam705):
                        var26 = enumParam705;
                    case BagItem(enumParam706):
                        var26 = enumParam706;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam707):
                        var26 = enumParam707;
                    case PreciousLoot(enumParam708):
                        var26 = enumParam708;
                    case Meta(enumParam709):
                        var26 = enumParam709;
                    case Perk(enumParam710):
                        var26 = enumParam710;
                    case Skin(enumParam711):
                        var26 = enumParam711;
                    case Head(enumParam712):
                        var26 = enumParam712;
                    case Aspect(enumParam713):
                        var26 = enumParam713;
                    case BossRushStatueUnlock(enumParam714):
                        var26 = enumParam714;
                }
                item5._itemData = dataItem5.byId.get(var26);
            }
            var34 = item5._itemData;
        }
        var totalDuration: Float = var183 + cast(var34.props.effectCharge, Float);
        if (this.item == null) {
            var35 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                dataItem6 = Data.item;
                kind7 = item6.kind;
                switch (kind7) {
                    case Weapon(enumParam715):
                        var26 = enumParam715;
                    case Active(enumParam716):
                        var26 = enumParam716;
                    case Talisman(enumParam717):
                        var26 = enumParam717;
                    case BagItem(enumParam718):
                        var26 = enumParam718;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam719):
                        var26 = enumParam719;
                    case PreciousLoot(enumParam720):
                        var26 = enumParam720;
                    case Meta(enumParam721):
                        var26 = enumParam721;
                    case Perk(enumParam722):
                        var26 = enumParam722;
                    case Skin(enumParam723):
                        var26 = enumParam723;
                    case Head(enumParam724):
                        var26 = enumParam724;
                    case Aspect(enumParam725):
                        var26 = enumParam725;
                    case BossRushStatueUnlock(enumParam726):
                        var26 = enumParam726;
                }
                item6._itemData = dataItem6.byId.get(var26);
            }
            var35 = item6._itemData;
        }
        var propsDps: Dynamic = var35.props.dps;
        if (propsDps == null) {
            var235 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var235 = cast(propsDps, Float);
                case TBool:
                    var235 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var43):
                    if (var43 != hl.types.ArrayBase) {
                        if (var43 != String) {
                            var235 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var347 = null;
                            } else {
                                var347 = Std.string(propsDps);
                            }
                            var26 = var347.substr(1, 999);
                            var235 = cast(Std.parseInt("0x" + var26), Int);
                        }
                    } else {
                        var46 = propsDps;
                        if (var46.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var251 = var46[0];
                                if (null == null) {
                                    var49 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var261 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var261;
                                    var49 = 0.9 + ((Std.int(var261) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var273 = var251 * var49;
                                if (Type.typeof(var46[0]) == Type.ValueType.TInt) {
                                    var286 = Std.int((var273 > 0.0 ? var273 + 0.5 : (var273 < 0.0 ? var273 - 0.5 : 0.0)));
                                } else {
                                    var286 = var273;
                                }
                                var235 = var286;
                            } else {
                                var235 = var46[0];
                            }
                        } else {
                            if (false) {
                                var235 = (var46[0] + var46[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var304 = var46[0];
                                    var235 = var304 + Math.random() * (var46[1] - var304);
                                } else {
                                    var320 = var46[0];
                                    var328 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var328;
                                    var235 = var320 + ((Std.int(var328) & 1073741823) : Int) % 10007 / 10007.0 * (var46[1] - var320);
                                }
                            }
                        }
                    }
                default:
                    var235 = 0.0;
            }
        }
        if (this.item == null) {
            var55 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                dataItem7 = Data.item;
                kind8 = item7.kind;
                switch (kind8) {
                    case Weapon(enumParam727):
                        var26 = enumParam727;
                    case Active(enumParam728):
                        var26 = enumParam728;
                    case Talisman(enumParam729):
                        var26 = enumParam729;
                    case BagItem(enumParam730):
                        var26 = enumParam730;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam731):
                        var26 = enumParam731;
                    case PreciousLoot(enumParam732):
                        var26 = enumParam732;
                    case Meta(enumParam733):
                        var26 = enumParam733;
                    case Perk(enumParam734):
                        var26 = enumParam734;
                    case Skin(enumParam735):
                        var26 = enumParam735;
                    case Head(enumParam736):
                        var26 = enumParam736;
                    case Aspect(enumParam737):
                        var26 = enumParam737;
                    case BossRushStatueUnlock(enumParam738):
                        var26 = enumParam738;
                }
                item7._itemData = dataItem7.byId.get(var26);
            }
            var55 = item7._itemData;
        }
        var dmg: Float = var235 * totalDuration / cast(var55.props.count, Int);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, dmg);
        atk.breachBonus = -1.0;
        if (e == null) {
            var385 = this.dir;
        } else {
            var385 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var400: Float = Math.random() * 0.05;
        var b: en.Bullet = new en.Bullet(this, atk, (var385 == 1 ? 0.0 : 3.14) + var400 * (Std.random(2) * 2 - 1), 1.0, "smallArrow");
        b.init();
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        var var434: String = bSpr.groupName;
        if (var434 != "flyingSaw") {
            bSpr.groupName = "flyingSaw";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var63 = lib3.currentGroup;
            } else {
                var63 = lib3.groups.get(groupName2);
            }
            bSpr.group = var63;
            var lib2: SpriteLib = bSpr.lib;
            var434 = bSpr.groupName;
            if (var434 == null) {
                var443 = lib2.currentGroup;
            } else {
                var443 = lib2.groups.get(var434);
            }
            if (var443 == null) {
                var66 = null;
            } else {
                var66 = var443.frames[0];
            }
            bSpr.frameData = var66;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(5668508, 0.5, null);
        b.addAllAffixesFrom(this.item);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this.life > 0 && !this.destroyed && a.isSuccess()) {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind2 = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam78):
                        var14 = enumParam78;
                    case Active(enumParam79):
                        var14 = enumParam79;
                    case Talisman(enumParam80):
                        var14 = enumParam80;
                    case BagItem(enumParam81):
                        var14 = enumParam81;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam82):
                        var14 = enumParam82;
                    case PreciousLoot(enumParam83):
                        var14 = enumParam83;
                    case Meta(enumParam84):
                        var14 = enumParam84;
                    case Perk(enumParam85):
                        var14 = enumParam85;
                    case Skin(enumParam86):
                        var14 = enumParam86;
                    case Head(enumParam87):
                        var14 = enumParam87;
                    case Aspect(enumParam88):
                        var14 = enumParam88;
                    case BossRushStatueUnlock(enumParam89):
                        var14 = enumParam89;
                }
                arg0Item._itemData = dataItem.byId.get(var14);
            }
            var propsDuration: Null<Float> = arg0Item._itemData.props.duration;
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                dataItem2 = Data.item;
                kind3 = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(enumParam90):
                        var14 = enumParam90;
                    case Active(enumParam91):
                        var14 = enumParam91;
                    case Talisman(enumParam92):
                        var14 = enumParam92;
                    case BagItem(enumParam93):
                        var14 = enumParam93;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam94):
                        var14 = enumParam94;
                    case PreciousLoot(enumParam95):
                        var14 = enumParam95;
                    case Meta(enumParam96):
                        var14 = enumParam96;
                    case Perk(enumParam97):
                        var14 = enumParam97;
                    case Skin(enumParam98):
                        var14 = enumParam98;
                    case Head(enumParam99):
                        var14 = enumParam99;
                    case Aspect(enumParam100):
                        var14 = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        var14 = enumParam101;
                }
                arg0Item2._itemData = dataItem2.byId.get(var14);
            }
            var var69: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var var71: Float = cast(propsDuration, Float);
            var dataItem3: Float = Const.scaleHeroValueToTier(arg0Item2._itemData.props.dps2, Std.int(var69));
            dataItem3 *= 1.0 + this.item.getDamageBonus();
            e.setAffectS(89, var71, dataItem3, null);
        }
    };
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), sdir, null, null, null);
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        if (e == null) {
            var499 = 0.0;
        } else {
            var499 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        fx2.shoot(shootX, shootY, var499, b.getTailColor());
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_turret_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
        var cd3: tool.Cooldown = this.cd;
        var var534: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1879048192);
        if (get3 == null || var534 >= get3.frames || !false) {
            if (var534 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var534;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(-1879048192, var534);
                    cd3.fastCheck.set(-1879048192, cdInst3);
                    cd3.cdList.push(cdInst3);
                }
            }
        }
        this.ammo--;
        if (this.ammo <= 0) {
            if (this.item == null) {
                var91 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem8 = Data.item;
                    kind9 = item8.kind;
                    switch (kind9) {
                        case Weapon(enumParam739):
                            var434 = enumParam739;
                        case Active(enumParam740):
                            var434 = enumParam740;
                        case Talisman(enumParam741):
                            var434 = enumParam741;
                        case BagItem(enumParam742):
                            var434 = enumParam742;
                        case __D_Passive:
                            var434 = null;
                        case Consumable(enumParam743):
                            var434 = enumParam743;
                        case PreciousLoot(enumParam744):
                            var434 = enumParam744;
                        case Meta(enumParam745):
                            var434 = enumParam745;
                        case Perk(enumParam746):
                            var434 = enumParam746;
                        case Skin(enumParam747):
                            var434 = enumParam747;
                        case Head(enumParam748):
                            var434 = enumParam748;
                        case Aspect(enumParam749):
                            var434 = enumParam749;
                        case BossRushStatueUnlock(enumParam750):
                            var434 = enumParam750;
                    }
                    item8._itemData = dataItem8.byId.get(var434);
                }
                var91 = item8._itemData;
            }
            this.ammo = cast(var91.props.count, Int);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            if (this.item == null) {
                var92 = null;
            } else {
                item9 = this.item;
                if (item9._itemData == null) {
                    dataItem9 = Data.item;
                    kind10 = item9.kind;
                    switch (kind10) {
                        case Weapon(enumParam751):
                            var434 = enumParam751;
                        case Active(enumParam752):
                            var434 = enumParam752;
                        case Talisman(enumParam753):
                            var434 = enumParam753;
                        case BagItem(enumParam754):
                            var434 = enumParam754;
                        case __D_Passive:
                            var434 = null;
                        case Consumable(enumParam755):
                            var434 = enumParam755;
                        case PreciousLoot(enumParam756):
                            var434 = enumParam756;
                        case Meta(enumParam757):
                            var434 = enumParam757;
                        case Perk(enumParam758):
                            var434 = enumParam758;
                        case Skin(enumParam759):
                            var434 = enumParam759;
                        case Head(enumParam760):
                            var434 = enumParam760;
                        case Aspect(enumParam761):
                            var434 = enumParam761;
                        case BossRushStatueUnlock(enumParam762):
                            var434 = enumParam762;
                    }
                    item9._itemData = dataItem9.byId.get(var434);
                }
                var92 = item9._itemData;
            }
            var var618: Float = Math.ffloor(cast(var92.props.effectCharge, Float) * cd5.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(966787072);
            if (get4 == null || var618 >= get4.frames || !false) {
                if (var618 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var618;
                    } else {
                        cdInst4 = new tool.Cooldown.CdInst(966787072, var618);
                        cd4.fastCheck.set(966787072, cdInst4);
                        cd4.cdList.push(cdInst4);
                    }
                }
            }
            var cd6: tool.Cooldown = this.cd;
            var cd7: tool.Cooldown = this.cd;
            var get5: tool.Cooldown.CdInst = this.cd.fastCheck.get(966787072);
            if (get5 == null) {
                var644 = 0.0;
            } else {
                var644 = get5.frames;
            }
            var var656: Float = Math.ffloor(var644 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
            var get6: tool.Cooldown.CdInst = cd6.fastCheck.get(-1876951040);
            if (get6 == null || var656 >= get6.frames || !false) {
                if (var656 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd6.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd6.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = var656;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1876951040, var656);
                        cd6.fastCheck.set(-1876951040, cdInst2);
                        cd6.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var d: Float;
        var var31: HSprite;
        var shootY: Float;
        var var19: pr.Game;
        var ftime2: Float;
        var var37: Float;
        var var49: HSprite;
        var var75: HSprite;
        var var88: Float;
        var var92: HSprite;
        var var100: Float;
        var var104: HSprite;
        var var118: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(413138944)) {
            d = -(Math.random() * 2.0);
        } else {
            d = 0.0;
        }
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += d;
        var sawsLength: Int = this.saws.length;
        for (i in 0...sawsLength) {
            var31 = this.saws[i];
            shootY = this.get_shootY();
            var19 = pr.Game.ME;
            ftime2 = var19.ftime;
            var37 = Math.cos(var19.ftime * 0.4 + i * 3);
            var31.posChanged = true;
            var31.y = shootY + 0.5 * var37;
            if (!this.cd.fastCheck.exists(-1876951040) && this.ammo - 1 >= i) {
                var49 = this.saws[i];
                var49.posChanged = true;
                var49.x = (this.cx + this.xr) * 24.0 + this.dir * (-1.0 - 8 * i / (this.saws.length - 1));
                var75 = this.saws[i];
                var88 = var75.scaleY + (1.0 - this.saws[i].scaleY) * 0.3;
                var75.posChanged = true;
                var75.scaleY = var88;
            } else {
                var92 = this.saws[i];
                var100 = var92.x + this.dir * super.get_tmod();
                var92.posChanged = true;
                var92.x = var100;
                var104 = this.saws[i];
                var118 = var104.scaleY + (0.0 - this.saws[i].scaleY) * 0.5;
                var104.posChanged = true;
                var104.scaleY = var118;
            }
        }
        var bow2: HSprite = this.bow;
        var var131: Float = (this.cx + this.xr) * 24.0 + this.dir * 2;
        var var133: Float = this.get_shootY() + d;
        bow2.posChanged = true;
        bow2.x = var131;
        bow2.posChanged = true;
        bow2.y = var133;
        var bow3: HSprite = this.bow;
        bow3.posChanged = true;
        bow3.rotation = 3.14;
        var bow4: HSprite = this.bow;
        bow4.posChanged = true;
        var scaleX2: Float = bow4.scaleX;
        var var146: Float = -this.dir - this.bow.scaleX;
        bow4.scaleX = scaleX2 + var146 * 0.6;
        var bow5: HSprite = this.bow;
        bow5.posChanged = true;
        var scaleY2: Float = bow5.scaleY;
        var var158: Float = (1.0 - this.bow.scaleY) * 0.5;
        bow5.scaleY = scaleY2 + var158;
    }

    public override function fixedUpdate(): Void {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var16: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(-1879048192)) {
            var ammo2: Int = this.ammo;
            if (this.item == null) {
                var7 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam66):
                            var13 = enumParam66;
                        case Active(enumParam67):
                            var13 = enumParam67;
                        case Talisman(enumParam68):
                            var13 = enumParam68;
                        case BagItem(enumParam69):
                            var13 = enumParam69;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam70):
                            var13 = enumParam70;
                        case PreciousLoot(enumParam71):
                            var13 = enumParam71;
                        case Meta(enumParam72):
                            var13 = enumParam72;
                        case Perk(enumParam73):
                            var13 = enumParam73;
                        case Skin(enumParam74):
                            var13 = enumParam74;
                        case Head(enumParam75):
                            var13 = enumParam75;
                        case Aspect(enumParam76):
                            var13 = enumParam76;
                        case BossRushStatueUnlock(enumParam77):
                            var13 = enumParam77;
                    }
                    item3._itemData = dataItem.byId.get(var13);
                }
                var7 = item3._itemData;
            }
            var16 = ammo2 < cast(var7.props.count, Int);
        } else {
            var16 = false;
        }
        if (var16) {
            this.ammo++;
            var cd2: tool.Cooldown = this.cd;
            var var48: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1879048192);
            if (get2 == null || var48 >= get2.frames || !false) {
                if (var48 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var48;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1879048192, var48);
                        cd2.fastCheck.set(-1879048192, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.active.StandardTurret.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rangeCase2: Int = this.rangeCase;
        if (rangeCase2 >= 0 && rangeCase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rangeCase2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rangeCase2);
            @:privateAccess out4.pos += 4;
        }
        var ammo2: Int = this.ammo;
        if (ammo2 >= 0 && ammo2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = ammo2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), ammo2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rangeCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ammo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.StandardTurret.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeCase = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ammo = var20;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.StandardTurret.__eclids;
    }
}
