// This file has been completely decompiled.
package en.gr;

import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;
class OilBomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.OilBomb);
    public static var __eclids: Array<Int> = [58061, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_oil.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "oilBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var32: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        var var29: Float = var4 + this.radius * this.dir;
        if (this.spr != null) {
            var32 = this.spr.y;
        } else {
            var32 = (this.cy + this.yr) * 24.0;
        }
        fx2.sparkBomb(var29, var32 - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(364904448);
            if (get2 == null || !(var45 < get2.frames) || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(364904448, var45);
                        cd2.fastCheck.set(364904448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 11380222, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.OilBomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.OilBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var16: String = "";
        var var104: Null<Float>;
        var item5: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var142: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var power4: Dynamic;
        var a: tool.atk.AttackData;
        var item4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var166: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var aoeDuration2: Null<Float>;
        var var207: Null<Float>;
        var var237: Float;
        var var349: String;
        var var52: Array<Float>;
        var var253: Float;
        var var55: Float;
        var var263: Float;
        var var275: Float;
        var var288: Float;
        var var306: Float;
        var var322: Float;
        var var330: Float;
        var var367: Bool;
        var var400: Float;
        var var402: Float;
        var var412: Float;
        var var425: Float;
        var var431: Bool;
        var var521: Null<Float>;
        var var596: Null<Float>;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterBySight(null, false, null);
        th.filterUntargetables();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item3.kind;
            switch (kind4) {
                case Weapon(enumParam615):
                    var16 = enumParam615;
                case Active(enumParam616):
                    var16 = enumParam616;
                case Talisman(enumParam617):
                    var16 = enumParam617;
                case BagItem(enumParam618):
                    var16 = enumParam618;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam619):
                    var16 = enumParam619;
                case PreciousLoot(enumParam620):
                    var16 = enumParam620;
                case Meta(enumParam621):
                    var16 = enumParam621;
                case Perk(enumParam622):
                    var16 = enumParam622;
                case Skin(enumParam623):
                    var16 = enumParam623;
                case Head(enumParam624):
                    var16 = enumParam624;
                case Aspect(enumParam625):
                    var16 = enumParam625;
                case BossRushStatueUnlock(enumParam626):
                    var16 = enumParam626;
            }
            item3._itemData = dataItem3.byId.get(var16);
        }
        var commonPropsExplosionRange: Float = cast(item3._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var104 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var104 = cast 1;
        }
        th.filterByGrenadeDistance(commonPropsExplosionRange * cast(var104, Float), null);
        var var26: Array<Entity> = ([] : Array<Entity>);
        for (var33 in th.currents) {
            if (!var33.out) {
                var26.push(var33.e);
            }
        }
        var targets: Array<Entity> = var26;
        for (e in targets) {
            item5 = this.item;
            if (item5._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item5.kind;
                switch (kind5) {
                    case Weapon(enumParam627):
                        var16 = enumParam627;
                    case Active(enumParam628):
                        var16 = enumParam628;
                    case Talisman(enumParam629):
                        var16 = enumParam629;
                    case BagItem(enumParam630):
                        var16 = enumParam630;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam631):
                        var16 = enumParam631;
                    case PreciousLoot(enumParam632):
                        var16 = enumParam632;
                    case Meta(enumParam633):
                        var16 = enumParam633;
                    case Perk(enumParam634):
                        var16 = enumParam634;
                    case Skin(enumParam635):
                        var16 = enumParam635;
                    case Head(enumParam636):
                        var16 = enumParam636;
                    case Aspect(enumParam637):
                        var16 = enumParam637;
                    case BossRushStatueUnlock(enumParam638):
                        var16 = enumParam638;
                }
                item5._itemData = dataItem4.byId.get(var16);
            }
            var142 = item5._itemData;
            props2 = item5._itemData.props;
            power4 = props2.power;
            a = tool.atk.AttackUtils.createFromHeroGrenade(this, props2.power);
            tool.atk.AttackUtils.hit(a, e);
            item4 = this.item;
            if (item4._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item4.kind;
                switch (kind6) {
                    case Weapon(enumParam639):
                        var16 = enumParam639;
                    case Active(enumParam640):
                        var16 = enumParam640;
                    case Talisman(enumParam641):
                        var16 = enumParam641;
                    case BagItem(enumParam642):
                        var16 = enumParam642;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam643):
                        var16 = enumParam643;
                    case PreciousLoot(enumParam644):
                        var16 = enumParam644;
                    case Meta(enumParam645):
                        var16 = enumParam645;
                    case Perk(enumParam646):
                        var16 = enumParam646;
                    case Skin(enumParam647):
                        var16 = enumParam647;
                    case Head(enumParam648):
                        var16 = enumParam648;
                    case Aspect(enumParam649):
                        var16 = enumParam649;
                    case BossRushStatueUnlock(enumParam650):
                        var16 = enumParam650;
                }
                item4._itemData = dataItem5.byId.get(var16);
            }
            var166 = item4._itemData;
            props3 = item4._itemData.props;
            aoeDuration2 = props3.aoeDuration;
            e.setAffectS(94, cast(props3.aoeDuration, Float), cast 0, null);
        }
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item6.kind;
            switch (kind7) {
                case Weapon(enumParam651):
                    var16 = enumParam651;
                case Active(enumParam652):
                    var16 = enumParam652;
                case Talisman(enumParam653):
                    var16 = enumParam653;
                case BagItem(enumParam654):
                    var16 = enumParam654;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam655):
                    var16 = enumParam655;
                case PreciousLoot(enumParam656):
                    var16 = enumParam656;
                case Meta(enumParam657):
                    var16 = enumParam657;
                case Perk(enumParam658):
                    var16 = enumParam658;
                case Skin(enumParam659):
                    var16 = enumParam659;
                case Head(enumParam660):
                    var16 = enumParam660;
                case Aspect(enumParam661):
                    var16 = enumParam661;
                case BossRushStatueUnlock(enumParam662):
                    var16 = enumParam662;
            }
            item6._itemData = dataItem6.byId.get(var16);
        }
        var commonPropsExplosionRange2: Float = cast(item6._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var207 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var207 = cast 1;
        }
        var var210: Float = commonPropsExplosionRange2 * cast(var207, Float);
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item7.kind;
            switch (kind8) {
                case Weapon(enumParam663):
                    var16 = enumParam663;
                case Active(enumParam664):
                    var16 = enumParam664;
                case Talisman(enumParam665):
                    var16 = enumParam665;
                case BagItem(enumParam666):
                    var16 = enumParam666;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam667):
                    var16 = enumParam667;
                case PreciousLoot(enumParam668):
                    var16 = enumParam668;
                case Meta(enumParam669):
                    var16 = enumParam669;
                case Perk(enumParam670):
                    var16 = enumParam670;
                case Skin(enumParam671):
                    var16 = enumParam671;
                case Head(enumParam672):
                    var16 = enumParam672;
                case Aspect(enumParam673):
                    var16 = enumParam673;
                case BossRushStatueUnlock(enumParam674):
                    var16 = enumParam674;
            }
            item7._itemData = dataItem7.byId.get(var16);
        }
        var propsPower: Dynamic = item7._itemData.props.power;
        if (propsPower == null) {
            var237 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var237 = cast(propsPower, Float);
                case TBool:
                    var237 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var49):
                    if (var49 != hl.types.ArrayBase) {
                        if (var49 != String) {
                            var237 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var349 = null;
                            } else {
                                var349 = Std.string(propsPower);
                            }
                            var16 = var349.substr(1, 999);
                            var237 = cast(Std.parseInt("0x" + var16), Int);
                        }
                    } else {
                        var52 = propsPower;
                        if (var52.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var253 = var52[0];
                                if (null == null) {
                                    var55 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var263 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var263;
                                    var55 = 0.9 + ((Std.int(var263) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var275 = var253 * var55;
                                if (Type.typeof(var52[0]) == Type.ValueType.TInt) {
                                    var288 = Std.int((var275 > 0.0 ? var275 + 0.5 : (var275 < 0.0 ? var275 - 0.5 : 0.0)));
                                } else {
                                    var288 = var275;
                                }
                                var237 = var288;
                            } else {
                                var237 = var52[0];
                            }
                        } else {
                            if (false) {
                                var237 = (var52[0] + var52[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var306 = var52[0];
                                    var237 = var306 + Math.random() * (var52[1] - var306);
                                } else {
                                    var322 = var52[0];
                                    var330 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var330;
                                    var237 = var322 + ((Std.int(var330) & 1073741823) : Int) % 10007 / 10007.0 * (var52[1] - var322);
                                }
                            }
                        }
                    }
                default:
                    var237 = 0.0;
            }
        }
        if (!(0.0 >= var237) && this._level != null) {
            var var63: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var367 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var367 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var63 != null) {
                        var367 = infosFlagsProps.gameplayFlags & 1 << cast(var63, Int) != 0;
                    } else {
                        if (null != null) {
                            var367 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var367 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var367) {
                for (var396 in this._level.listCurrentQuadElements) {
                    if (var396 == null) {
                        var400 = 99999.0;
                    } else {
                        if (var396 == null) {
                            var402 = 99999.0;
                        } else {
                            var412 = this.cx + this.xr - (var396.cx + var396.xr);
                            var425 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var396.cy + var396.yr - 0.020833333333333332 * var396.hei);
                            var402 = var412 * var412 + var425 * var425;
                        }
                        var400 = Math.sqrt(var402);
                    }
                    if (var400 < var210 && !(0.0 >= var237)) {
                        var431 = true;
                        if (this.parent != null) {
                            var431 = Std.is(this.parent, en.Hero);
                        }
                        if (var431) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var237, null, var396);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var237, null, var396);
                        }
                    }
                }
            }
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item8: tool.InventItem = this.item;
        if (item8._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item8.kind;
            switch (kind9) {
                case Weapon(enumParam675):
                    var16 = enumParam675;
                case Active(enumParam676):
                    var16 = enumParam676;
                case Talisman(enumParam677):
                    var16 = enumParam677;
                case BagItem(enumParam678):
                    var16 = enumParam678;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam679):
                    var16 = enumParam679;
                case PreciousLoot(enumParam680):
                    var16 = enumParam680;
                case Meta(enumParam681):
                    var16 = enumParam681;
                case Perk(enumParam682):
                    var16 = enumParam682;
                case Skin(enumParam683):
                    var16 = enumParam683;
                case Head(enumParam684):
                    var16 = enumParam684;
                case Aspect(enumParam685):
                    var16 = enumParam685;
                case BossRushStatueUnlock(enumParam686):
                    var16 = enumParam686;
            }
            item8._itemData = dataItem8.byId.get(var16);
        }
        Bresenham.iterateDisc(cx2, cy2, Std.int(cast(item8._itemData.props.distance, Float)), function(x: Int, y: Int) {
        var kind4: String = "";
        var var3: pr.Level = this._level;
        var arg0Item: tool.InventItem = this.item;
        if (arg0Item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = arg0Item.kind;
            switch (kind2) {
                case Weapon(enumParam62):
                    kind4 = enumParam62;
                case Active(enumParam63):
                    kind4 = enumParam63;
                case Talisman(enumParam64):
                    kind4 = enumParam64;
                case BagItem(enumParam65):
                    kind4 = enumParam65;
                case __D_Passive:
                    kind4 = null;
                case Consumable(enumParam66):
                    kind4 = enumParam66;
                case PreciousLoot(enumParam67):
                    kind4 = enumParam67;
                case Meta(enumParam68):
                    kind4 = enumParam68;
                case Perk(enumParam69):
                    kind4 = enumParam69;
                case Skin(enumParam70):
                    kind4 = enumParam70;
                case Head(enumParam71):
                    kind4 = enumParam71;
                case Aspect(enumParam72):
                    kind4 = enumParam72;
                case BossRushStatueUnlock(enumParam73):
                    kind4 = enumParam73;
            }
            arg0Item._itemData = dataItem.byId.get(kind4);
        }
        var propsAoeDuration: Null<Float> = arg0Item._itemData.props.aoeDuration;
        var arg0Item2: tool.InventItem = this.item;
        if (arg0Item2._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = arg0Item2.kind;
            switch (kind3) {
                case Weapon(enumParam74):
                    kind4 = enumParam74;
                case Active(enumParam75):
                    kind4 = enumParam75;
                case Talisman(enumParam76):
                    kind4 = enumParam76;
                case BagItem(enumParam77):
                    kind4 = enumParam77;
                case __D_Passive:
                    kind4 = null;
                case Consumable(enumParam78):
                    kind4 = enumParam78;
                case PreciousLoot(enumParam79):
                    kind4 = enumParam79;
                case Meta(enumParam80):
                    kind4 = enumParam80;
                case Perk(enumParam81):
                    kind4 = enumParam81;
                case Skin(enumParam82):
                    kind4 = enumParam82;
                case Head(enumParam83):
                    kind4 = enumParam83;
                case Aspect(enumParam84):
                    kind4 = enumParam84;
                case BossRushStatueUnlock(enumParam85):
                    kind4 = enumParam85;
            }
            arg0Item2._itemData = dataItem2.byId.get(kind4);
        }
        var3.addAreaAffectS(x, y, cast(propsAoeDuration, Float), 94, cast(arg0Item2._itemData.props.aoeDuration, Float), 0.0, null);
    });
        var fx2: Fx = this._level.fx;
        var var472: Float = this.cx + this.xr;
        var var484: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item9.kind;
            switch (kind10) {
                case Weapon(enumParam687):
                    var16 = enumParam687;
                case Active(enumParam688):
                    var16 = enumParam688;
                case Talisman(enumParam689):
                    var16 = enumParam689;
                case BagItem(enumParam690):
                    var16 = enumParam690;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam691):
                    var16 = enumParam691;
                case PreciousLoot(enumParam692):
                    var16 = enumParam692;
                case Meta(enumParam693):
                    var16 = enumParam693;
                case Perk(enumParam694):
                    var16 = enumParam694;
                case Skin(enumParam695):
                    var16 = enumParam695;
                case Head(enumParam696):
                    var16 = enumParam696;
                case Aspect(enumParam697):
                    var16 = enumParam697;
                case BossRushStatueUnlock(enumParam698):
                    var16 = enumParam698;
            }
            item9._itemData = dataItem9.byId.get(var16);
        }
        var commonPropsExplosionRange3: Float = cast(item9._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var521 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var521 = cast 1;
        }
        fx2.oilNova(var472 * 24.0, var484, 24.0 * (commonPropsExplosionRange3 * cast(var521, Float)));
        var var528: Null<Float> = 0.2;
        var var78: Null<Float> = 0.1;
        if (var78 == null) {
            var78 = 0.1;
        }
        if (var528 == null) {
            var528 = 0.35;
        }
        this._level.fx.customMask(5661097, cast(var528, Float), 0.04, cast(var78, Float), cast(var78, Float) * 1.5, null);
        var var542: pr.Level = this._level;
        var var546: Float = this.cx + this.xr;
        var var558: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind11: tool.InventItemKind = item10.kind;
            switch (kind11) {
                case Weapon(enumParam699):
                    var16 = enumParam699;
                case Active(enumParam700):
                    var16 = enumParam700;
                case Talisman(enumParam701):
                    var16 = enumParam701;
                case BagItem(enumParam702):
                    var16 = enumParam702;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam703):
                    var16 = enumParam703;
                case PreciousLoot(enumParam704):
                    var16 = enumParam704;
                case Meta(enumParam705):
                    var16 = enumParam705;
                case Perk(enumParam706):
                    var16 = enumParam706;
                case Skin(enumParam707):
                    var16 = enumParam707;
                case Head(enumParam708):
                    var16 = enumParam708;
                case Aspect(enumParam709):
                    var16 = enumParam709;
                case BossRushStatueUnlock(enumParam710):
                    var16 = enumParam710;
            }
            item10._itemData = dataItem10.byId.get(var16);
        }
        var commonPropsExplosionRange4: Float = cast(item10._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var596 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var596 = cast 1;
        }
        FlashLight.create(var542, var546 * 24.0, var558, 16711680, 24.0 * (commonPropsExplosionRange4 * cast(var596, Float)), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 0.5);
    }
}
