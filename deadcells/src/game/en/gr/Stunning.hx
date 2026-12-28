// This file has been completely decompiled.
package en.gr;

class Stunning extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.Stunning);
    public static var __eclids: Array<Int> = [46152, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_flash.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "stunningGrenade", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir * 0.8, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei * 0.8, 16769471);
    }

    public override function getCLID(): Int {
        return en.gr.Stunning.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Stunning.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var15: String;
        var var102: Null<Float>;
        var var170: Null<Float>;
        var var233: Null<Float>;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var277: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var power4: Dynamic;
        var a: tool.atk.AttackData;
        var item4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var t: Float;
        var var363: Null<Float>;
        var var395: Float;
        var var508: String;
        var var63: Array<Float>;
        var var411: Float;
        var var417: Float;
        var var422: Float;
        var var434: Float;
        var var447: Float;
        var var465: Float;
        var var481: Float;
        var var489: Float;
        var var528: Bool;
        var var562: Float;
        var var564: Float;
        var var574: Float;
        var var587: Float;
        var var593: Bool;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam607):
                    var15 = enumParam607;
                case Active(enumParam608):
                    var15 = enumParam608;
                case Talisman(enumParam609):
                    var15 = enumParam609;
                case BagItem(enumParam610):
                    var15 = enumParam610;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam611):
                    var15 = enumParam611;
                case PreciousLoot(enumParam612):
                    var15 = enumParam612;
                case Meta(enumParam613):
                    var15 = enumParam613;
                case Perk(enumParam614):
                    var15 = enumParam614;
                case Skin(enumParam615):
                    var15 = enumParam615;
                case Head(enumParam616):
                    var15 = enumParam616;
                case Aspect(enumParam617):
                    var15 = enumParam617;
                case BossRushStatueUnlock(enumParam618):
                    var15 = enumParam618;
            }
            item3._itemData = dataItem.byId.get(var15);
        }
        var commonPropsExplosionRange: Float = cast(item3._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var102 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
        } else {
            var102 = cast 1;
        }
        th.filterByGrenadeDistance(commonPropsExplosionRange * cast(var102, Float), null);
        var var108: Null<Float> = 0.1;
        var var25: Null<Float> = 0.1;
        if (var25 == null) {
            var25 = 0.1;
        }
        if (var108 == null) {
            var108 = 0.35;
        }
        this._level.fx.customMask(16773303, cast(var108, Float), 0.04, cast(var25, Float), cast(var25, Float) * 1.5, null);
        var var117: pr.Level = this._level;
        var var121: Float = this.cx + this.xr;
        var var133: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item5.kind;
            switch (kind3) {
                case Weapon(enumParam619):
                    var15 = enumParam619;
                case Active(enumParam620):
                    var15 = enumParam620;
                case Talisman(enumParam621):
                    var15 = enumParam621;
                case BagItem(enumParam622):
                    var15 = enumParam622;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam623):
                    var15 = enumParam623;
                case PreciousLoot(enumParam624):
                    var15 = enumParam624;
                case Meta(enumParam625):
                    var15 = enumParam625;
                case Perk(enumParam626):
                    var15 = enumParam626;
                case Skin(enumParam627):
                    var15 = enumParam627;
                case Head(enumParam628):
                    var15 = enumParam628;
                case Aspect(enumParam629):
                    var15 = enumParam629;
                case BossRushStatueUnlock(enumParam630):
                    var15 = enumParam630;
            }
            item5._itemData = dataItem2.byId.get(var15);
        }
        var commonPropsExplosionRange3: Float = cast(item5._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var170 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
        } else {
            var170 = cast 1;
        }
        FlashLight.create(var117, var121 * 24.0, var133, 16773303, commonPropsExplosionRange3 * cast(var170, Float) * 24.0 * 1.3, 1.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var186: Float = this.cx + this.xr;
        var var198: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item6.kind;
            switch (kind4) {
                case Weapon(enumParam631):
                    var15 = enumParam631;
                case Active(enumParam632):
                    var15 = enumParam632;
                case Talisman(enumParam633):
                    var15 = enumParam633;
                case BagItem(enumParam634):
                    var15 = enumParam634;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam635):
                    var15 = enumParam635;
                case PreciousLoot(enumParam636):
                    var15 = enumParam636;
                case Meta(enumParam637):
                    var15 = enumParam637;
                case Perk(enumParam638):
                    var15 = enumParam638;
                case Skin(enumParam639):
                    var15 = enumParam639;
                case Head(enumParam640):
                    var15 = enumParam640;
                case Aspect(enumParam641):
                    var15 = enumParam641;
                case BossRushStatueUnlock(enumParam642):
                    var15 = enumParam642;
            }
            item6._itemData = dataItem3.byId.get(var15);
        }
        var commonPropsExplosionRange2: Float = cast(item6._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var233 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
        } else {
            var233 = cast 1;
        }
        fx2.deflagration(var186 * 24.0, var198, commonPropsExplosionRange2 * cast(var233, Float) * 24.0, 16777215, 14869218);
        var var42: Array<Entity> = ([] : Array<Entity>);
        for (var48 in th.currents) {
            if (!var48.out) {
                var42.push(var48.e);
            }
        }
        for (e in var42) {
            item7 = this.item;
            if (item7._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam643):
                        var15 = enumParam643;
                    case Active(enumParam644):
                        var15 = enumParam644;
                    case Talisman(enumParam645):
                        var15 = enumParam645;
                    case BagItem(enumParam646):
                        var15 = enumParam646;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam647):
                        var15 = enumParam647;
                    case PreciousLoot(enumParam648):
                        var15 = enumParam648;
                    case Meta(enumParam649):
                        var15 = enumParam649;
                    case Perk(enumParam650):
                        var15 = enumParam650;
                    case Skin(enumParam651):
                        var15 = enumParam651;
                    case Head(enumParam652):
                        var15 = enumParam652;
                    case Aspect(enumParam653):
                        var15 = enumParam653;
                    case BossRushStatueUnlock(enumParam654):
                        var15 = enumParam654;
                }
                item7._itemData = dataItem4.byId.get(var15);
            }
            var277 = (cast item7._itemData);
            props2 = item7._itemData.props;
            power4 = props2.power;
            a = tool.atk.AttackUtils.createFromHeroGrenade(this, props2.power);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item4.kind;
                    switch (kind6) {
                        case Weapon(enumParam655):
                            var15 = enumParam655;
                        case Active(enumParam656):
                            var15 = enumParam656;
                        case Talisman(enumParam657):
                            var15 = enumParam657;
                        case BagItem(enumParam658):
                            var15 = enumParam658;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam659):
                            var15 = enumParam659;
                        case PreciousLoot(enumParam660):
                            var15 = enumParam660;
                        case Meta(enumParam661):
                            var15 = enumParam661;
                        case Perk(enumParam662):
                            var15 = enumParam662;
                        case Skin(enumParam663):
                            var15 = enumParam663;
                        case Head(enumParam664):
                            var15 = enumParam664;
                        case Aspect(enumParam665):
                            var15 = enumParam665;
                        case BossRushStatueUnlock(enumParam666):
                            var15 = enumParam666;
                    }
                    item4._itemData = dataItem5.byId.get(var15);
                }
                t = cast(item4._itemData.props.duration, Float) * e.getDiminishingFactor(18, 10, 35, null);
                if (this.item.hasAffix("LongStun")) {
                    t *= 1.0 + cast((cast Data.affix.byId.get("LongStun") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
                }
                e.setAffectS(8, t);
            }
        }
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item8.kind;
            switch (kind7) {
                case Weapon(enumParam667):
                    var15 = enumParam667;
                case Active(enumParam668):
                    var15 = enumParam668;
                case Talisman(enumParam669):
                    var15 = enumParam669;
                case BagItem(enumParam670):
                    var15 = enumParam670;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam671):
                    var15 = enumParam671;
                case PreciousLoot(enumParam672):
                    var15 = enumParam672;
                case Meta(enumParam673):
                    var15 = enumParam673;
                case Perk(enumParam674):
                    var15 = enumParam674;
                case Skin(enumParam675):
                    var15 = enumParam675;
                case Head(enumParam676):
                    var15 = enumParam676;
                case Aspect(enumParam677):
                    var15 = enumParam677;
                case BossRushStatueUnlock(enumParam678):
                    var15 = enumParam678;
            }
            item8._itemData = dataItem6.byId.get(var15);
        }
        var commonPropsExplosionRange4: Float = cast(item8._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var363 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
        } else {
            var363 = cast 1;
        }
        var var367: Float = commonPropsExplosionRange4 * cast(var363, Float);
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item9.kind;
            switch (kind8) {
                case Weapon(enumParam679):
                    var15 = enumParam679;
                case Active(enumParam680):
                    var15 = enumParam680;
                case Talisman(enumParam681):
                    var15 = enumParam681;
                case BagItem(enumParam682):
                    var15 = enumParam682;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam683):
                    var15 = enumParam683;
                case PreciousLoot(enumParam684):
                    var15 = enumParam684;
                case Meta(enumParam685):
                    var15 = enumParam685;
                case Perk(enumParam686):
                    var15 = enumParam686;
                case Skin(enumParam687):
                    var15 = enumParam687;
                case Head(enumParam688):
                    var15 = enumParam688;
                case Aspect(enumParam689):
                    var15 = enumParam689;
                case BossRushStatueUnlock(enumParam690):
                    var15 = enumParam690;
            }
            item9._itemData = dataItem7.byId.get(var15);
        }
        var propsPower: Dynamic = item9._itemData.props.power;
        if (propsPower == null) {
            var395 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var395 = cast(propsPower, Float);
                case TBool:
                    var395 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var60):
                    if (var60 != hl.types.ArrayBase) {
                        if (var60 != String) {
                            var395 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var508 = null;
                            } else {
                                var508 = Std.string(propsPower);
                            }
                            var395 = cast(Std.parseInt("0x" + var508.substr(1, 999)), Int);
                        }
                    } else {
                        var63 = propsPower;
                        if (var63.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var411 = var63[0];
                                if (null == null) {
                                    var417 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var422 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var422;
                                    var417 = 0.9 + ((Std.int(var422) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var434 = var411 * var417;
                                if (Type.typeof(var63[0]) == Type.ValueType.TInt) {
                                    var447 = Std.int((var434 > 0.0 ? var434 + 0.5 : (var434 < 0.0 ? var434 - 0.5 : 0.0)));
                                } else {
                                    var447 = var434;
                                }
                                var395 = var447;
                            } else {
                                var395 = var63[0];
                            }
                        } else {
                            if (false) {
                                var395 = (var63[0] + var63[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var465 = var63[0];
                                    var395 = var465 + Math.random() * (var63[1] - var465);
                                } else {
                                    var481 = var63[0];
                                    var489 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var489;
                                    var395 = var481 + ((Std.int(var489) & 1073741823) : Int) % 10007 / 10007.0 * (var63[1] - var481);
                                }
                            }
                        }
                    }
                default:
                    var395 = 0.0;
            }
        }
        if (!(0.0 >= var395) && this._level != null) {
            var var72: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var528 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var528 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var72 != null) {
                        var528 = infosFlagsProps.gameplayFlags & 1 << cast(var72, Int) != 0;
                    } else {
                        if (null != null) {
                            var528 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var528 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var528) {
                for (var558 in this._level.listCurrentQuadElements) {
                    if (var558 == null) {
                        var562 = 99999.0;
                    } else {
                        if (var558 == null) {
                            var564 = 99999.0;
                        } else {
                            var574 = this.cx + this.xr - (var558.cx + var558.xr);
                            var587 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var558.cy + var558.yr - 0.020833333333333332 * var558.hei);
                            var564 = var574 * var574 + var587 * var587;
                        }
                        var562 = Math.sqrt(var564);
                    }
                    if (var562 < var367 && !(0.0 >= var395)) {
                        var593 = true;
                        if (this.parent != null) {
                            var593 = Std.is(this.parent, en.Hero);
                        }
                        if (var593) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var395, null, var558);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var395, null, var558);
                        }
                    }
                }
            }
        }
    }
}
