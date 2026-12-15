// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
import en.Active;
class FireBomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.FireBomb);
    public static var __eclids: Array<Int> = [56335, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "fireBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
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
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.FireBomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.FireBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var12: String = "";
        var var107: Null<Float>;
        var var146: Null<Float>;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var186: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var power4: Dynamic;
        var a: tool.atk.AttackData;
        var parent2: en.Hero;
        var item4: tool.InventItem;
        var item5: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var dotDmg: Float;
        var item6: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var275: Null<Float>;
        var var306: Float;
        var var418: String;
        var var59: Array<Float>;
        var var322: Float;
        var var62: Float;
        var var332: Float;
        var var344: Float;
        var var357: Float;
        var var375: Float;
        var var391: Float;
        var var399: Float;
        var var436: Bool;
        var var469: Float;
        var var471: Float;
        var var481: Float;
        var var494: Float;
        var var500: Bool;
        var var564: Null<Float>;
        var var640: Null<Float>;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item3.kind;
            switch (kind5) {
                case Weapon(enumParam661):
                    var12 = enumParam661;
                case Active(enumParam662):
                    var12 = enumParam662;
                case Talisman(enumParam663):
                    var12 = enumParam663;
                case BagItem(enumParam664):
                    var12 = enumParam664;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam665):
                    var12 = enumParam665;
                case PreciousLoot(enumParam666):
                    var12 = enumParam666;
                case Meta(enumParam667):
                    var12 = enumParam667;
                case Perk(enumParam668):
                    var12 = enumParam668;
                case Skin(enumParam669):
                    var12 = enumParam669;
                case Head(enumParam670):
                    var12 = enumParam670;
                case Aspect(enumParam671):
                    var12 = enumParam671;
                case BossRushStatueUnlock(enumParam672):
                    var12 = enumParam672;
            }
            item3._itemData = dataItem4.byId.get(var12);
        }
        var commonPropsExplosionRange: Float = cast(item3._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var107 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var107 = cast 1;
        }
        Bresenham.iterateDisc(cx2, cy2, Std.int(commonPropsExplosionRange * cast(var107, Float)), function(x: Int, y: Int) {
        var item3: LevelMap;
        var var10: LevelMap;
        var var72: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var27: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        if (this._level == null) {
            item3 = null;
        } else {
            item3 = this._level.map;
        }
        if (x < 0 || x >= item3.wid || y + 1 < 0 || y + 1 >= item3.hei || item3.collisions[x + (y + 1) * item3.wid] & 1 != 0) {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var72 = !(x < 0 || x >= var10.wid || y < 0 || y >= var10.hei || var10.collisions[x + y * var10.wid] & 1 != 0);
        } else {
            var72 = false;
        }
        if (var72 && this.sightCheckCase(x, y, false, null)) {
            var var74: pr.Level = this._level;
            var var76: Float = 0.8 + Math.random() * 0.3999999999999999;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                dataItem = Data.item;
                kind2 = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam154):
                        var27 = enumParam154;
                    case Active(enumParam155):
                        var27 = enumParam155;
                    case Talisman(enumParam156):
                        var27 = enumParam156;
                    case BagItem(enumParam157):
                        var27 = enumParam157;
                    case __D_Passive:
                        var27 = null;
                    case Consumable(enumParam158):
                        var27 = enumParam158;
                    case PreciousLoot(enumParam159):
                        var27 = enumParam159;
                    case Meta(enumParam160):
                        var27 = enumParam160;
                    case Perk(enumParam161):
                        var27 = enumParam161;
                    case Skin(enumParam162):
                        var27 = enumParam162;
                    case Head(enumParam163):
                        var27 = enumParam163;
                    case Aspect(enumParam164):
                        var27 = enumParam164;
                    case BossRushStatueUnlock(enumParam165):
                        var27 = enumParam165;
                }
                arg0Item._itemData = dataItem.byId.get(var27);
            }
            var var93: Float = var76 * cast(arg0Item._itemData.props.aoeDuration, Float);
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                dataItem2 = Data.item;
                kind3 = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(enumParam166):
                        var27 = enumParam166;
                    case Active(enumParam167):
                        var27 = enumParam167;
                    case Talisman(enumParam168):
                        var27 = enumParam168;
                    case BagItem(enumParam169):
                        var27 = enumParam169;
                    case __D_Passive:
                        var27 = null;
                    case Consumable(enumParam170):
                        var27 = enumParam170;
                    case PreciousLoot(enumParam171):
                        var27 = enumParam171;
                    case Meta(enumParam172):
                        var27 = enumParam172;
                    case Perk(enumParam173):
                        var27 = enumParam173;
                    case Skin(enumParam174):
                        var27 = enumParam174;
                    case Head(enumParam175):
                        var27 = enumParam175;
                    case Aspect(enumParam176):
                        var27 = enumParam176;
                    case BossRushStatueUnlock(enumParam177):
                        var27 = enumParam177;
                }
                arg0Item2._itemData = dataItem2.byId.get(var27);
            }
            var propsDuration: Null<Float> = arg0Item2._itemData.props.duration;
            var arg0Item3: tool.InventItem = this.item;
            if (arg0Item3._itemData == null) {
                dataItem3 = Data.item;
                kind4 = arg0Item3.kind;
                switch (kind4) {
                    case Weapon(enumParam178):
                        var27 = enumParam178;
                    case Active(enumParam179):
                        var27 = enumParam179;
                    case Talisman(enumParam180):
                        var27 = enumParam180;
                    case BagItem(enumParam181):
                        var27 = enumParam181;
                    case __D_Passive:
                        var27 = null;
                    case Consumable(enumParam182):
                        var27 = enumParam182;
                    case PreciousLoot(enumParam183):
                        var27 = enumParam183;
                    case Meta(enumParam184):
                        var27 = enumParam184;
                    case Perk(enumParam185):
                        var27 = enumParam185;
                    case Skin(enumParam186):
                        var27 = enumParam186;
                    case Head(enumParam187):
                        var27 = enumParam187;
                    case Aspect(enumParam188):
                        var27 = enumParam188;
                    case BossRushStatueUnlock(enumParam189):
                        var27 = enumParam189;
                }
                arg0Item3._itemData = dataItem3.byId.get(var27);
            }
            var74.addAreaAffectS(x, y, var93, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(arg0Item3._itemData.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item7.kind;
            switch (kind6) {
                case Weapon(enumParam673):
                    var12 = enumParam673;
                case Active(enumParam674):
                    var12 = enumParam674;
                case Talisman(enumParam675):
                    var12 = enumParam675;
                case BagItem(enumParam676):
                    var12 = enumParam676;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam677):
                    var12 = enumParam677;
                case PreciousLoot(enumParam678):
                    var12 = enumParam678;
                case Meta(enumParam679):
                    var12 = enumParam679;
                case Perk(enumParam680):
                    var12 = enumParam680;
                case Skin(enumParam681):
                    var12 = enumParam681;
                case Head(enumParam682):
                    var12 = enumParam682;
                case Aspect(enumParam683):
                    var12 = enumParam683;
                case BossRushStatueUnlock(enumParam684):
                    var12 = enumParam684;
            }
            item7._itemData = dataItem5.byId.get(var12);
        }
        var commonPropsExplosionRange2: Float = cast(item7._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var146 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var146 = cast 1;
        }
        th.filterByGrenadeDistance(commonPropsExplosionRange2 * cast(var146, Float), null);
        var var32: Array<Entity> = ([] : Array<Entity>);
        for (var37 in th.currents) {
            if (!var37.out) {
                var32.push(var37.e);
            }
        }
        var targets: Array<Entity> = var32;
        for (e in targets) {
            item8 = this.item;
            if (item8._itemData == null) {
                dataItem6 = Data.item;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam685):
                        var12 = enumParam685;
                    case Active(enumParam686):
                        var12 = enumParam686;
                    case Talisman(enumParam687):
                        var12 = enumParam687;
                    case BagItem(enumParam688):
                        var12 = enumParam688;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam689):
                        var12 = enumParam689;
                    case PreciousLoot(enumParam690):
                        var12 = enumParam690;
                    case Meta(enumParam691):
                        var12 = enumParam691;
                    case Perk(enumParam692):
                        var12 = enumParam692;
                    case Skin(enumParam693):
                        var12 = enumParam693;
                    case Head(enumParam694):
                        var12 = enumParam694;
                    case Aspect(enumParam695):
                        var12 = enumParam695;
                    case BossRushStatueUnlock(enumParam696):
                        var12 = enumParam696;
                }
                item8._itemData = dataItem6.byId.get(var12);
            }
            var186 = item8._itemData;
            props2 = item8._itemData.props;
            power4 = props2.power;
            a = tool.atk.AttackUtils.createFromHeroGrenade(this, props2.power);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                parent2 = (cast this.parent : en.Hero);
                item4 = this.item;
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item5.kind;
                    switch (kind8) {
                        case Weapon(enumParam697):
                            var12 = enumParam697;
                        case Active(enumParam698):
                            var12 = enumParam698;
                        case Talisman(enumParam699):
                            var12 = enumParam699;
                        case BagItem(enumParam700):
                            var12 = enumParam700;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam701):
                            var12 = enumParam701;
                        case PreciousLoot(enumParam702):
                            var12 = enumParam702;
                        case Meta(enumParam703):
                            var12 = enumParam703;
                        case Perk(enumParam704):
                            var12 = enumParam704;
                        case Skin(enumParam705):
                            var12 = enumParam705;
                        case Head(enumParam706):
                            var12 = enumParam706;
                        case Aspect(enumParam707):
                            var12 = enumParam707;
                        case BossRushStatueUnlock(enumParam708):
                            var12 = enumParam708;
                    }
                    item5._itemData = dataItem7.byId.get(var12);
                }
                dotDmg = parent2.getDoTValue(item4, item5._itemData.props.dps, e, null);
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem8 = Data.item;
                    kind9 = item6.kind;
                    switch (kind9) {
                        case Weapon(enumParam709):
                            var12 = enumParam709;
                        case Active(enumParam710):
                            var12 = enumParam710;
                        case Talisman(enumParam711):
                            var12 = enumParam711;
                        case BagItem(enumParam712):
                            var12 = enumParam712;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam713):
                            var12 = enumParam713;
                        case PreciousLoot(enumParam714):
                            var12 = enumParam714;
                        case Meta(enumParam715):
                            var12 = enumParam715;
                        case Perk(enumParam716):
                            var12 = enumParam716;
                        case Skin(enumParam717):
                            var12 = enumParam717;
                        case Head(enumParam718):
                            var12 = enumParam718;
                        case Aspect(enumParam719):
                            var12 = enumParam719;
                        case BossRushStatueUnlock(enumParam720):
                            var12 = enumParam720;
                    }
                    item6._itemData = dataItem8.byId.get(var12);
                }
                e.setAffectS(88, cast(item6._itemData.props.duration, Float), dotDmg, null);
            }
        }
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item9.kind;
            switch (kind10) {
                case Weapon(enumParam721):
                    var12 = enumParam721;
                case Active(enumParam722):
                    var12 = enumParam722;
                case Talisman(enumParam723):
                    var12 = enumParam723;
                case BagItem(enumParam724):
                    var12 = enumParam724;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam725):
                    var12 = enumParam725;
                case PreciousLoot(enumParam726):
                    var12 = enumParam726;
                case Meta(enumParam727):
                    var12 = enumParam727;
                case Perk(enumParam728):
                    var12 = enumParam728;
                case Skin(enumParam729):
                    var12 = enumParam729;
                case Head(enumParam730):
                    var12 = enumParam730;
                case Aspect(enumParam731):
                    var12 = enumParam731;
                case BossRushStatueUnlock(enumParam732):
                    var12 = enumParam732;
            }
            item9._itemData = dataItem9.byId.get(var12);
        }
        var commonPropsExplosionRange3: Float = cast(item9._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var275 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var275 = cast 1;
        }
        var var279: Float = commonPropsExplosionRange3 * cast(var275, Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind11: tool.InventItemKind = item10.kind;
            switch (kind11) {
                case Weapon(enumParam733):
                    var12 = enumParam733;
                case Active(enumParam734):
                    var12 = enumParam734;
                case Talisman(enumParam735):
                    var12 = enumParam735;
                case BagItem(enumParam736):
                    var12 = enumParam736;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam737):
                    var12 = enumParam737;
                case PreciousLoot(enumParam738):
                    var12 = enumParam738;
                case Meta(enumParam739):
                    var12 = enumParam739;
                case Perk(enumParam740):
                    var12 = enumParam740;
                case Skin(enumParam741):
                    var12 = enumParam741;
                case Head(enumParam742):
                    var12 = enumParam742;
                case Aspect(enumParam743):
                    var12 = enumParam743;
                case BossRushStatueUnlock(enumParam744):
                    var12 = enumParam744;
            }
            item10._itemData = dataItem10.byId.get(var12);
        }
        var propsPower: Dynamic = item10._itemData.props.power;
        if (propsPower == null) {
            var306 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var306 = cast(propsPower, Float);
                case TBool:
                    var306 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var56):
                    if (var56 != hl.types.ArrayBase) {
                        if (var56 != String) {
                            var306 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var418 = null;
                            } else {
                                var418 = Std.string(propsPower);
                            }
                            var12 = var418.substr(1, 999);
                            var306 = cast(Std.parseInt("0x" + var12), Int);
                        }
                    } else {
                        var59 = propsPower;
                        if (var59.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var322 = var59[0];
                                if (null == null) {
                                    var62 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var332 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var332;
                                    var62 = 0.9 + ((Std.int(var332) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var344 = var322 * var62;
                                if (Type.typeof(var59[0]) == Type.ValueType.TInt) {
                                    var357 = Std.int((var344 > 0.0 ? var344 + 0.5 : (var344 < 0.0 ? var344 - 0.5 : 0.0)));
                                } else {
                                    var357 = var344;
                                }
                                var306 = var357;
                            } else {
                                var306 = var59[0];
                            }
                        } else {
                            if (false) {
                                var306 = (var59[0] + var59[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var375 = var59[0];
                                    var306 = var375 + Math.random() * (var59[1] - var375);
                                } else {
                                    var391 = var59[0];
                                    var399 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var399;
                                    var306 = var391 + ((Std.int(var399) & 1073741823) : Int) % 10007 / 10007.0 * (var59[1] - var391);
                                }
                            }
                        }
                    }
                default:
                    var306 = 0.0;
            }
        }
        if (!(0.0 >= var306) && this._level != null) {
            var var70: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var436 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var436 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var70 != null) {
                        var436 = infosFlagsProps.gameplayFlags & 1 << cast(var70, Int) != 0;
                    } else {
                        if (null != null) {
                            var436 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var436 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var436) {
                for (var465 in this._level.listCurrentQuadElements) {
                    if (var465 == null) {
                        var469 = 99999.0;
                    } else {
                        if (var465 == null) {
                            var471 = 99999.0;
                        } else {
                            var481 = this.cx + this.xr - (var465.cx + var465.xr);
                            var494 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var465.cy + var465.yr - 0.020833333333333332 * var465.hei);
                            var471 = var481 * var481 + var494 * var494;
                        }
                        var469 = Math.sqrt(var471);
                    }
                    if (var469 < var279 && !(0.0 >= var306)) {
                        var500 = true;
                        if (this.parent != null) {
                            var500 = Std.is(this.parent, en.Hero);
                        }
                        if (var500) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var306, null, var465);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var306, null, var465);
                        }
                    }
                }
            }
        }
        var fx2: Fx = this._level.fx;
        var var514: Float = this.cx + this.xr;
        var var526: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind12: tool.InventItemKind = item11.kind;
            switch (kind12) {
                case Weapon(enumParam745):
                    var12 = enumParam745;
                case Active(enumParam746):
                    var12 = enumParam746;
                case Talisman(enumParam747):
                    var12 = enumParam747;
                case BagItem(enumParam748):
                    var12 = enumParam748;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam749):
                    var12 = enumParam749;
                case PreciousLoot(enumParam750):
                    var12 = enumParam750;
                case Meta(enumParam751):
                    var12 = enumParam751;
                case Perk(enumParam752):
                    var12 = enumParam752;
                case Skin(enumParam753):
                    var12 = enumParam753;
                case Head(enumParam754):
                    var12 = enumParam754;
                case Aspect(enumParam755):
                    var12 = enumParam755;
                case BossRushStatueUnlock(enumParam756):
                    var12 = enumParam756;
            }
            item11._itemData = dataItem11.byId.get(var12);
        }
        var commonPropsExplosionRange4: Float = cast(item11._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var564 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var564 = cast 1;
        }
        fx2.fireNova(var514 * 24.0, var526, 24.0 * (commonPropsExplosionRange4 * cast(var564, Float)));
        var var571: Null<Float> = 0.2;
        var var82: Null<Float> = 0.1;
        if (var82 == null) {
            var82 = 0.1;
        }
        if (var571 == null) {
            var571 = 0.35;
        }
        this._level.fx.customMask(16291847, cast(var571, Float), 0.04, cast(var82, Float), cast(var82, Float) * 1.5, null);
        var var585: pr.Level = this._level;
        var var589: Float = this.cx + this.xr;
        var var601: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind13: tool.InventItemKind = item12.kind;
            switch (kind13) {
                case Weapon(enumParam757):
                    var12 = enumParam757;
                case Active(enumParam758):
                    var12 = enumParam758;
                case Talisman(enumParam759):
                    var12 = enumParam759;
                case BagItem(enumParam760):
                    var12 = enumParam760;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam761):
                    var12 = enumParam761;
                case PreciousLoot(enumParam762):
                    var12 = enumParam762;
                case Meta(enumParam763):
                    var12 = enumParam763;
                case Perk(enumParam764):
                    var12 = enumParam764;
                case Skin(enumParam765):
                    var12 = enumParam765;
                case Head(enumParam766):
                    var12 = enumParam766;
                case Aspect(enumParam767):
                    var12 = enumParam767;
                case BossRushStatueUnlock(enumParam768):
                    var12 = enumParam768;
            }
            item12._itemData = dataItem12.byId.get(var12);
        }
        var commonPropsExplosionRange5: Float = cast(item12._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var640 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var640 = cast 1;
        }
        FlashLight.create(var585, var589 * 24.0, var601, 16711680, 24.0 * (commonPropsExplosionRange5 * cast(var640, Float)), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
