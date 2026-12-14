// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class Cannon extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.Cannon);
    public static var __eclids: Array<Int> = [49183, 41031, 30318, 38538];

    public var rangeCase: Int;
    public var rightCannon: HSprite;
    public var leftCannon: HSprite;
    public var sdir: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var cdInst: tool.Cooldown.CdInst;
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(966787072);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(966787072, var24);
                    cd2.fastCheck.set(966787072, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Cannon {
        var e: en.active.Cannon = new en.active.Cannon(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "CannonSocle", 0.5, cast 1, null, null, null, null);
        var var35: Null<Int> = 0;
        var var37: Null<Float> = 0.35;
        var var39: Null<Float> = 0.5;
        if (var39 == null) {
            var39 = 0.0;
        }
        if (var37 == null) {
            var37 = 0.0;
        }
        if (var35 == null) {
            var35 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "CannonBody", var35, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var37, Float);
        pivot2.centerFactorY = cast(var39, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.rightCannon = hSprite;
        var var51: Null<Int> = 0;
        var var53: Null<Float> = 0.35;
        var var23: Null<Float> = 0.5;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var51 == null) {
            var51 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "CannonBody", var51, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var53, Float);
        pivot3.centerFactorY = cast(var23, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.leftCannon = hSprite2;
        this._level.scroller.addChildAt(this.rightCannon, Const.DP_ROOM_MAIN_BACK);
        this._level.scroller.addChildAt(this.leftCannon, Const.DP_ROOM_MAIN_BACK);
        var rightCannon2: HSprite = this.rightCannon;
        var var75: Float = this.get_shootX() - 16.0;
        var var77: Float = this.get_shootY() - 2.0;
        rightCannon2.posChanged = true;
        rightCannon2.x = var75;
        rightCannon2.posChanged = true;
        rightCannon2.y = var77;
        var leftCannon2: HSprite = this.leftCannon;
        var var83: Float = this.get_shootX() + 16.0;
        var var86: Float = this.get_shootY() - 2.0;
        leftCannon2.posChanged = true;
        leftCannon2.x = var83;
        leftCannon2.posChanged = true;
        leftCannon2.y = var86;
        this.rightCannon.set_visible(true);
        this.leftCannon.set_visible(false);
        this.sdir = 1;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.rightCannon != null) {
            this.rightCannon.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.leftCannon != null) {
            this.leftCannon.set_visible(false);
        }
    }

    public override function get_shootX(): Float {
        if (this.sdir > 0) {
            return (this.cx + this.xr) * 24.0 + 12.0;
        }
        return (this.cx + this.xr) * 24.0 - 12.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 22.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var rightCannon2: HSprite = this.rightCannon;
        if (rightCannon2 != null && rightCannon2.parent != null) {
            rightCannon2.parent.removeChild(rightCannon2);
        }
        var leftCannon2: HSprite = this.leftCannon;
        if (leftCannon2 != null && leftCannon2.parent != null) {
            leftCannon2.parent.removeChild(leftCannon2);
        }
    }

    public override function initStats(): Void {
        var var3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String = "";
        super.initStats();
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam43):
                        var9 = enumParam43;
                    case Active(enumParam44):
                        var9 = enumParam44;
                    case Talisman(enumParam45):
                        var9 = enumParam45;
                    case BagItem(enumParam46):
                        var9 = enumParam46;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam47):
                        var9 = enumParam47;
                    case PreciousLoot(enumParam48):
                        var9 = enumParam48;
                    case Meta(enumParam49):
                        var9 = enumParam49;
                    case Perk(enumParam50):
                        var9 = enumParam50;
                    case Skin(enumParam51):
                        var9 = enumParam51;
                    case Head(enumParam52):
                        var9 = enumParam52;
                    case Aspect(enumParam53):
                        var9 = enumParam53;
                    case BossRushStatueUnlock(enumParam54):
                        var9 = enumParam54;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = item3._itemData;
        }
        this.powerDistMul = cast(var3.props.range, Float);
        this.rangeCase = Std.int(cast 11);
        var var38: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var38) {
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
        var var7: Int;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var23: String = "";
        var var144: Float;
        var var256: String;
        var var35: Array<Float>;
        var var159: Float;
        var var165: Float;
        var var170: Float;
        var var182: Float;
        var var195: Float;
        var var213: Float;
        var var229: Float;
        var var237: Float;
        var var45: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var290: Float;
        var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var339: Null<Float>;
        var var363: Float;
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.shoot(e);
        if (e == null) {
            var7 = this.dir;
        } else {
            var7 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.sdir = var7;
        var cd2: tool.Cooldown = this.cd;
        var var80: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var80 >= get2.frames || !false) {
            if (var80 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var80;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var80);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var104: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2120220672);
        if (get3 == null || var104 >= get3.frames || !false) {
            if (var104 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var104;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(2120220672, var104);
                    cd3.fastCheck.set(2120220672, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        if (this.item == null) {
            var18 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam393):
                        var23 = enumParam393;
                    case Active(enumParam394):
                        var23 = enumParam394;
                    case Talisman(enumParam395):
                        var23 = enumParam395;
                    case BagItem(enumParam396):
                        var23 = enumParam396;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam397):
                        var23 = enumParam397;
                    case PreciousLoot(enumParam398):
                        var23 = enumParam398;
                    case Meta(enumParam399):
                        var23 = enumParam399;
                    case Perk(enumParam400):
                        var23 = enumParam400;
                    case Skin(enumParam401):
                        var23 = enumParam401;
                    case Head(enumParam402):
                        var23 = enumParam402;
                    case Aspect(enumParam403):
                        var23 = enumParam403;
                    case BossRushStatueUnlock(enumParam404):
                        var23 = enumParam404;
                }
                item3._itemData = dataItem.byId.get(var23);
            }
            var18 = item3._itemData;
        }
        var propsDps: Dynamic = var18.props.dps;
        if (propsDps == null) {
            var144 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var144 = cast(propsDps, Float);
                case TBool:
                    var144 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var32):
                    if (var32 != hl.types.ArrayBase) {
                        if (var32 != String) {
                            var144 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var256 = null;
                            } else {
                                var256 = Std.string(propsDps);
                            }
                            var23 = var256.substr(1, 999);
                            var144 = cast(Std.parseInt("0x" + var23), Int);
                        }
                    } else {
                        var35 = propsDps;
                        if (var35.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var159 = var35[0];
                                if (null == null) {
                                    var165 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var170 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var170;
                                    var165 = 0.9 + ((Std.int(var170) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var182 = var159 * var165;
                                if (Type.typeof(var35[0]) == Type.ValueType.TInt) {
                                    var195 = Std.int((var182 > 0.0 ? var182 + 0.5 : (var182 < 0.0 ? var182 - 0.5 : 0.0)));
                                } else {
                                    var195 = var182;
                                }
                                var144 = var195;
                            } else {
                                var144 = var35[0];
                            }
                        } else {
                            if (false) {
                                var144 = (var35[0] + var35[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var213 = var35[0];
                                    var144 = var213 + Math.random() * (var35[1] - var213);
                                } else {
                                    var229 = var35[0];
                                    var237 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var237;
                                    var144 = var229 + ((Std.int(var237) & 1073741823) : Int) % 10007 / 10007.0 * (var35[1] - var229);
                                }
                            }
                        }
                    }
                default:
                    var144 = 0.0;
            }
        }
        if (this.item == null) {
            var45 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam405):
                        var23 = enumParam405;
                    case Active(enumParam406):
                        var23 = enumParam406;
                    case Talisman(enumParam407):
                        var23 = enumParam407;
                    case BagItem(enumParam408):
                        var23 = enumParam408;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam409):
                        var23 = enumParam409;
                    case PreciousLoot(enumParam410):
                        var23 = enumParam410;
                    case Meta(enumParam411):
                        var23 = enumParam411;
                    case Perk(enumParam412):
                        var23 = enumParam412;
                    case Skin(enumParam413):
                        var23 = enumParam413;
                    case Head(enumParam414):
                        var23 = enumParam414;
                    case Aspect(enumParam415):
                        var23 = enumParam415;
                    case BossRushStatueUnlock(enumParam416):
                        var23 = enumParam416;
                }
                item4._itemData = dataItem2.byId.get(var23);
            }
            var45 = item4._itemData;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var144 * cast(var45.props.effectCD, Float));
        if (e == null) {
            var290 = 0.0;
        } else {
            var290 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        if (this.item == null) {
            var48 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam417):
                        var23 = enumParam417;
                    case Active(enumParam418):
                        var23 = enumParam418;
                    case Talisman(enumParam419):
                        var23 = enumParam419;
                    case BagItem(enumParam420):
                        var23 = enumParam420;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam421):
                        var23 = enumParam421;
                    case PreciousLoot(enumParam422):
                        var23 = enumParam422;
                    case Meta(enumParam423):
                        var23 = enumParam423;
                    case Perk(enumParam424):
                        var23 = enumParam424;
                    case Skin(enumParam425):
                        var23 = enumParam425;
                    case Head(enumParam426):
                        var23 = enumParam426;
                    case Aspect(enumParam427):
                        var23 = enumParam427;
                    case BossRushStatueUnlock(enumParam428):
                        var23 = enumParam428;
                }
                item5._itemData = dataItem3.byId.get(var23);
            }
            var48 = item5._itemData;
        }
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var48.props;
        if (this.item.hasAffix("DoubleSpeed")) {
            var339 = 1.44;
        } else {
            var339 = 0.72;
        }
        if (var339 == null) {
            var339 = 1.0;
        }
        var b: en.bu.CannonBullet = new en.bu.CannonBullet(this, atk, var290, props2, var339);
        b.init();
        b.enableHeroFalling(null);
        b.addAllAffixesFrom(this.item);
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(11567312, 0.5, null);
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), this.sdir, null, null, null);
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        if (e == null) {
            var363 = 0.0;
        } else {
            var363 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        fx2.shoot(shootX, shootY, var363, b.getTailColor());
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_cannon_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
    }

    public override function postUpdate(): Void {
        var d: Float;
        var var64: Float;
        var var83: Float;
        var var112: Float;
        var var131: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(413138944)) {
            d = -(Math.random() * 2.0);
        } else {
            d = 0.0;
        }
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += d;
        if (this.sdir > 0 && !this.rightCannon.visible) {
            this.rightCannon.set_visible(true);
            this.leftCannon.set_visible(false);
        } else {
            if (this.sdir < 0 && !this.leftCannon.visible) {
                this.rightCannon.set_visible(false);
                this.leftCannon.set_visible(true);
            }
        }
        var rightCannon2: HSprite = this.rightCannon;
        var var43: Float = this.get_shootX() - 16.0;
        var var46: Float = this.get_shootY() - 2.0 + d;
        rightCannon2.posChanged = true;
        rightCannon2.x = var43;
        rightCannon2.posChanged = true;
        rightCannon2.y = var46;
        var rightCannon3: HSprite = this.rightCannon;
        if (this.cd.fastCheck.exists(413138944)) {
            var64 = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        } else {
            var64 = 0.0;
        }
        rightCannon3.posChanged = true;
        rightCannon3.scaleX = 1.0 + var64;
        var rightCannon4: HSprite = this.rightCannon;
        if (this.cd.fastCheck.exists(413138944)) {
            var83 = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        } else {
            var83 = 0.0;
        }
        rightCannon4.posChanged = true;
        rightCannon4.scaleY = 1.0 + var83;
        var leftCannon2: HSprite = this.leftCannon;
        var var90: Float = this.get_shootX() + 16.0;
        var var94: Float = this.get_shootY() - 2.0 + d;
        leftCannon2.posChanged = true;
        leftCannon2.x = var90;
        leftCannon2.posChanged = true;
        leftCannon2.y = var94;
        var leftCannon3: HSprite = this.leftCannon;
        if (this.cd.fastCheck.exists(413138944)) {
            var112 = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        } else {
            var112 = 0.0;
        }
        leftCannon3.posChanged = true;
        leftCannon3.scaleX = -1.0 + var112;
        var leftCannon4: HSprite = this.leftCannon;
        if (this.cd.fastCheck.exists(413138944)) {
            var131 = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        } else {
            var131 = 0.0;
        }
        leftCannon4.posChanged = true;
        leftCannon4.scaleY = 1.0 + var131;
        if (!this.cd.fastCheck.exists(2120220672)) {
            if (this.affects[37].length <= 0) {
                this._level.fx.cannonSpark((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.sdir);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.affects[37].length <= 0) {
            this.parent.setAffectS(51, 0.1, 0.0, null);
        }
    }

    public override function getCLID(): Int {
        return en.active.Cannon.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rangeCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.Cannon.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeCase = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Cannon.__eclids;
    }
}
