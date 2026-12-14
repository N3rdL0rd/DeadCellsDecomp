// This file has been completely decompiled.
package en;

import tool.Cooldown.Weapon;
class DiverseDeckLightningBall extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.DiverseDeckLightningBall);
    public static var __eclids: Array<Int> = [16202, 38538];

    public var lastAng: Float;
    public var angStep: Float;
    public var power: pow.DiverseDeck.DiverseDeckBase;

    public function new(lvl: pr.Level, x: Int, y: Int, baseAng: Float = 0.0, power: pow.DiverseDeck.DiverseDeckBase) {
        this.angStep = Math.PI / 34.0;
        this.lastAng = 0.0;
        super(lvl, x, y);
        this.power = power;
        this.lastAng = baseAng;
        super.initLife(10000.0, null);
        super.disableAllPhysics(true);
        this.frict = 0.7;
        this.hei = 16.799999999999997;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        super.setAffectS(73, 99999.0, 0.0, null);
        this.isAlwaysUpdated = true;
        this.colLayer = 64;
    }

    public function get_parentHero(): en.Hero {
        return (cast this.power.owner : en.Hero);
    }

    public override function init(): Void {
        super.init();
        super.disableAllPhysics(true);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fxWeapon, "fxOrbeSTS", 0.5, 0.5, Const.DP_FOREGROUND, false, null, null);
        super.set_easeSpritePos(true);
        this.spr.get_anim().registerStateAnim("fxOrbeSTS", 0, cast 1, () -> true, true, null);
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var6: Int = (this.get_parentHero().dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var6) {
            this.onDirChange(var6);
        }
        this.dir = var6;
    }

    public override function postUpdate(): Void {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var54: Float;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var93: Float;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var32: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        super.postUpdate();
        this.dx = this.dy = 0.0;
        var lastAng2: Float = this.lastAng;
        var angStep2: Float = this.angStep;
        var power4: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power4.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = power4.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam162):
                        var13 = enumParam162;
                    case Active(enumParam163):
                        var13 = enumParam163;
                    case Talisman(enumParam164):
                        var13 = enumParam164;
                    case BagItem(enumParam165):
                        var13 = enumParam165;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam166):
                        var13 = enumParam166;
                    case PreciousLoot(enumParam167):
                        var13 = enumParam167;
                    case Meta(enumParam168):
                        var13 = enumParam168;
                    case Perk(enumParam169):
                        var13 = enumParam169;
                    case Skin(enumParam170):
                        var13 = enumParam170;
                    case Head(enumParam171):
                        var13 = enumParam171;
                    case Aspect(enumParam172):
                        var13 = enumParam172;
                    case BossRushStatueUnlock(enumParam173):
                        var13 = enumParam173;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        this.lastAng = lastAng2 + angStep2 * cast(var7.props.speed, Float) * super.get_tmod();
        var parentHero: en.Hero = this.get_parentHero();
        if (parentHero.spr != null) {
            var54 = parentHero.spr.x;
        } else {
            var54 = (parentHero.cx + parentHero.xr) * 24.0;
        }
        var power5: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power5.item == null) {
            var25 = null;
        } else {
            var item4: tool.InventItem = power5.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam174):
                        var13 = enumParam174;
                    case Active(enumParam175):
                        var13 = enumParam175;
                    case Talisman(enumParam176):
                        var13 = enumParam176;
                    case BagItem(enumParam177):
                        var13 = enumParam177;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam178):
                        var13 = enumParam178;
                    case PreciousLoot(enumParam179):
                        var13 = enumParam179;
                    case Meta(enumParam180):
                        var13 = enumParam180;
                    case Perk(enumParam181):
                        var13 = enumParam181;
                    case Skin(enumParam182):
                        var13 = enumParam182;
                    case Head(enumParam183):
                        var13 = enumParam183;
                    case Aspect(enumParam184):
                        var13 = enumParam184;
                    case BossRushStatueUnlock(enumParam185):
                        var13 = enumParam185;
                }
                item4._itemData = dataItem2.byId.get(var13);
            }
            var25 = item4._itemData;
        }
        var newPosX: Float = var54 + cast(var25.props.distance, Float) * 24.0 * Math.cos(Math.PI * this.lastAng);
        var parentHero2: en.Hero = this.get_parentHero();
        if (parentHero2.spr != null) {
            var93 = parentHero2.spr.y;
        } else {
            var93 = (parentHero2.cy + parentHero2.yr) * 24.0;
        }
        var power6: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power6.item == null) {
            var30 = null;
        } else {
            var item5: tool.InventItem = power6.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam186):
                        var13 = enumParam186;
                    case Active(enumParam187):
                        var13 = enumParam187;
                    case Talisman(enumParam188):
                        var13 = enumParam188;
                    case BagItem(enumParam189):
                        var13 = enumParam189;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam190):
                        var13 = enumParam190;
                    case PreciousLoot(enumParam191):
                        var13 = enumParam191;
                    case Meta(enumParam192):
                        var13 = enumParam192;
                    case Perk(enumParam193):
                        var13 = enumParam193;
                    case Skin(enumParam194):
                        var13 = enumParam194;
                    case Head(enumParam195):
                        var13 = enumParam195;
                    case Aspect(enumParam196):
                        var13 = enumParam196;
                    case BossRushStatueUnlock(enumParam197):
                        var13 = enumParam197;
                }
                item5._itemData = dataItem3.byId.get(var13);
            }
            var30 = item5._itemData;
        }
        var var126: Float = var93 - cast(var30.props.offsetY, Float) * 24.0;
        var power7: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power7.item == null) {
            var32 = null;
        } else {
            var item6: tool.InventItem = power7.item;
            if (item6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam198):
                        var13 = enumParam198;
                    case Active(enumParam199):
                        var13 = enumParam199;
                    case Talisman(enumParam200):
                        var13 = enumParam200;
                    case BagItem(enumParam201):
                        var13 = enumParam201;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam202):
                        var13 = enumParam202;
                    case PreciousLoot(enumParam203):
                        var13 = enumParam203;
                    case Meta(enumParam204):
                        var13 = enumParam204;
                    case Perk(enumParam205):
                        var13 = enumParam205;
                    case Skin(enumParam206):
                        var13 = enumParam206;
                    case Head(enumParam207):
                        var13 = enumParam207;
                    case Aspect(enumParam208):
                        var13 = enumParam208;
                    case BossRushStatueUnlock(enumParam209):
                        var13 = enumParam209;
                }
                item6._itemData = dataItem4.byId.get(var13);
            }
            var32 = item6._itemData;
        }
        var newPosY: Float = var126 + cast(var32.props.distance, Float) * 24.0 * Math.sin(Math.PI * this.lastAng);
        super.setPosPixel(newPosX, newPosY);
    }

    public override function onTouch(e: Entity): Void {
        var var13: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var33: String = "";
        var var40: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var power5: pow.DiverseDeck.DiverseDeckBase;
        var var43: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var next: Entity;
        var fx2: Fx;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var147: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var154: Float;
        var eHei: Float;
        var var157: Float;
        var nextCx: Int;
        var nextCx2: Float;
        var nextXr: Float;
        var var161: Float;
        var nextCy: Int;
        var nextCy2: Float;
        var nextYr: Float;
        var var168: Float;
        var nextHei: Float;
        super.onTouch(e);
        var eCd: tool.Cooldown = e.cd;
        var var55: Int = 352321536 | (this.__uid & 2097151);
        var var56: Float = 0.1 * e.cd.baseFps;
        if (eCd.fastCheck.exists(var55)) {
            var13 = true;
        } else {
            var var58: Float = Math.ffloor(var56 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(var55);
            if (get2 == null || var58 >= get2.frames || !false) {
                if (var58 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var58;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var55, var58);
                        eCd.fastCheck.set(var55, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
            var13 = false;
        }
        if (var13) {
            return;
        }
        var is2: Bool = Std.is(e, en.Mob);
        if (is2 && super.isOpponent(e) && this.doDamage(e)) {
            var targets: Array<Entity> = ([] : Array<Entity>);
            var parentHero: en.Hero = this.get_parentHero();
            var powerItem: tool.InventItem = this.power.item;
            var power6: pow.DiverseDeck.DiverseDeckBase = this.power;
            if (power6.item == null) {
                var28 = null;
            } else {
                item3 = power6.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam183):
                            var33 = enumParam183;
                        case Active(enumParam184):
                            var33 = enumParam184;
                        case Talisman(enumParam185):
                            var33 = enumParam185;
                        case BagItem(enumParam186):
                            var33 = enumParam186;
                        case __D_Passive:
                            var33 = null;
                        case Consumable(enumParam187):
                            var33 = enumParam187;
                        case PreciousLoot(enumParam188):
                            var33 = enumParam188;
                        case Meta(enumParam189):
                            var33 = enumParam189;
                        case Perk(enumParam190):
                            var33 = enumParam190;
                        case Skin(enumParam191):
                            var33 = enumParam191;
                        case Head(enumParam192):
                            var33 = enumParam192;
                        case Aspect(enumParam193):
                            var33 = enumParam193;
                        case BossRushStatueUnlock(enumParam194):
                            var33 = enumParam194;
                    }
                    item3._itemData = dataItem.byId.get(var33);
                }
                var28 = item3._itemData;
            }
            var dotDmg: Float = parentHero.getDoTValue(powerItem, var28.props.dps, e, null);
            e.setAffectS(91, cast 3, dotDmg, null);
            var i: Int = 0;
            var power4: pow.DiverseDeck.DiverseDeckBase = this.power;
            if (power4.item == null) {
                var40 = null;
            } else {
                item4 = power4.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam195):
                            var33 = enumParam195;
                        case Active(enumParam196):
                            var33 = enumParam196;
                        case Talisman(enumParam197):
                            var33 = enumParam197;
                        case BagItem(enumParam198):
                            var33 = enumParam198;
                        case __D_Passive:
                            var33 = null;
                        case Consumable(enumParam199):
                            var33 = enumParam199;
                        case PreciousLoot(enumParam200):
                            var33 = enumParam200;
                        case Meta(enumParam201):
                            var33 = enumParam201;
                        case Perk(enumParam202):
                            var33 = enumParam202;
                        case Skin(enumParam203):
                            var33 = enumParam203;
                        case Head(enumParam204):
                            var33 = enumParam204;
                        case Aspect(enumParam205):
                            var33 = enumParam205;
                        case BossRushStatueUnlock(enumParam206):
                            var33 = enumParam206;
                    }
                    item4._itemData = dataItem2.byId.get(var33);
                }
                var40 = item4._itemData;
            }
            var propsCount: Null<Int> = var40.props.count;
            while (i < cast(propsCount, Int)) {
                i++;
                targets.push(e);
                power5 = this.power;
                if (power5.item == null) {
                    var43 = null;
                } else {
                    item5 = power5.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam207):
                                var33 = enumParam207;
                            case Active(enumParam208):
                                var33 = enumParam208;
                            case Talisman(enumParam209):
                                var33 = enumParam209;
                            case BagItem(enumParam210):
                                var33 = enumParam210;
                            case __D_Passive:
                                var33 = null;
                            case Consumable(enumParam211):
                                var33 = enumParam211;
                            case PreciousLoot(enumParam212):
                                var33 = enumParam212;
                            case Meta(enumParam213):
                                var33 = enumParam213;
                            case Perk(enumParam214):
                                var33 = enumParam214;
                            case Skin(enumParam215):
                                var33 = enumParam215;
                            case Head(enumParam216):
                                var33 = enumParam216;
                            case Aspect(enumParam217):
                                var33 = enumParam217;
                            case BossRushStatueUnlock(enumParam218):
                                var33 = enumParam218;
                        }
                        item5._itemData = dataItem3.byId.get(var33);
                    }
                    var43 = item5._itemData;
                }
                next = this.getNextTarget(targets, cast(var43.props.range, Float));
                if (next == null) {
                    break;
                }
                fx2 = this._level.fx;
                eCx = e.cx;
                eCx2 = e.cx;
                eXr = e.xr;
                var147 = eCx2 + e.xr;
                eCy = e.cy;
                eCy2 = e.cy;
                eYr = e.yr;
                var154 = (eCy2 + e.yr) * 24.0;
                eHei = e.hei;
                var157 = var154 - e.hei * 0.5;
                nextCx = next.cx;
                nextCx2 = next.cx;
                nextXr = next.xr;
                var161 = nextCx2 + next.xr;
                nextCy = next.cy;
                nextCy2 = next.cy;
                nextYr = next.yr;
                var168 = (nextCy2 + next.yr) * 24.0;
                nextHei = next.hei;
                fx2.lightningBoltWhip(var147 * 24.0, var157, var161 * 24.0, var168 - next.hei * 0.5, 8.0 + Math.random() * 7.0, 16691261, 16777153, true);
                e = next;
                if (!this.doDamage(next)) {
                    break;
                }
            }
        }
    }

    public function doDamage(e: Entity): Bool {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var parentHero: en.Hero = this.get_parentHero();
        var powerItem: tool.InventItem = this.power.item;
        var power4: pow.DiverseDeck.DiverseDeckBase = this.power;
        if (power4.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = power4.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam41):
                        var13 = enumParam41;
                    case Active(enumParam42):
                        var13 = enumParam42;
                    case Talisman(enumParam43):
                        var13 = enumParam43;
                    case BagItem(enumParam44):
                        var13 = enumParam44;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam45):
                        var13 = enumParam45;
                    case PreciousLoot(enumParam46):
                        var13 = enumParam46;
                    case Meta(enumParam47):
                        var13 = enumParam47;
                    case Perk(enumParam48):
                        var13 = enumParam48;
                    case Skin(enumParam49):
                        var13 = enumParam49;
                    case Head(enumParam50):
                        var13 = enumParam50;
                    case Aspect(enumParam51):
                        var13 = enumParam51;
                    case BossRushStatueUnlock(enumParam52):
                        var13 = enumParam52;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parentHero, powerItem, var7.props.power);
        atk.dmgType = DamageType.Electricity;
        atk.addTag(7);
        atk.carrier = null;
        atk.source = null;
        tool.atk.AttackUtils.hit(atk, e);
        return atk.isSuccess();
    }

    public function getNextTarget(prevTargets: Array<Entity>, rangeCase: Float): Entity {
        var lastTarget: Entity = prevTargets[prevTargets.length - 1];
        var parentHero: en.Hero = this.get_parentHero();
        var th: tool.TargetHelper = parentHero._team.get_targetHelper().init(parentHero);
        th.filterOutIf((e) -> prevTargets.indexOf(e, null) != -1);
        th.filterUntargetables();
        th.filterByDistance(rangeCase + 3.0, null, lastTarget);
        th.closestTo(lastTarget, rangeCase, null);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        th.breakables(-10.0);
        th.is(en.Mob, cast 5);
        return th.getBest();
    }

    public override function onLeaveMap(): Void {
    }

    public override function getCLID(): Int {
        return en.DiverseDeckLightningBall.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastAng = 0.0;
        this.angStep = Math.PI / 34.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.DiverseDeckLightningBall.__eclids;
    }
}
