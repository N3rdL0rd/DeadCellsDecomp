// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;
class FastGrenade extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.FastGrenade);
    public static var __eclids: Array<Int> = [17740, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
        this.hei = 18.0;
        this.radius = this.hei * 0.5;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "infantryGrenade", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb(((this.spr != null) ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, ((this.spr != null) ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            this.cd._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16745984, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.FastGrenade.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.FastGrenade.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var15: String;
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var var176: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var179: Float;
        var var50: Float;
        var var390: Float;
        var var424: Float;
        var var570: Float;
        var var572: Float;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam749):
                    var15 = enumParam749;
                case Active(enumParam750):
                    var15 = enumParam750;
                case Talisman(enumParam751):
                    var15 = enumParam751;
                case BagItem(enumParam752):
                    var15 = enumParam752;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam753):
                    var15 = enumParam753;
                case PreciousLoot(enumParam754):
                    var15 = enumParam754;
                case Meta(enumParam755):
                    var15 = enumParam755;
                case Perk(enumParam756):
                    var15 = enumParam756;
                case Skin(enumParam757):
                    var15 = enumParam757;
                case Head(enumParam758):
                    var15 = enumParam758;
                case Aspect(enumParam759):
                    var15 = enumParam759;
                case BossRushStatueUnlock(enumParam760):
                    var15 = enumParam760;
            }
            item3._itemData = dataItem.byId.get(var15);
        }
        th.filterByGrenadeDistance(cast(item3._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float), null);
        var var25: Array<Entity> = ([] : Array<Entity>);
        for (var32 in th.currents) {
            if (!var32.out) {
                var25.push(var32.e);
            }
        }
        var targets: Array<Entity> = var25;
        for (e in targets) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam761):
                        var15 = enumParam761;
                    case Active(enumParam762):
                        var15 = enumParam762;
                    case Talisman(enumParam763):
                        var15 = enumParam763;
                    case BagItem(enumParam764):
                        var15 = enumParam764;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam765):
                        var15 = enumParam765;
                    case PreciousLoot(enumParam766):
                        var15 = enumParam766;
                    case Meta(enumParam767):
                        var15 = enumParam767;
                    case Perk(enumParam768):
                        var15 = enumParam768;
                    case Skin(enumParam769):
                        var15 = enumParam769;
                    case Head(enumParam770):
                        var15 = enumParam770;
                    case Aspect(enumParam771):
                        var15 = enumParam771;
                    case BossRushStatueUnlock(enumParam772):
                        var15 = enumParam772;
                }
                item4._itemData = dataItem2.byId.get(var15);
            }
            var ratio: Float = super.getIntensityFromDist(e, cast(item4._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float));
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam773):
                        var15 = enumParam773;
                    case Active(enumParam774):
                        var15 = enumParam774;
                    case Talisman(enumParam775):
                        var15 = enumParam775;
                    case BagItem(enumParam776):
                        var15 = enumParam776;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam777):
                        var15 = enumParam777;
                    case PreciousLoot(enumParam778):
                        var15 = enumParam778;
                    case Meta(enumParam779):
                        var15 = enumParam779;
                    case Perk(enumParam780):
                        var15 = enumParam780;
                    case Skin(enumParam781):
                        var15 = enumParam781;
                    case Head(enumParam782):
                        var15 = enumParam782;
                    case Aspect(enumParam783):
                        var15 = enumParam783;
                    case BossRushStatueUnlock(enumParam784):
                        var15 = enumParam784;
                }
                item5._itemData = dataItem3.byId.get(var15);
            }
            var propsPower: Dynamic = item5._itemData.props.power;
            var valueRnd1: libs.Rand = null;
            var valueAvg1: Bool = false;
            if (propsPower == null) {
                var179 = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var179 = cast(propsPower, Float);
                    case TBool:
                        var179 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var var47: Array<Float> = propsPower;
                            if (var47.length == 1) {
                                if (valueAvg1 || Cdb.NO_RANDOM) {
                                    var179 = var47[0];
                                } else {
                                    var var195: Float = var47[0];
                                    if (valueRnd1 == null) {
                                        var50 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var50 = 0.9 + valueRnd1.rand() * 0.20000000000000007;
                                    }
                                    var var217: Float = var195 * var50;
                                    var var230: Float = (Type.typeof(var47[0]) == Type.ValueType.TInt ? Std.int((var217 > 0.0 ? var217 + 0.5 : (var217 < 0.0 ? var217 - 0.5 : 0.0))) : var217);
                                    var179 = var230;
                                }
                            } else {
                                if (valueAvg1) {
                                    var179 = (var47[0] + var47[1]) * 0.5;
                                } else {
                                    if (valueRnd1 == null) {
                                        var var248: Float = var47[0];
                                        var var254: Float;
                                        var254 = var47[1];
                                        var179 = var248 + Math.random() * (var254 - var248);
                                    } else {
                                        var var264: Float = var47[0];
                                        var179 = var264 + valueRnd1.rand() * (var47[1] - var264);
                                    }
                                }
                            }
                    case TClass(String):
                        var15 = (propsPower == null ? null : Std.string(propsPower)).substr(1, 999);
                        var179 = cast(Std.parseInt("0x" + var15), Int);
                    default:
                        var179 = 0.0;
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, var179 * ratio);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.bump(0.4 * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * ratio, ratio * -0.2);
            }
        }
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item6.kind;
            switch (kind5) {
                case Weapon(enumParam785):
                    var15 = enumParam785;
                case Active(enumParam786):
                    var15 = enumParam786;
                case Talisman(enumParam787):
                    var15 = enumParam787;
                case BagItem(enumParam788):
                    var15 = enumParam788;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam789):
                    var15 = enumParam789;
                case PreciousLoot(enumParam790):
                    var15 = enumParam790;
                case Meta(enumParam791):
                    var15 = enumParam791;
                case Perk(enumParam792):
                    var15 = enumParam792;
                case Skin(enumParam793):
                    var15 = enumParam793;
                case Head(enumParam794):
                    var15 = enumParam794;
                case Aspect(enumParam795):
                    var15 = enumParam795;
                case BossRushStatueUnlock(enumParam796):
                    var15 = enumParam796;
            }
            item6._itemData = dataItem4.byId.get(var15);
        }
        var var361: Float = cast(item6._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float);
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
            switch (kind6) {
                case Weapon(enumParam797):
                    var15 = enumParam797;
                case Active(enumParam798):
                    var15 = enumParam798;
                case Talisman(enumParam799):
                    var15 = enumParam799;
                case BagItem(enumParam800):
                    var15 = enumParam800;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam801):
                    var15 = enumParam801;
                case PreciousLoot(enumParam802):
                    var15 = enumParam802;
                case Meta(enumParam803):
                    var15 = enumParam803;
                case Perk(enumParam804):
                    var15 = enumParam804;
                case Skin(enumParam805):
                    var15 = enumParam805;
                case Head(enumParam806):
                    var15 = enumParam806;
                case Aspect(enumParam807):
                    var15 = enumParam807;
                case BossRushStatueUnlock(enumParam808):
                    var15 = enumParam808;
            }
            item7._itemData = dataItem5.byId.get(var15);
        }
        var propsPower2: Dynamic = item7._itemData.props.power;
        var valueRnd2: libs.Rand = null;
        var valueAvg2: Bool = false;
        if (propsPower2 == null) {
            var390 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof3) {
                case TInt, TFloat:
                    var390 = cast(propsPower2, Float);
                case TBool:
                    var390 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var var402: Array<Float> = propsPower2;
                        if (var402.length == 1) {
                            if (valueAvg2 || Cdb.NO_RANDOM) {
                                var390 = var402[0];
                            } else {
                                var var415: Float = var402[0];
                                if (valueRnd2 == null) {
                                    var424 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var424 = 0.9 + valueRnd2.rand() * 0.20000000000000007;
                                }
                                var var442: Float = var415 * var424;
                                var var458: Float = (Type.typeof(var402[0]) == Type.ValueType.TInt ? Std.int((var442 > 0.0 ? var442 + 0.5 : (var442 < 0.0 ? var442 - 0.5 : 0.0))) : var442);
                                var390 = var458;
                            }
                        } else {
                            if (valueAvg2) {
                                var390 = (var402[0] + var402[1]) * 0.5;
                            } else {
                                if (valueRnd2 == null) {
                                    var var476: Float = var402[0];
                                    var var482: Float = var402[1];
                                    var390 = var476 + Math.random() * (var482 - var476);
                                } else {
                                    var var492: Float = var402[0];
                                    var390 = var492 + valueRnd2.rand() * (var402[1] - var492);
                                }
                            }
                        }
                case TClass(String):
                    var15 = (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999);
                    var390 = cast(Std.parseInt("0x" + var15), Int);
                default:
                    var390 = 0.0;
            }
        }
        if (!(0.0 >= var390) && this._level != null) {
            var genBit1: Null<Int> = null;
            var lootBit1: Null<Int> = null;
            var var60: Null<Int> = 5;
            var metaBit1: Null<Int> = null;
            var visualBit1: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            var var537: Bool = (genBit1 != null ? infosFlagsProps.genFlags & 1 << cast(genBit1, Int) != 0 : (lootBit1 != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit1, Int) != 0 : (var60 != null ? infosFlagsProps.gameplayFlags & 1 << cast(var60, Int) != 0 : (metaBit1 != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit1, Int) != 0 : (visualBit1 != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit1, Int) != 0 : true)))));
            if (var537) {
                for (var566 in this._level.listCurrentQuadElements) {
                    if (var566 == null) {
                        var570 = 99999.0;
                    } else {
                        if (var566 == null) {
                            var572 = 99999.0;
                        } else {
                            var var582: Float = this.cx + this.xr - (var566.cx + var566.xr);
                            var var595: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (var566.cy + var566.yr - 0.020833333333333332 * var566.hei);
                            var572 = var582 * var582 + var595 * var595;
                        }
                        var570 = Math.sqrt(var572);
                    }
                    if (var570 < var361) {
                        var var601: Float = var390 * super.getIntensityFromDist(var566, var361);
                        if (var601 <= 0.0) {
                            continue;
                        }
                        var var603: Bool = true;
                        if (this.parent != null) {
                            var603 = Std.is(this.parent, en.Hero);
                        }
                        if (var603) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var601, null, var566);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var601, null, var566);
                        }
                    }
                }
            }
        }
        var var612: pr.Level = this._level;
        var var616: Float = (this.cx + this.xr) * 24.0;
        var var628: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam809):
                    var15 = enumParam809;
                case Active(enumParam810):
                    var15 = enumParam810;
                case Talisman(enumParam811):
                    var15 = enumParam811;
                case BagItem(enumParam812):
                    var15 = enumParam812;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam813):
                    var15 = enumParam813;
                case PreciousLoot(enumParam814):
                    var15 = enumParam814;
                case Meta(enumParam815):
                    var15 = enumParam815;
                case Perk(enumParam816):
                    var15 = enumParam816;
                case Skin(enumParam817):
                    var15 = enumParam817;
                case Head(enumParam818):
                    var15 = enumParam818;
                case Aspect(enumParam819):
                    var15 = enumParam819;
                case BossRushStatueUnlock(enumParam820):
                    var15 = enumParam820;
            }
            item8._itemData = dataItem6.byId.get(var15);
        }
        FlashLight.create(var612, var616, var628, 7625956, cast(item8._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float) * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var681: Float = (this.cx + this.xr) * 24.0;
        var var693: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam821):
                    var15 = enumParam821;
                case Active(enumParam822):
                    var15 = enumParam822;
                case Talisman(enumParam823):
                    var15 = enumParam823;
                case BagItem(enumParam824):
                    var15 = enumParam824;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam825):
                    var15 = enumParam825;
                case PreciousLoot(enumParam826):
                    var15 = enumParam826;
                case Meta(enumParam827):
                    var15 = enumParam827;
                case Perk(enumParam828):
                    var15 = enumParam828;
                case Skin(enumParam829):
                    var15 = enumParam829;
                case Head(enumParam830):
                    var15 = enumParam830;
                case Aspect(enumParam831):
                    var15 = enumParam831;
                case BossRushStatueUnlock(enumParam832):
                    var15 = enumParam832;
            }
            item9._itemData = dataItem7.byId.get(var15);
        }
        fx2.deflagration(var681, var693, cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float) * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
