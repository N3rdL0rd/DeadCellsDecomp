// This file has been completely decompiled.
package pow;

import ui.HUD;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class GardenerSicklesPower extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.GardenerSicklesPower);

    public var leftSickle: en.bu.GardenerSickleBullet;
    public var rightSickle: en.bu.GardenerSickleBullet;
    public var leftSickle2: en.bu.GardenerSickleBullet;
    public var rightSickle2: en.bu.GardenerSickleBullet;
    public var delayer: Delayer;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        this.delayer = new Delayer(60.0);
        var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String;
        var cdInst: tool.Cooldown.CdInst;
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam128):
                        var14 = enumParam128;
                    case Active(enumParam129):
                        var14 = enumParam129;
                    case Talisman(enumParam130):
                        var14 = enumParam130;
                    case BagItem(enumParam131):
                        var14 = enumParam131;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam132):
                        var14 = enumParam132;
                    case PreciousLoot(enumParam133):
                        var14 = enumParam133;
                    case Meta(enumParam134):
                        var14 = enumParam134;
                    case Perk(enumParam135):
                        var14 = enumParam135;
                    case Skin(enumParam136):
                        var14 = enumParam136;
                    case Head(enumParam137):
                        var14 = enumParam137;
                    case Aspect(enumParam138):
                        var14 = enumParam138;
                    case BossRushStatueUnlock(enumParam139):
                        var14 = enumParam139;
                }
                item3._itemData = dataItem.byId.get(var14);
            }
            var8 = (cast item3._itemData);
        }
        var castTime: Null<Float> = var8.props.castTime;
        this.owner.spr.get_anim().play("smokeBombAtk", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var var76: Float = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var76;
        }
        this.owner.setAffectS(5, cast(castTime, Float));
        this.owner.setAffectS(4, cast(castTime, Float));
        (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
        var cd2: tool.Cooldown = this.cd;
        var var101: Float = Math.ffloor(cast(castTime, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2000683008);
        if (get2 != null && var101 < get2.frames && false) {
        } else {
            if (var101 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var101;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2000683008, var101);
                    cd2.fastCheck.set(-2000683008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.setDurationS(99999.0);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_sickle_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        HUD.ME.setSkillFade(this.item, true);
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!pr.Game.ME.hasCinematic()) {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        }
        HUD.ME.setSkillFade(this.item, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "cast") {
            this.finishCast();
        }
    }

    public function throwSickle(dir: Int): en.bu.GardenerSickleBullet {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var var12: String;
        if (this.item == null) {
            var6 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam137):
                        var12 = enumParam137;
                    case Active(enumParam138):
                        var12 = enumParam138;
                    case Talisman(enumParam139):
                        var12 = enumParam139;
                    case BagItem(enumParam140):
                        var12 = enumParam140;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam141):
                        var12 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var12 = enumParam142;
                    case Meta(enumParam143):
                        var12 = enumParam143;
                    case Perk(enumParam144):
                        var12 = enumParam144;
                    case Skin(enumParam145):
                        var12 = enumParam145;
                    case Head(enumParam146):
                        var12 = enumParam146;
                    case Aspect(enumParam147):
                        var12 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var12 = enumParam148;
                }
                item4._itemData = dataItem.byId.get(var12);
            }
            var6 = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var6.props.power);
        atk.addTag(14);
        atk.addTag(7);
        var ang: Float = Math.PI * 0.5 + dir * Math.PI * 0.25;
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var23 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam149):
                        var12 = enumParam149;
                    case Active(enumParam150):
                        var12 = enumParam150;
                    case Talisman(enumParam151):
                        var12 = enumParam151;
                    case BagItem(enumParam152):
                        var12 = enumParam152;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam153):
                        var12 = enumParam153;
                    case PreciousLoot(enumParam154):
                        var12 = enumParam154;
                    case Meta(enumParam155):
                        var12 = enumParam155;
                    case Perk(enumParam156):
                        var12 = enumParam156;
                    case Skin(enumParam157):
                        var12 = enumParam157;
                    case Head(enumParam158):
                        var12 = enumParam158;
                    case Aspect(enumParam159):
                        var12 = enumParam159;
                    case BossRushStatueUnlock(enumParam160):
                        var12 = enumParam160;
                }
                item5._itemData = dataItem2.byId.get(var12);
            }
            var23 = (cast item5._itemData);
        }
        var b: en.bu.GardenerSickleBullet = new en.bu.GardenerSickleBullet(owner3, atk, ang, cast(var23.props.bonus, Float), dir);
        b.init();
        b.pierceCount += 99999;
        b.ignoreWalls = true;
        b.maxDist = 2399976.0;
        var bCd: tool.Cooldown = b.cd;
        var bCd2: tool.Cooldown = b.cd;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var30 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam161):
                        var12 = enumParam161;
                    case Active(enumParam162):
                        var12 = enumParam162;
                    case Talisman(enumParam163):
                        var12 = enumParam163;
                    case BagItem(enumParam164):
                        var12 = enumParam164;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam165):
                        var12 = enumParam165;
                    case PreciousLoot(enumParam166):
                        var12 = enumParam166;
                    case Meta(enumParam167):
                        var12 = enumParam167;
                    case Perk(enumParam168):
                        var12 = enumParam168;
                    case Skin(enumParam169):
                        var12 = enumParam169;
                    case Head(enumParam170):
                        var12 = enumParam170;
                    case Aspect(enumParam171):
                        var12 = enumParam171;
                    case BossRushStatueUnlock(enumParam172):
                        var12 = enumParam172;
                }
                item6._itemData = dataItem3.byId.get(var12);
            }
            var30 = (cast item6._itemData);
        }
        var var119: Float = Math.ffloor(cast(var30.props.lock, Float) * bCd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = bCd.fastCheck.get(-1998585856);
        if (get2 != null && var119 < get2.frames && false) {
        } else {
            if (var119 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var119;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(-1998585856, var119);
                    bCd.fastCheck.set(-1998585856, cdInst);
                    bCd.cdList.push(cdInst);
                }
            }
        }
        return b;
    }

    public function finishCast(): Void {
        this.leftSickle = this.throwSickle(-1);
        this.rightSickle = this.throwSickle(1);
        this.leftSickle.setOtherSickle(this.rightSickle);
        this.rightSickle.setOtherSickle(this.leftSickle);
        if (this.item.hasAffix("DoubleBullets")) {
            this.delayer.addS(null, function() {
        this.leftSickle2 = this.throwSickle(-1);
        this.rightSickle2 = this.throwSickle(1);
        this.leftSickle2.setOtherSickle(this.rightSickle2);
        this.rightSickle2.setOtherSickle(this.leftSickle2);
    }, 0.15);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null) {
            this.delayer.update(this.owner._level.tmod);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd != null && this.cd.fastCheck.exists(-2000683008)) {
            return;
        }
        if ((this.leftSickle == null || this.leftSickle.destroyed) && (this.rightSickle == null || this.rightSickle.destroyed) && (this.leftSickle2 == null || this.leftSickle2.destroyed) && (this.rightSickle2 == null || this.rightSickle2.destroyed) && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public override function getCLID(): Int {
        return pow.GardenerSicklesPower.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.leftSickle);
        __ctx.addKnownRef(this.rightSickle);
        __ctx.addKnownRef(this.leftSickle2);
        __ctx.addKnownRef(this.rightSickle2);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("leftSickle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.GardenerSickleBullet"));
        schema.fieldsNames.push("rightSickle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.GardenerSickleBullet"));
        schema.fieldsNames.push("leftSickle2");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.GardenerSickleBullet"));
        schema.fieldsNames.push("rightSickle2");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.GardenerSickleBullet"));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.GardenerSicklesPower.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.leftSickle = (cast __ctx.getRef(en.bu.GardenerSickleBullet, en.bu.GardenerSickleBullet.__clid) : en.bu.GardenerSickleBullet);
        this.rightSickle = (cast __ctx.getRef(en.bu.GardenerSickleBullet, en.bu.GardenerSickleBullet.__clid) : en.bu.GardenerSickleBullet);
        this.leftSickle2 = (cast __ctx.getRef(en.bu.GardenerSickleBullet, en.bu.GardenerSickleBullet.__clid) : en.bu.GardenerSickleBullet);
        this.rightSickle2 = (cast __ctx.getRef(en.bu.GardenerSickleBullet, en.bu.GardenerSickleBullet.__clid) : en.bu.GardenerSickleBullet);
    }
}
