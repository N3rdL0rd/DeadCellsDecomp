// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class SmokeBomb extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.SmokeBomb);

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var20: String;
        if (this.item == null) {
            var14 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam140):
                        var20 = enumParam140;
                    case Active(enumParam141):
                        var20 = enumParam141;
                    case Talisman(enumParam142):
                        var20 = enumParam142;
                    case BagItem(enumParam143):
                        var20 = enumParam143;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam144):
                        var20 = enumParam144;
                    case PreciousLoot(enumParam145):
                        var20 = enumParam145;
                    case Meta(enumParam146):
                        var20 = enumParam146;
                    case Perk(enumParam147):
                        var20 = enumParam147;
                    case Skin(enumParam148):
                        var20 = enumParam148;
                    case Head(enumParam149):
                        var20 = enumParam149;
                    case Aspect(enumParam150):
                        var20 = enumParam150;
                    case BossRushStatueUnlock(enumParam151):
                        var20 = enumParam151;
                }
                item3._itemData = dataItem.byId.get(var20);
            }
            var14 = item3._itemData;
        }
        var castTime: Null<Float> = var14.props.castTime;
        this.owner.spr.get_anim().play("smokeBombAtk", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var var73: Float = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var73;
        }
        this.owner.setAffectS(5, cast(castTime, Float));
        (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
        var cd2: tool.Cooldown = this.cd;
        var var94: Float = Math.ffloor(cast(castTime, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2000683008);
        if (get2 != null && var94 < get2.frames && false) {
        } else {
            if (var94 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var94;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(-2000683008, var94);
                    cd2.fastCheck.set(-2000683008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var var45: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var45 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam152):
                        var20 = enumParam152;
                    case Active(enumParam153):
                        var20 = enumParam153;
                    case Talisman(enumParam154):
                        var20 = enumParam154;
                    case BagItem(enumParam155):
                        var20 = enumParam155;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam156):
                        var20 = enumParam156;
                    case PreciousLoot(enumParam157):
                        var20 = enumParam157;
                    case Meta(enumParam158):
                        var20 = enumParam158;
                    case Perk(enumParam159):
                        var20 = enumParam159;
                    case Skin(enumParam160):
                        var20 = enumParam160;
                    case Head(enumParam161):
                        var20 = enumParam161;
                    case Aspect(enumParam162):
                        var20 = enumParam162;
                    case BossRushStatueUnlock(enumParam163):
                        var20 = enumParam163;
                }
                item4._itemData = dataItem2.byId.get(var20);
            }
            var45 = item4._itemData;
        }
        super.setDurationS(cast(castTime, Float) + super.getModifiedDuration(cast(var45.props.duration, Float)));
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "cast") {
            this.finishCast();
        }
    }

    public function finishCast(): Void {
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.smokeBombGrenade((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, 48.0, 15132390);
        var owner7: Entity = this.owner;
        var owner4: Entity = this.owner;
        this.owner._level.fx.invisiblityStart((owner7.cx + owner7.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5, 12175323);
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tkb_smoke.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner8: Entity = this.owner;
        var owner5: Entity = this.owner;
        lAudio2.playEventAt(loadCache2, (owner8.cx + owner8.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5, null, null, null);
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var31: String;
        if (this.item == null) {
            var26 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1701):
                        var31 = enumParam1701;
                    case Active(enumParam1702):
                        var31 = enumParam1702;
                    case Talisman(enumParam1703):
                        var31 = enumParam1703;
                    case BagItem(enumParam1704):
                        var31 = enumParam1704;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam1705):
                        var31 = enumParam1705;
                    case PreciousLoot(enumParam1706):
                        var31 = enumParam1706;
                    case Meta(enumParam1707):
                        var31 = enumParam1707;
                    case Perk(enumParam1708):
                        var31 = enumParam1708;
                    case Skin(enumParam1709):
                        var31 = enumParam1709;
                    case Head(enumParam1710):
                        var31 = enumParam1710;
                    case Aspect(enumParam1711):
                        var31 = enumParam1711;
                    case BossRushStatueUnlock(enumParam1712):
                        var31 = enumParam1712;
                }
                item3._itemData = dataItem.byId.get(var31);
            }
            var26 = item3._itemData;
        }
        var area: tool.Area = new tool.Area(cast(var26.props.width, Float) * 24.0, null);
        area.setAbsolutePos(this.owner.get_headX(), this.owner.get_headY());
        var owner9: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner9._team == null) {
            e = null;
        } else {
            var var189: tool.Team = owner9._team;
            e = var189.opponentsIterator.reset(var189);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var owner6: Entity = this.owner;
            var item4: tool.InventItem = this.item;
            var var42: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var42 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam1713):
                            var31 = enumParam1713;
                        case Active(enumParam1714):
                            var31 = enumParam1714;
                        case Talisman(enumParam1715):
                            var31 = enumParam1715;
                        case BagItem(enumParam1716):
                            var31 = enumParam1716;
                        case __D_Passive:
                            var31 = null;
                        case Consumable(enumParam1717):
                            var31 = enumParam1717;
                        case PreciousLoot(enumParam1718):
                            var31 = enumParam1718;
                        case Meta(enumParam1719):
                            var31 = enumParam1719;
                        case Perk(enumParam1720):
                            var31 = enumParam1720;
                        case Skin(enumParam1721):
                            var31 = enumParam1721;
                        case Head(enumParam1722):
                            var31 = enumParam1722;
                        case Aspect(enumParam1723):
                            var31 = enumParam1723;
                        case BossRushStatueUnlock(enumParam1724):
                            var31 = enumParam1724;
                    }
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataItem2.byId;
                    item5._itemData = dataItem2.byId.get(var31);
                }
                var42 = item5._itemData;
            }
            var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var42.props;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner6, item4, var42.props.power);
            a.addTag(14);
            var var220: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (area.isCircle) {
                        var var223: Float;
                        if (area.relativeTo == null) {
                            var223 = area.x;
                        } else {
                            var areaRelativeTo2: Entity;
                            areaRelativeTo2 = area.relativeTo;
                            var cx2: Int;
                            cx2 = areaRelativeTo2.cx;
                            var cx3: Float;
                            cx3 = areaRelativeTo2.cx;
                            var xr2: Float;
                            xr2 = areaRelativeTo2.xr;
                            var var230: Float;
                            var230 = (cx3 + areaRelativeTo2.xr) * 24.0;
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            var223 = var230 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var240: Float;
                        var240 = (e1Cx2 + e1.xr) * 24.0;
                        var e1Radius: Float;
                        e1Radius = e1.radius;
                        var var242: Float;
                        var242 = var240 - e1.radius;
                        var areaWidPx: Float;
                        areaWidPx = area.widPx;
                        var var49: Bool;
                        if (var223 >= var242 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var253: Float;
                            if (area.relativeTo == null) {
                                var253 = area.x;
                            } else {
                                var areaRelativeTo3: Entity;
                                areaRelativeTo3 = area.relativeTo;
                                var cx4: Int;
                                cx4 = areaRelativeTo3.cx;
                                var cx5: Float;
                                cx5 = areaRelativeTo3.cx;
                                var xr3: Float;
                                xr3 = areaRelativeTo3.xr;
                                var var260: Float;
                                var260 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                var areaRelativeTo4: Entity;
                                areaRelativeTo4 = area.relativeTo;
                                var253 = var260 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx3: Int;
                            e1Cx3 = e1.cx;
                            var e1Cx4: Float;
                            e1Cx4 = e1.cx;
                            var e1Xr2: Float;
                            e1Xr2 = e1.xr;
                            var var271: Float;
                            var271 = (e1Cx4 + e1.xr) * 24.0;
                            var e1Radius2: Float;
                            e1Radius2 = e1.radius;
                            var var273: Float;
                            var273 = var271 + e1.radius;
                            var areaWidPx2: Float;
                            areaWidPx2 = area.widPx;
                            var49 = var253 < var273 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var49 = false;
                        }
                        var var53: Bool;
                        if (var49) {
                            var var284: Float;
                            if (area.relativeTo == null) {
                                var284 = area.y;
                            } else {
                                var areaRelativeTo5: Entity;
                                areaRelativeTo5 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    var cy2: Int;
                                    cy2 = areaRelativeTo6.cy;
                                    var cy3: Float;
                                    cy3 = areaRelativeTo6.cy;
                                    var yr2: Float;
                                    yr2 = areaRelativeTo6.yr;
                                    var var298: Float;
                                    var298 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                    var areaRelativeTo7: Entity;
                                    areaRelativeTo7 = area.relativeTo;
                                    var284 = var298 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo8: Entity;
                                    areaRelativeTo8 = area.relativeTo;
                                    var cy4: Int;
                                    cy4 = areaRelativeTo8.cy;
                                    var cy5: Float;
                                    cy5 = areaRelativeTo8.cy;
                                    var yr3: Float;
                                    yr3 = areaRelativeTo8.yr;
                                    var var311: Float;
                                    var311 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                    var hei2: Float;
                                    hei2 = areaRelativeTo8.hei;
                                    var284 = var311 - areaRelativeTo8.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy: Int;
                            e1Cy = e1.cy;
                            var e1Cy2: Float;
                            e1Cy2 = e1.cy;
                            var e1Yr: Float;
                            e1Yr = e1.yr;
                            var var322: Float;
                            var322 = (e1Cy2 + e1.yr) * 24.0;
                            var e1Hei: Float;
                            e1Hei = e1.hei;
                            var var326: Float;
                            var326 = var322 - e1.hei * 0.5;
                            var e1Hei2: Float;
                            e1Hei2 = e1.hei;
                            var var330: Float;
                            var330 = var326 - e1.hei * 0.5;
                            var areaWidPx3: Float;
                            areaWidPx3 = area.widPx;
                            var53 = var284 >= var330 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var53 = false;
                        }
                        if (var53) {
                            var var342: Float;
                            if (area.relativeTo == null) {
                                var342 = area.y;
                            } else {
                                var areaRelativeTo9: Entity;
                                areaRelativeTo9 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    var cy6: Int;
                                    cy6 = areaRelativeTo10.cy;
                                    var cy7: Float;
                                    cy7 = areaRelativeTo10.cy;
                                    var yr4: Float;
                                    yr4 = areaRelativeTo10.yr;
                                    var var358: Float;
                                    var358 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    var342 = var358 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    var cy8: Int;
                                    cy8 = areaRelativeTo12.cy;
                                    var cy9: Float;
                                    cy9 = areaRelativeTo12.cy;
                                    var yr5: Float;
                                    yr5 = areaRelativeTo12.yr;
                                    var var371: Float;
                                    var371 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                    var hei3: Float;
                                    hei3 = areaRelativeTo12.hei;
                                    var342 = var371 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy3: Int;
                            e1Cy3 = e1.cy;
                            var e1Cy4: Float;
                            e1Cy4 = e1.cy;
                            var e1Yr2: Float;
                            e1Yr2 = e1.yr;
                            var var382: Float;
                            var382 = (e1Cy4 + e1.yr) * 24.0;
                            var e1Hei3: Float;
                            e1Hei3 = e1.hei;
                            var var386: Float;
                            var386 = var382 - e1.hei * 0.5;
                            var e1Hei4: Float;
                            e1Hei4 = e1.hei;
                            var var390: Float;
                            var390 = var386 + e1.hei * 0.5;
                            var areaWidPx4: Float;
                            areaWidPx4 = area.widPx;
                            var220 = var342 < var390 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var220 = false;
                        }
                    } else {
                        var var404: Float;
                        if (area.relativeTo == null) {
                            var404 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            var cx6: Int;
                            cx6 = areaRelativeTo13.cx;
                            var cx7: Float;
                            cx7 = areaRelativeTo13.cx;
                            var xr4: Float;
                            xr4 = areaRelativeTo13.xr;
                            var var411: Float;
                            var411 = (cx7 + areaRelativeTo13.xr) * 24.0;
                            var areaRelativeTo14: Entity;
                            areaRelativeTo14 = area.relativeTo;
                            var404 = var411 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx5: Int;
                        e1Cx5 = e1.cx;
                        var e1Cx6: Float;
                        e1Cx6 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var var422: Float;
                        var422 = (e1Cx6 + e1.xr) * 24.0;
                        var e1Radius3: Float;
                        e1Radius3 = e1.radius;
                        var var424: Float;
                        var424 = var422 - e1.radius;
                        var areaWidPx5: Float;
                        areaWidPx5 = area.widPx;
                        var var455: Bool;
                        if (var404 >= var424 - area.widPx * 0.5) {
                            var var430: Float;
                            if (area.relativeTo == null) {
                                var430 = area.x;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                var cx8: Int;
                                cx8 = areaRelativeTo15.cx;
                                var cx9: Float;
                                cx9 = areaRelativeTo15.cx;
                                var xr5: Float;
                                xr5 = areaRelativeTo15.xr;
                                var var437: Float;
                                var437 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                var areaRelativeTo16: Entity;
                                areaRelativeTo16 = area.relativeTo;
                                var430 = var437 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx7: Int;
                            e1Cx7 = e1.cx;
                            var e1Cx8: Float;
                            e1Cx8 = e1.cx;
                            var e1Xr4: Float;
                            e1Xr4 = e1.xr;
                            var var448: Float;
                            var448 = (e1Cx8 + e1.xr) * 24.0;
                            var e1Radius4: Float;
                            e1Radius4 = e1.radius;
                            var var450: Float;
                            var450 = var448 + e1.radius;
                            var areaWidPx6: Float;
                            areaWidPx6 = area.widPx;
                            var455 = var430 < var450 + area.widPx * 0.5;
                        } else {
                            var455 = false;
                        }
                        var var510: Bool;
                        if (var455) {
                            var var457: Float;
                            if (area.relativeTo == null) {
                                var457 = area.y;
                            } else {
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    var cy10: Int;
                                    cy10 = areaRelativeTo18.cy;
                                    var cy11: Float;
                                    cy11 = areaRelativeTo18.cy;
                                    var yr6: Float;
                                    yr6 = areaRelativeTo18.yr;
                                    var var473: Float;
                                    var473 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    var457 = var473 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    var cy12: Int;
                                    cy12 = areaRelativeTo20.cy;
                                    var cy13: Float;
                                    cy13 = areaRelativeTo20.cy;
                                    var yr7: Float;
                                    yr7 = areaRelativeTo20.yr;
                                    var var486: Float;
                                    var486 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                    var hei4: Float;
                                    hei4 = areaRelativeTo20.hei;
                                    var457 = var486 - areaRelativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy5: Int;
                            e1Cy5 = e1.cy;
                            var e1Cy6: Float;
                            e1Cy6 = e1.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e1.yr;
                            var var497: Float;
                            var497 = (e1Cy6 + e1.yr) * 24.0;
                            var e1Hei5: Float;
                            e1Hei5 = e1.hei;
                            var var501: Float;
                            var501 = var497 - e1.hei * 0.5;
                            var e1Hei6: Float;
                            e1Hei6 = e1.hei;
                            var var505: Float;
                            var505 = var501 - e1.hei * 0.5;
                            var areaHeiPx: Float;
                            areaHeiPx = area.heiPx;
                            var510 = var457 >= var505 - area.heiPx * 0.5;
                        } else {
                            var510 = false;
                        }
                        if (var510) {
                            var var512: Float;
                            if (area.relativeTo == null) {
                                var512 = area.y;
                            } else {
                                var areaRelativeTo21: Entity;
                                areaRelativeTo21 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo22: Entity;
                                    areaRelativeTo22 = area.relativeTo;
                                    var cy14: Int;
                                    cy14 = areaRelativeTo22.cy;
                                    var cy15: Float;
                                    cy15 = areaRelativeTo22.cy;
                                    var yr8: Float;
                                    yr8 = areaRelativeTo22.yr;
                                    var var528: Float;
                                    var528 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                    var areaRelativeTo23: Entity;
                                    areaRelativeTo23 = area.relativeTo;
                                    var512 = var528 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo24: Entity;
                                    areaRelativeTo24 = area.relativeTo;
                                    var cy16: Int;
                                    cy16 = areaRelativeTo24.cy;
                                    var cy17: Float;
                                    cy17 = areaRelativeTo24.cy;
                                    var yr9: Float;
                                    yr9 = areaRelativeTo24.yr;
                                    var var541: Float;
                                    var541 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                    var hei5: Float;
                                    hei5 = areaRelativeTo24.hei;
                                    var512 = var541 - areaRelativeTo24.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy7: Int;
                            e1Cy7 = e1.cy;
                            var e1Cy8: Float;
                            e1Cy8 = e1.cy;
                            var e1Yr4: Float;
                            e1Yr4 = e1.yr;
                            var var552: Float;
                            var552 = (e1Cy8 + e1.yr) * 24.0;
                            var e1Hei7: Float;
                            e1Hei7 = e1.hei;
                            var var556: Float;
                            var556 = var552 - e1.hei * 0.5;
                            var e1Hei8: Float;
                            e1Hei8 = e1.hei;
                            var var560: Float;
                            var560 = var556 + e1.hei * 0.5;
                            var areaHeiPx2: Float;
                            areaHeiPx2 = area.heiPx;
                            var220 = var512 < var560 + area.heiPx * 0.5;
                        } else {
                            var220 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var var570: Float;
                        if (area.relativeTo == null) {
                            var570 = area.x;
                        } else {
                            var areaRelativeTo25: Entity;
                            areaRelativeTo25 = area.relativeTo;
                            var cx10: Int;
                            cx10 = areaRelativeTo25.cx;
                            var cx11: Float;
                            cx11 = areaRelativeTo25.cx;
                            var xr6: Float;
                            xr6 = areaRelativeTo25.xr;
                            var var575: Float;
                            var575 = cx11 + areaRelativeTo25.xr;
                            var areaRelativeTo26: Entity;
                            areaRelativeTo26 = area.relativeTo;
                            var570 = var575 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var586: Float;
                        if (area.relativeTo == null) {
                            var586 = area.y;
                        } else {
                            var areaRelativeTo27: Entity;
                            areaRelativeTo27 = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo28: Entity;
                                areaRelativeTo28 = area.relativeTo;
                                var cy18: Int;
                                cy18 = areaRelativeTo28.cy;
                                var cy19: Float;
                                cy19 = areaRelativeTo28.cy;
                                var yr10: Float;
                                yr10 = areaRelativeTo28.yr;
                                var var600: Float;
                                var600 = cy19 + areaRelativeTo28.yr;
                                var areaRelativeTo29: Entity;
                                areaRelativeTo29 = area.relativeTo;
                                var586 = var600 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo30: Entity;
                                areaRelativeTo30 = area.relativeTo;
                                var cy20: Int;
                                cy20 = areaRelativeTo30.cy;
                                var cy21: Float;
                                cy21 = areaRelativeTo30.cy;
                                var yr11: Float;
                                yr11 = areaRelativeTo30.yr;
                                var var614: Float;
                                var614 = cy21 + areaRelativeTo30.yr;
                                var hei6: Float;
                                hei6 = areaRelativeTo30.hei;
                                var586 = var614 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                            }
                        }
                        var e1Cx9: Int;
                        e1Cx9 = e1.cx;
                        var e1Cx10: Float;
                        e1Cx10 = e1.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e1.xr;
                        var var628: Float;
                        var628 = (e1Cx10 + e1.xr) * 24.0;
                        var e1Cy9: Int;
                        e1Cy9 = e1.cy;
                        var e1Cy10: Float;
                        e1Cy10 = e1.cy;
                        var e1Yr5: Float;
                        e1Yr5 = e1.yr;
                        var var634: Float;
                        var634 = (e1Cy10 + e1.yr) * 24.0;
                        var e1Hei9: Float;
                        e1Hei9 = e1.hei;
                        var var638: Float;
                        var638 = var634 - e1.hei * 0.5;
                        var var648: Float;
                        var648 = area.widPx / 24.0 * 24.0 * 0.5;
                        var var54: Float;
                        var54 = e1.radius;
                        var var649: Float;
                        var649 = var648 + var54;
                        var54 = area.widPx;
                        var54 = area.widPx / 24.0;
                        var54 *= 24.0;
                        var54 *= 0.5;
                        var e1Radius5: Float;
                        e1Radius5 = e1.radius;
                        var54 += e1.radius;
                        var220 = (var570 - var628) * (var570 - var628) + (var586 - var638) * (var586 - var638) <= var649 * var54;
                    } else {
                        var var657: Float;
                        if (area.relativeTo == null) {
                            var657 = area.x;
                        } else {
                            var areaRelativeTo31: Entity;
                            areaRelativeTo31 = area.relativeTo;
                            var cx12: Int;
                            cx12 = areaRelativeTo31.cx;
                            var cx13: Float;
                            cx13 = areaRelativeTo31.cx;
                            var xr7: Float;
                            xr7 = areaRelativeTo31.xr;
                            var var662: Float;
                            var662 = cx13 + areaRelativeTo31.xr;
                            var areaRelativeTo32: Entity;
                            areaRelativeTo32 = area.relativeTo;
                            var657 = var662 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx11: Int;
                        e1Cx11 = e1.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e1.cx;
                        var e1Xr6: Float;
                        e1Xr6 = e1.xr;
                        var var676: Float;
                        var676 = (e1Cx12 + e1.xr) * 24.0;
                        var areaWidPx7: Float;
                        areaWidPx7 = area.widPx;
                        var var680: Float;
                        var680 = var657 - area.widPx * 0.5;
                        var e1Radius6: Float;
                        e1Radius6 = e1.radius;
                        var var715: Bool;
                        if (var676 >= var680 - e1.radius * 0.75) {
                            var var687: Float;
                            if (area.relativeTo == null) {
                                var687 = area.x;
                            } else {
                                var areaRelativeTo33: Entity;
                                areaRelativeTo33 = area.relativeTo;
                                var cx14: Int;
                                cx14 = areaRelativeTo33.cx;
                                var cx15: Float;
                                cx15 = areaRelativeTo33.cx;
                                var xr8: Float;
                                xr8 = areaRelativeTo33.xr;
                                var var692: Float;
                                var692 = cx15 + areaRelativeTo33.xr;
                                var areaRelativeTo34: Entity;
                                areaRelativeTo34 = area.relativeTo;
                                var687 = var692 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx13: Int;
                            e1Cx13 = e1.cx;
                            var e1Cx14: Float;
                            e1Cx14 = e1.cx;
                            var e1Xr7: Float;
                            e1Xr7 = e1.xr;
                            var var704: Float;
                            var704 = e1Cx14 + e1.xr;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var var710: Float;
                            var710 = var687 + area.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e1.radius;
                            var715 = var704 * 24.0 < var710 + e1.radius * 0.75;
                        } else {
                            var715 = false;
                        }
                        var var773: Bool;
                        if (var715) {
                            var var718: Float;
                            if (area.relativeTo == null) {
                                var718 = area.y;
                            } else {
                                var areaRelativeTo35: Entity;
                                areaRelativeTo35 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo36: Entity;
                                    areaRelativeTo36 = area.relativeTo;
                                    var cy22: Int;
                                    cy22 = areaRelativeTo36.cy;
                                    var cy23: Float;
                                    cy23 = areaRelativeTo36.cy;
                                    var yr12: Float;
                                    yr12 = areaRelativeTo36.yr;
                                    var var732: Float;
                                    var732 = cy23 + areaRelativeTo36.yr;
                                    var areaRelativeTo37: Entity;
                                    areaRelativeTo37 = area.relativeTo;
                                    var718 = var732 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo38: Entity;
                                    areaRelativeTo38 = area.relativeTo;
                                    var cy24: Int;
                                    cy24 = areaRelativeTo38.cy;
                                    var cy25: Float;
                                    cy25 = areaRelativeTo38.cy;
                                    var yr13: Float;
                                    yr13 = areaRelativeTo38.yr;
                                    var var746: Float;
                                    var746 = cy25 + areaRelativeTo38.yr;
                                    var hei7: Float;
                                    hei7 = areaRelativeTo38.hei;
                                    var718 = var746 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy11: Int;
                            e1Cy11 = e1.cy;
                            var e1Cy12: Float;
                            e1Cy12 = e1.cy;
                            var e1Yr6: Float;
                            e1Yr6 = e1.yr;
                            var var760: Float;
                            var760 = (e1Cy12 + e1.yr) * 24.0;
                            var e1Hei10: Float;
                            e1Hei10 = e1.hei;
                            var var764: Float;
                            var764 = var760 - e1.hei * 0.5;
                            var areaHeiPx3: Float;
                            areaHeiPx3 = area.heiPx;
                            var var768: Float;
                            var768 = var718 - area.heiPx * 0.5;
                            var e1Radius8: Float;
                            e1Radius8 = e1.radius;
                            var773 = var764 >= var768 - e1.radius * 0.75;
                        } else {
                            var773 = false;
                        }
                        if (var773) {
                            var var776: Float;
                            if (area.relativeTo == null) {
                                var776 = area.y;
                            } else {
                                var areaRelativeTo39: Entity;
                                areaRelativeTo39 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo40: Entity;
                                    areaRelativeTo40 = area.relativeTo;
                                    var cy26: Int;
                                    cy26 = areaRelativeTo40.cy;
                                    var cy27: Float;
                                    cy27 = areaRelativeTo40.cy;
                                    var yr14: Float;
                                    yr14 = areaRelativeTo40.yr;
                                    var var790: Float;
                                    var790 = cy27 + areaRelativeTo40.yr;
                                    var areaRelativeTo41: Entity;
                                    areaRelativeTo41 = area.relativeTo;
                                    var776 = var790 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo42: Entity;
                                    areaRelativeTo42 = area.relativeTo;
                                    var cy28: Int;
                                    cy28 = areaRelativeTo42.cy;
                                    var cy29: Float;
                                    cy29 = areaRelativeTo42.cy;
                                    var yr15: Float;
                                    yr15 = areaRelativeTo42.yr;
                                    var var804: Float;
                                    var804 = cy29 + areaRelativeTo42.yr;
                                    var hei8: Float;
                                    hei8 = areaRelativeTo42.hei;
                                    var776 = var804 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy13: Int;
                            e1Cy13 = e1.cy;
                            var e1Cy14: Float;
                            e1Cy14 = e1.cy;
                            var e1Yr7: Float;
                            e1Yr7 = e1.yr;
                            var var818: Float;
                            var818 = (e1Cy14 + e1.yr) * 24.0;
                            var e1Hei11: Float;
                            e1Hei11 = e1.hei;
                            var var822: Float;
                            var822 = var818 - e1.hei * 0.5;
                            var areaHeiPx4: Float;
                            areaHeiPx4 = area.heiPx;
                            var var826: Float;
                            var826 = var776 + area.heiPx * 0.5;
                            var e1Radius9: Float;
                            e1Radius9 = e1.radius;
                            var220 = var822 < var826 + e1.radius * 0.75;
                        } else {
                            var220 = false;
                        }
                    }
                }
            } else {
                var220 = false;
            }
            var var840: Bool;
            if (var220 && e1.life > 0 && !e1.destroyed) {
                var owner10: Entity = this.owner;
                var840 = owner10.life > 0 && !owner10.destroyed;
            } else {
                var840 = false;
            }
            var var893: Bool;
            if (var840 && e1.canBeHit()) {
                var owner11: Entity = this.owner;
                var map2: LevelMap = this.owner._level.map;
                var e1Cx15: Int = e1.cx;
                var e1Cy15: Int = e1.cy;
                var var857: Bool;
                if (e1Cx15 >= 0 && e1Cx15 < map2.wid && e1Cy15 >= 0 && e1Cy15 < map2.hei) {
                    var wid2: Int;
                    wid2 = map2.wid;
                    var857 = map2.collisions[e1Cx15 + e1Cy15 * map2.wid] & 1 != 0;
                } else {
                    var857 = true;
                }
                if (!var857) {
                    var owner12: Entity;
                    owner12 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var var66: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var66 = false;
                    } else {
                        var var59: LevelMap;
                        if (owner12._level == null) {
                            var59 = null;
                        } else {
                            var59 = owner12._level.map;
                        }
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        if (e1Cx16 >= 0 && e1Cx16 < var59.wid && e1Cy16 >= 0 && e1Cy16 < var59.hei) {
                            var wid3: Int;
                            wid3 = var59.wid;
                            var66 = var59.collisions[e1Cx16 + e1Cy16 * var59.wid] & 1 != 0;
                        } else {
                            var66 = true;
                        }
                    }
                    if (var66) {
                        var e1Cx17: Int;
                        e1Cx17 = e1.cx;
                        var var883: Int;
                        var883 = e1.cx - 1;
                        var e1Cy17: Int;
                        e1Cy17 = e1.cy;
                        var893 = owner12.sightCheckCase(var883, e1.cy, false, null) || owner12.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        var cx16: Int;
                        cx16 = owner12.cx;
                        var cx17: Float;
                        cx17 = owner12.cx;
                        var xr9: Float;
                        xr9 = owner12.xr;
                        var var902: Int;
                        var902 = Std.int((cx17 + owner12.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner12.cy;
                        var cy31: Float;
                        cy31 = owner12.cy;
                        var yr16: Float;
                        yr16 = owner12.yr;
                        var var908: Float;
                        var908 = (cy31 + owner12.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner12.hei;
                        var var915: Int;
                        var915 = Std.int((var908 - owner12.hei * 0.5) / 24.0);
                        var e1Cx18: Int;
                        e1Cx18 = e1.cx;
                        var e1Cx19: Float;
                        e1Cx19 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var var924: Int;
                        var924 = Std.int((e1Cx19 + e1.xr) * 24.0 / 24.0);
                        var e1Cy18: Int;
                        e1Cy18 = e1.cy;
                        var e1Cy19: Float;
                        e1Cy19 = e1.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e1.yr;
                        var var930: Float;
                        var930 = (e1Cy19 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var var937: Int;
                        var937 = Std.int((var930 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var938: Int;
                            var938 = var902;
                            var var73: Int;
                            var73 = var915;
                            var var74: Int;
                            var74 = var924;
                            var var75: Int;
                            var75 = var937;
                            var var940: LevelMap;
                            if (owner12._level == null) {
                                var940 = null;
                            } else {
                                var940 = owner12._level.map;
                            }
                            var var68: LevelMap;
                            var var978: Array<Int>;
                            var var979: Int;
                            var var981: Int;
                            var var983: Int;
                            var var81: Bool;
                            if (var902 >= 0 && var902 < var940.wid && var915 >= 0 && var915 < var940.hei) {
                                var var959: Bool;
                                if (var902 >= 0 && var902 < var940.wid && var915 >= 0 && var915 < var940.hei) {
                                    var wid4: Int;
                                    wid4 = var940.wid;
                                    var959 = var940.collisions[var902 + var915 * var940.wid] & 1 != 0;
                                } else {
                                    var959 = true;
                                }
                                if (var959) {
                                    var wid6: Int;
                                    wid6 = var940.wid;
                                    if (var940.collisions[var902 + var915 * var940.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner12._level == null) {
                                                var68 = null;
                                            } else {
                                                var68 = owner12._level.map;
                                            }
                                            if (var902 >= 0 && var902 < var68.wid && var915 >= 0 && var915 < var68.hei) {
                                                var978 = var68.collisions;
                                                var979 = var68.wid;
                                                var981 = var902 + var915 * var979;
                                                var983 = var978[var981];
                                                if (var983 & 8 != 0) {
                                                    if (var902 < 0 || var902 >= var68.wid || var915 + 1 < 0 || var915 + 1 >= var68.hei || var68.collisions[var902 + (var915 + 1) * var68.wid] & 1 != 0) {
                                                        var81 = var902 >= 0 && var902 < var68.wid && var915 - 1 >= 0 && var915 - 1 < var68.hei && var68.collisions[var902 + (var915 - 1) * var68.wid] & 512 != 0;
                                                    } else {
                                                        var81 = true;
                                                    }
                                                } else {
                                                    var81 = false;
                                                }
                                            } else {
                                                var81 = false;
                                            }
                                        } else {
                                            var81 = false;
                                        }
                                    } else {
                                        var81 = true;
                                    }
                                } else {
                                    var81 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner12._level == null) {
                                        var68 = null;
                                    } else {
                                        var68 = owner12._level.map;
                                    }
                                    if (var902 >= 0 && var902 < var68.wid && var915 >= 0 && var915 < var68.hei) {
                                        var978 = var68.collisions;
                                        var979 = var68.wid;
                                        var981 = var902 + var915 * var979;
                                        var983 = var978[var981];
                                        if (var983 & 8 != 0) {
                                            if (var902 < 0 || var902 >= var68.wid || var915 + 1 < 0 || var915 + 1 >= var68.hei || var68.collisions[var902 + (var915 + 1) * var68.wid] & 1 != 0) {
                                                var81 = var902 >= 0 && var902 < var68.wid && var915 - 1 >= 0 && var915 - 1 < var68.hei && var68.collisions[var902 + (var915 - 1) * var68.wid] & 512 != 0;
                                            } else {
                                                var81 = true;
                                            }
                                        } else {
                                            var81 = false;
                                        }
                                    } else {
                                        var81 = false;
                                    }
                                } else {
                                    var81 = false;
                                }
                            }
                            var var83: Bool;
                            if (!var81) {
                                var var1026: LevelMap;
                                if (owner12._level == null) {
                                    var1026 = null;
                                } else {
                                    var1026 = owner12._level.map;
                                }
                                var var1028: Int;
                                var1028 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var1026.wid;
                                var var1031: Int;
                                var1031 = var902 + var915 * var1026.wid;
                                if (var1031 >= var1026.fastSpots.length) {
                                    var83 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var1026.fastSpots;
                                    var var84: SpotFlags;
                                    var84 = var1026.fastSpots[var1031];
                                    if (var84 != null) {
                                        var var1039: Int;
                                        if (var1028 > 31) {
                                            var1039 = var84.high;
                                        } else {
                                            var1039 = var84.low;
                                        }
                                        var83 = var1039 & 1 << var1028 != 0;
                                    } else {
                                        var83 = false;
                                    }
                                }
                            } else {
                                var83 = true;
                            }
                            var var1155: Bool;
                            if (var83) {
                                var var1045: LevelMap;
                                if (owner12._level == null) {
                                    var1045 = null;
                                } else {
                                    var1045 = owner12._level.map;
                                }
                                var var79: LevelMap;
                                var var1086: Array<Int>;
                                var var1087: Int;
                                var var1089: Int;
                                var var1091: Int;
                                var var85: Bool;
                                if (var924 >= 0 && var924 < var1045.wid && var937 >= 0 && var937 < var1045.hei) {
                                    var var1067: Bool;
                                    if (var924 >= 0 && var924 < var1045.wid && var937 >= 0 && var937 < var1045.hei) {
                                        var wid8: Int;
                                        wid8 = var1045.wid;
                                        var1067 = var1045.collisions[var924 + var937 * var1045.wid] & 1 != 0;
                                    } else {
                                        var1067 = true;
                                    }
                                    if (var1067) {
                                        var wid9: Int;
                                        wid9 = var1045.wid;
                                        if (var1045.collisions[var924 + var937 * var1045.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner12._level == null) {
                                                    var79 = null;
                                                } else {
                                                    var79 = owner12._level.map;
                                                }
                                                if (var924 >= 0 && var924 < var79.wid && var937 >= 0 && var937 < var79.hei) {
                                                    var1086 = var79.collisions;
                                                    var1087 = var79.wid;
                                                    var1089 = var924 + var937 * var1087;
                                                    var1091 = var1086[var1089];
                                                    if (var1091 & 8 != 0) {
                                                        if (var924 < 0 || var924 >= var79.wid || var937 + 1 < 0 || var937 + 1 >= var79.hei || var79.collisions[var924 + (var937 + 1) * var79.wid] & 1 != 0) {
                                                            var85 = var924 >= 0 && var924 < var79.wid && var937 - 1 >= 0 && var937 - 1 < var79.hei && var79.collisions[var924 + (var937 - 1) * var79.wid] & 512 != 0;
                                                        } else {
                                                            var85 = true;
                                                        }
                                                    } else {
                                                        var85 = false;
                                                    }
                                                } else {
                                                    var85 = false;
                                                }
                                            } else {
                                                var85 = false;
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                    } else {
                                        var85 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner12._level == null) {
                                            var79 = null;
                                        } else {
                                            var79 = owner12._level.map;
                                        }
                                        if (var924 >= 0 && var924 < var79.wid && var937 >= 0 && var937 < var79.hei) {
                                            var1086 = var79.collisions;
                                            var1087 = var79.wid;
                                            var1089 = var924 + var937 * var1087;
                                            var1091 = var1086[var1089];
                                            if (var1091 & 8 != 0) {
                                                if (var924 < 0 || var924 >= var79.wid || var937 + 1 < 0 || var937 + 1 >= var79.hei || var79.collisions[var924 + (var937 + 1) * var79.wid] & 1 != 0) {
                                                    var85 = var924 >= 0 && var924 < var79.wid && var937 - 1 >= 0 && var937 - 1 < var79.hei && var79.collisions[var924 + (var937 - 1) * var79.wid] & 512 != 0;
                                                } else {
                                                    var85 = true;
                                                }
                                            } else {
                                                var85 = false;
                                            }
                                        } else {
                                            var85 = false;
                                        }
                                    } else {
                                        var85 = false;
                                    }
                                }
                                var var86: Bool;
                                if (!var85) {
                                    var var1136: LevelMap;
                                    if (owner12._level == null) {
                                        var1136 = null;
                                    } else {
                                        var1136 = owner12._level.map;
                                    }
                                    var var1138: Int;
                                    var1138 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var1136.wid;
                                    var var1141: Int;
                                    var1141 = var924 + var937 * var1136.wid;
                                    if (var1141 >= var1136.fastSpots.length) {
                                        var86 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1136.fastSpots;
                                        var var1146: SpotFlags;
                                        var1146 = var1136.fastSpots[var1141];
                                        if (var1146 != null) {
                                            var var1150: Int;
                                            if (var1138 > 31) {
                                                var1150 = var1146.high;
                                            } else {
                                                var1150 = var1146.low;
                                            }
                                            var86 = var1150 & 1 << var1138 != 0;
                                        } else {
                                            var86 = false;
                                        }
                                    }
                                } else {
                                    var86 = true;
                                }
                                var1155 = !var86;
                            } else {
                                var1155 = true;
                            }
                            if (var1155) {
                                var893 = false;
                            } else {
                                var var1158: Int;
                                var1158 = var937 - var915;
                                var var1159: Int;
                                var1159 = var924 - var902;
                                var var1161: Int;
                                var1161 = (var1158 < 0 ? -var1158 : var1158);
                                var var1163: Int;
                                var1163 = (var1159 < 0 ? -var1159 : var1159);
                                var var1164: Bool;
                                var1164 = var1161 > var1163;
                                if (var1161 > var1163) {
                                    var938 = var915;
                                    var73 = var902;
                                    var74 = var937;
                                    var75 = var924;
                                }
                                if (var74 < var938) {
                                    var var1165: Int;
                                    var1165 = var938;
                                    var938 = var74;
                                    var74 = var1165;
                                    var var1166: Int;
                                    var1166 = var73;
                                    var73 = var75;
                                    var75 = var1166;
                                }
                                var var1167: Int;
                                var1167 = var74 - var938;
                                var var1168: Int;
                                var1168 = var75 - var73;
                                var var1170: Int;
                                var1170 = Math.floor((var75 - var73 < 0 ? -var1168 : var1168));
                                var var1174: Int;
                                var1174 = Math.floor(var1167 / 2.0);
                                var var90: Int;
                                var90 = var73;
                                var var91: Int;
                                var91 = (var73 < var75 ? 1 : -1);
                                var var1175: Bool;
                                var1175 = true;
                                if (var1164) {
                                    var var93: Int;
                                    var93 = var74 + 1;
                                    for (var1176 in var938...var93) {
                                        var var1178: LevelMap;
                                        if (owner12._level == null) {
                                            var1178 = null;
                                        } else {
                                            var1178 = owner12._level.map;
                                        }
                                        var var1211: LevelMap;
                                        var var1217: Array<Int>;
                                        var var1218: Int;
                                        var var1220: Int;
                                        var var1222: Int;
                                        var var99: Bool;
                                        if (var90 >= 0 && var90 < var1178.wid && var1176 >= 0 && var1176 < var1178.hei) {
                                            var var1197: Bool;
                                            if (var90 >= 0 && var90 < var1178.wid && var1176 >= 0 && var1176 < var1178.hei) {
                                                var wid5: Int;
                                                wid5 = var1178.wid;
                                                var1197 = var1178.collisions[var90 + var1176 * var1178.wid] & 1 != 0;
                                            } else {
                                                var1197 = true;
                                            }
                                            if (var1197) {
                                                var wid11: Int;
                                                wid11 = var1178.wid;
                                                if (var1178.collisions[var90 + var1176 * var1178.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner12._level == null) {
                                                            var1211 = null;
                                                        } else {
                                                            var1211 = owner12._level.map;
                                                        }
                                                        if (var90 >= 0 && var90 < var1211.wid && var1176 >= 0 && var1176 < var1211.hei) {
                                                            var1217 = var1211.collisions;
                                                            var1218 = var1211.wid;
                                                            var1220 = var90 + var1176 * var1218;
                                                            var1222 = var1217[var1220];
                                                            if (var1222 & 8 != 0) {
                                                                if (var90 < 0 || var90 >= var1211.wid || var1176 + 1 < 0 || var1176 + 1 >= var1211.hei || var1211.collisions[var90 + (var1176 + 1) * var1211.wid] & 1 != 0) {
                                                                    var99 = var90 >= 0 && var90 < var1211.wid && var1176 - 1 >= 0 && var1176 - 1 < var1211.hei && var1211.collisions[var90 + (var1176 - 1) * var1211.wid] & 512 != 0;
                                                                } else {
                                                                    var99 = true;
                                                                }
                                                            } else {
                                                                var99 = false;
                                                            }
                                                        } else {
                                                            var99 = false;
                                                        }
                                                    } else {
                                                        var99 = false;
                                                    }
                                                } else {
                                                    var99 = true;
                                                }
                                            } else {
                                                var99 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner12._level == null) {
                                                    var1211 = null;
                                                } else {
                                                    var1211 = owner12._level.map;
                                                }
                                                if (var90 >= 0 && var90 < var1211.wid && var1176 >= 0 && var1176 < var1211.hei) {
                                                    var1217 = var1211.collisions;
                                                    var1218 = var1211.wid;
                                                    var1220 = var90 + var1176 * var1218;
                                                    var1222 = var1217[var1220];
                                                    if (var1222 & 8 != 0) {
                                                        if (var90 < 0 || var90 >= var1211.wid || var1176 + 1 < 0 || var1176 + 1 >= var1211.hei || var1211.collisions[var90 + (var1176 + 1) * var1211.wid] & 1 != 0) {
                                                            var99 = var90 >= 0 && var90 < var1211.wid && var1176 - 1 >= 0 && var1176 - 1 < var1211.hei && var1211.collisions[var90 + (var1176 - 1) * var1211.wid] & 512 != 0;
                                                        } else {
                                                            var99 = true;
                                                        }
                                                    } else {
                                                        var99 = false;
                                                    }
                                                } else {
                                                    var99 = false;
                                                }
                                            } else {
                                                var99 = false;
                                            }
                                        }
                                        var var101: Bool;
                                        if (!var99) {
                                            var var1265: LevelMap;
                                            if (owner12._level == null) {
                                                var1265 = null;
                                            } else {
                                                var1265 = owner12._level.map;
                                            }
                                            var var1267: Int;
                                            var1267 = cast(null, Int);
                                            var wid12: Int;
                                            wid12 = var1265.wid;
                                            var var1270: Int;
                                            var1270 = var90 + var1176 * var1265.wid;
                                            if (var1270 >= var1265.fastSpots.length) {
                                                var101 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1265.fastSpots;
                                                var var1275: SpotFlags;
                                                var1275 = var1265.fastSpots[var1270];
                                                if (var1275 != null) {
                                                    var var1279: Int;
                                                    if (var1267 > 31) {
                                                        var1279 = var1275.high;
                                                    } else {
                                                        var1279 = var1275.low;
                                                    }
                                                    var101 = var1279 & 1 << var1267 != 0;
                                                } else {
                                                    var101 = false;
                                                }
                                            }
                                        } else {
                                            var101 = true;
                                        }
                                        if (!var101) {
                                            var1175 = false;
                                            break;
                                        }
                                        var var1285: Int;
                                        var1285 = var1174 - var1170;
                                        var1174 = var1285;
                                        if (var1285 < 0) {
                                            var90 += var91;
                                            var1174 += var1167;
                                        }
                                    }
                                } else {
                                    var var1291: Int;
                                    var1291 = var74 + 1;
                                    for (var1292 in var938...var1291) {
                                        var var1294: LevelMap;
                                        if (owner12._level == null) {
                                            var1294 = null;
                                        } else {
                                            var1294 = owner12._level.map;
                                        }
                                        var var1330: LevelMap;
                                        var var1336: Array<Int>;
                                        var var1337: Int;
                                        var var1339: Int;
                                        var var1341: Int;
                                        var var1385: Bool;
                                        if (var1292 >= 0 && var1292 < var1294.wid && var90 >= 0 && var90 < var1294.hei) {
                                            var var1316: Bool;
                                            if (var1292 >= 0 && var1292 < var1294.wid && var90 >= 0 && var90 < var1294.hei) {
                                                var wid13: Int;
                                                wid13 = var1294.wid;
                                                var1316 = var1294.collisions[var1292 + var90 * var1294.wid] & 1 != 0;
                                            } else {
                                                var1316 = true;
                                            }
                                            if (var1316) {
                                                var wid14: Int;
                                                wid14 = var1294.wid;
                                                if (var1294.collisions[var1292 + var90 * var1294.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner12._level == null) {
                                                            var1330 = null;
                                                        } else {
                                                            var1330 = owner12._level.map;
                                                        }
                                                        if (var1292 >= 0 && var1292 < var1330.wid && var90 >= 0 && var90 < var1330.hei) {
                                                            var1336 = var1330.collisions;
                                                            var1337 = var1330.wid;
                                                            var1339 = var1292 + var90 * var1337;
                                                            var1341 = var1336[var1339];
                                                            if (var1341 & 8 != 0) {
                                                                if (var1292 < 0 || var1292 >= var1330.wid || var90 + 1 < 0 || var90 + 1 >= var1330.hei || var1330.collisions[var1292 + (var90 + 1) * var1330.wid] & 1 != 0) {
                                                                    var1385 = var1292 >= 0 && var1292 < var1330.wid && var90 - 1 >= 0 && var90 - 1 < var1330.hei && var1330.collisions[var1292 + (var90 - 1) * var1330.wid] & 512 != 0;
                                                                } else {
                                                                    var1385 = true;
                                                                }
                                                            } else {
                                                                var1385 = false;
                                                            }
                                                        } else {
                                                            var1385 = false;
                                                        }
                                                    } else {
                                                        var1385 = false;
                                                    }
                                                } else {
                                                    var1385 = true;
                                                }
                                            } else {
                                                var1385 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner12._level == null) {
                                                    var1330 = null;
                                                } else {
                                                    var1330 = owner12._level.map;
                                                }
                                                if (var1292 >= 0 && var1292 < var1330.wid && var90 >= 0 && var90 < var1330.hei) {
                                                    var1336 = var1330.collisions;
                                                    var1337 = var1330.wid;
                                                    var1339 = var1292 + var90 * var1337;
                                                    var1341 = var1336[var1339];
                                                    if (var1341 & 8 != 0) {
                                                        if (var1292 < 0 || var1292 >= var1330.wid || var90 + 1 < 0 || var90 + 1 >= var1330.hei || var1330.collisions[var1292 + (var90 + 1) * var1330.wid] & 1 != 0) {
                                                            var1385 = var1292 >= 0 && var1292 < var1330.wid && var90 - 1 >= 0 && var90 - 1 < var1330.hei && var1330.collisions[var1292 + (var90 - 1) * var1330.wid] & 512 != 0;
                                                        } else {
                                                            var1385 = true;
                                                        }
                                                    } else {
                                                        var1385 = false;
                                                    }
                                                } else {
                                                    var1385 = false;
                                                }
                                            } else {
                                                var1385 = false;
                                            }
                                        }
                                        var var1395: Bool;
                                        if (!var1385) {
                                            var var1387: LevelMap;
                                            if (owner12._level == null) {
                                                var1387 = null;
                                            } else {
                                                var1387 = owner12._level.map;
                                            }
                                            var var1389: Int;
                                            var1389 = cast(null, Int);
                                            var wid15: Int;
                                            wid15 = var1387.wid;
                                            var var1392: Int;
                                            var1392 = var1292 + var90 * var1387.wid;
                                            if (var1392 >= var1387.fastSpots.length) {
                                                var1395 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1387.fastSpots;
                                                var var1398: SpotFlags;
                                                var1398 = var1387.fastSpots[var1392];
                                                if (var1398 != null) {
                                                    var var1402: Int;
                                                    if (var1389 > 31) {
                                                        var1402 = var1398.high;
                                                    } else {
                                                        var1402 = var1398.low;
                                                    }
                                                    var1395 = var1402 & 1 << var1389 != 0;
                                                } else {
                                                    var1395 = false;
                                                }
                                            }
                                        } else {
                                            var1395 = true;
                                        }
                                        if (!var1395) {
                                            var1175 = false;
                                            break;
                                        }
                                        var var1408: Int;
                                        var1408 = var1174 - var1170;
                                        var1174 = var1408;
                                        if (var1408 < 0) {
                                            var90 += var91;
                                            var1174 += var1167;
                                        }
                                    }
                                }
                                var893 = var1175;
                            }
                        } else {
                            var var1412: Int;
                            var1412 = var902;
                            var var1413: Int;
                            var1413 = var915;
                            var var1414: Int;
                            var1414 = var924;
                            var var1415: Int;
                            var1415 = var937;
                            var var102: ((Int, Int) -> Bool);
                            if (false) {
                                var102 = owner12.isPositionEmptyWithoutOneWay;
                            } else {
                                var102 = owner12.isPositionEmpty;
                            }
                            if (var102(var902, var915) && var102(var924, var937)) {
                                var var1419: Int;
                                var1419 = var937 - var915;
                                var var1420: Int;
                                var1420 = var924 - var902;
                                var var1422: Int;
                                var1422 = (var1419 < 0 ? -var1419 : var1419);
                                var var1424: Int;
                                var1424 = (var1420 < 0 ? -var1420 : var1420);
                                var var1425: Bool;
                                var1425 = var1422 > var1424;
                                if (var1422 > var1424) {
                                    var1412 = var915;
                                    var1413 = var902;
                                    var1414 = var937;
                                    var1415 = var924;
                                }
                                if (var1414 < var1412) {
                                    var var1426: Int;
                                    var1426 = var1412;
                                    var1412 = var1414;
                                    var1414 = var1426;
                                    var var1427: Int;
                                    var1427 = var1413;
                                    var1413 = var1415;
                                    var1415 = var1427;
                                }
                                var var1428: Int;
                                var1428 = var1414 - var1412;
                                var var1429: Int;
                                var1429 = var1415 - var1413;
                                var var1433: Int;
                                var1433 = Math.floor((var1415 - var1413 < 0 ? -var1429 : var1429));
                                var var1437: Int;
                                var1437 = Math.floor(var1428 / 2.0);
                                var var1438: Int;
                                var1438 = var1413;
                                var var1439: Int;
                                var1439 = (var1413 < var1415 ? 1 : -1);
                                var var1440: Bool;
                                var1440 = true;
                                if (var1425) {
                                    var var1443: Int;
                                    var1443 = var1414 + 1;
                                    for (var1444 in var1412...var1443) {
                                        var var1445: Bool;
                                        var1445 = var102(var1438, var1444);
                                        if (!var1445) {
                                            var1440 = false;
                                            break;
                                        }
                                        var var1447: Int;
                                        var1447 = var1437 - var1433;
                                        var1437 = var1447;
                                        if (var1447 < 0) {
                                            var1438 += var1439;
                                            var1437 += var1428;
                                        }
                                    }
                                } else {
                                    var var1453: Int;
                                    var1453 = var1414 + 1;
                                    for (var1454 in var1412...var1453) {
                                        var var1455: Bool;
                                        var1455 = var102(var1454, var1438);
                                        if (!var1455) {
                                            var1440 = false;
                                            break;
                                        }
                                        var var1457: Int;
                                        var1457 = var1437 - var1433;
                                        var1437 = var1457;
                                        if (var1457 < 0) {
                                            var1438 += var1439;
                                            var1437 += var1428;
                                        }
                                    }
                                }
                                var893 = var1440;
                            } else {
                                var893 = false;
                            }
                        }
                    }
                } else {
                    var893 = true;
                }
            } else {
                var893 = false;
            }
            if (var893) {
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var var103: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var103 = null;
                    } else {
                        var item6: tool.InventItem;
                        item6 = this.item;
                        if (item6._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam1725):
                                    var31 = enumParam1725;
                                case Active(enumParam1726):
                                    var31 = enumParam1726;
                                case Talisman(enumParam1727):
                                    var31 = enumParam1727;
                                case BagItem(enumParam1728):
                                    var31 = enumParam1728;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam1729):
                                    var31 = enumParam1729;
                                case PreciousLoot(enumParam1730):
                                    var31 = enumParam1730;
                                case Meta(enumParam1731):
                                    var31 = enumParam1731;
                                case Perk(enumParam1732):
                                    var31 = enumParam1732;
                                case Skin(enumParam1733):
                                    var31 = enumParam1733;
                                case Head(enumParam1734):
                                    var31 = enumParam1734;
                                case Aspect(enumParam1735):
                                    var31 = enumParam1735;
                                case BossRushStatueUnlock(enumParam1736):
                                    var31 = enumParam1736;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem3.byId;
                            item6._itemData = dataItem3.byId.get(var31);
                        }
                        var103 = item6._itemData;
                    }
                    var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props3 = var103.props;
                    e1.setAffectS(8, cast(var103.props.duration2, Float));
                    var owner13: Entity;
                    owner13 = this.owner;
                    var var1492: Int;
                    if (e1 == null) {
                        var1492 = owner13.dir;
                    } else {
                        var cx18: Int;
                        cx18 = owner13.cx;
                        var cx19: Float;
                        cx19 = owner13.cx;
                        var xr10: Float;
                        xr10 = owner13.xr;
                        var var1496: Float;
                        var1496 = cx19 + owner13.xr;
                        var e1Cx20: Int;
                        e1Cx20 = e1.cx;
                        var e1Cx21: Float;
                        e1Cx21 = e1.cx;
                        var e1Xr9: Float;
                        e1Xr9 = e1.xr;
                        var1492 = ((e1Cx21 + e1.xr) * 24.0 < var1496 * 24.0 ? -1 : 1);
                    }
                    var var106: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var106 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam1737):
                                    var31 = enumParam1737;
                                case Active(enumParam1738):
                                    var31 = enumParam1738;
                                case Talisman(enumParam1739):
                                    var31 = enumParam1739;
                                case BagItem(enumParam1740):
                                    var31 = enumParam1740;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam1741):
                                    var31 = enumParam1741;
                                case PreciousLoot(enumParam1742):
                                    var31 = enumParam1742;
                                case Meta(enumParam1743):
                                    var31 = enumParam1743;
                                case Perk(enumParam1744):
                                    var31 = enumParam1744;
                                case Skin(enumParam1745):
                                    var31 = enumParam1745;
                                case Head(enumParam1746):
                                    var31 = enumParam1746;
                                case Aspect(enumParam1747):
                                    var31 = enumParam1747;
                                case BossRushStatueUnlock(enumParam1748):
                                    var31 = enumParam1748;
                            }
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(var31);
                        }
                        var106 = item7._itemData;
                    }
                    var var1528: Float;
                    var1528 = var1492;
                    var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props4 = var106.props;
                    e1.bump(var1528 * cast(var106.props.bump, Float), 0.0, null);
                }
            }
            if (Std.is(e1, en.Mob)) {
                (cast e1 : en.Mob).removeAllThreatFor(this.owner);
            }
        }
        this.owner._level.viewport.bumpAng(Math.PI / 2.0, null);
        var var1544: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1544 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item8.kind;
                switch (kind6) {
                    case Weapon(enumParam1749):
                        var31 = enumParam1749;
                    case Active(enumParam1750):
                        var31 = enumParam1750;
                    case Talisman(enumParam1751):
                        var31 = enumParam1751;
                    case BagItem(enumParam1752):
                        var31 = enumParam1752;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam1753):
                        var31 = enumParam1753;
                    case PreciousLoot(enumParam1754):
                        var31 = enumParam1754;
                    case Meta(enumParam1755):
                        var31 = enumParam1755;
                    case Perk(enumParam1756):
                        var31 = enumParam1756;
                    case Skin(enumParam1757):
                        var31 = enumParam1757;
                    case Head(enumParam1758):
                        var31 = enumParam1758;
                    case Aspect(enumParam1759):
                        var31 = enumParam1759;
                    case BossRushStatueUnlock(enumParam1760):
                        var31 = enumParam1760;
                }
                item8._itemData = dataItem5.byId.get(var31);
            }
            var1544 = item8._itemData;
        }
        var duration: Float = super.getModifiedDuration(cast(var1544.props.duration, Float));
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        var var1573: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1573 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item9.kind;
                switch (kind7) {
                    case Weapon(enumParam1761):
                        var31 = enumParam1761;
                    case Active(enumParam1762):
                        var31 = enumParam1762;
                    case Talisman(enumParam1763):
                        var31 = enumParam1763;
                    case BagItem(enumParam1764):
                        var31 = enumParam1764;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam1765):
                        var31 = enumParam1765;
                    case PreciousLoot(enumParam1766):
                        var31 = enumParam1766;
                    case Meta(enumParam1767):
                        var31 = enumParam1767;
                    case Perk(enumParam1768):
                        var31 = enumParam1768;
                    case Skin(enumParam1769):
                        var31 = enumParam1769;
                    case Head(enumParam1770):
                        var31 = enumParam1770;
                    case Aspect(enumParam1771):
                        var31 = enumParam1771;
                    case BossRushStatueUnlock(enumParam1772):
                        var31 = enumParam1772;
                }
                item9._itemData = dataItem6.byId.get(var31);
            }
            var1573 = item9._itemData;
        }
        var propsPrct: Null<Float> = var1573.props.prct;
        var var1599: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1599 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item10.kind;
                switch (kind8) {
                    case Weapon(enumParam1773):
                        var31 = enumParam1773;
                    case Active(enumParam1774):
                        var31 = enumParam1774;
                    case Talisman(enumParam1775):
                        var31 = enumParam1775;
                    case BagItem(enumParam1776):
                        var31 = enumParam1776;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam1777):
                        var31 = enumParam1777;
                    case PreciousLoot(enumParam1778):
                        var31 = enumParam1778;
                    case Meta(enumParam1779):
                        var31 = enumParam1779;
                    case Perk(enumParam1780):
                        var31 = enumParam1780;
                    case Skin(enumParam1781):
                        var31 = enumParam1781;
                    case Head(enumParam1782):
                        var31 = enumParam1782;
                    case Aspect(enumParam1783):
                        var31 = enumParam1783;
                    case BossRushStatueUnlock(enumParam1784):
                        var31 = enumParam1784;
                }
                item10._itemData = dataItem7.byId.get(var31);
            }
            var1599 = item10._itemData;
        }
        var var1629: Float = cast(propsPrct, Float) + cast(var1599.commonProps.customScaling, Float) * (tier - 1);
        var var112: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var112 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = item11.kind;
                switch (kind9) {
                    case Weapon(enumParam1785):
                        var31 = enumParam1785;
                    case Active(enumParam1786):
                        var31 = enumParam1786;
                    case Talisman(enumParam1787):
                        var31 = enumParam1787;
                    case BagItem(enumParam1788):
                        var31 = enumParam1788;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam1789):
                        var31 = enumParam1789;
                    case PreciousLoot(enumParam1790):
                        var31 = enumParam1790;
                    case Meta(enumParam1791):
                        var31 = enumParam1791;
                    case Perk(enumParam1792):
                        var31 = enumParam1792;
                    case Skin(enumParam1793):
                        var31 = enumParam1793;
                    case Head(enumParam1794):
                        var31 = enumParam1794;
                    case Aspect(enumParam1795):
                        var31 = enumParam1795;
                    case BossRushStatueUnlock(enumParam1796):
                        var31 = enumParam1796;
                }
                item11._itemData = dataItem8.byId.get(var31);
            }
            var112 = item11._itemData;
        }
        var propsPrct2: Float = cast(var112.props.prct, Float);
        var var113: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var113 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem9 = Data.item;
                var kind10: tool.InventItemKind;
                kind10 = item12.kind;
                switch (kind10) {
                    case Weapon(enumParam1797):
                        var31 = enumParam1797;
                    case Active(enumParam1798):
                        var31 = enumParam1798;
                    case Talisman(enumParam1799):
                        var31 = enumParam1799;
                    case BagItem(enumParam1800):
                        var31 = enumParam1800;
                    case __D_Passive:
                        var31 = null;
                    case Consumable(enumParam1801):
                        var31 = enumParam1801;
                    case PreciousLoot(enumParam1802):
                        var31 = enumParam1802;
                    case Meta(enumParam1803):
                        var31 = enumParam1803;
                    case Perk(enumParam1804):
                        var31 = enumParam1804;
                    case Skin(enumParam1805):
                        var31 = enumParam1805;
                    case Head(enumParam1806):
                        var31 = enumParam1806;
                    case Aspect(enumParam1807):
                        var31 = enumParam1807;
                    case BossRushStatueUnlock(enumParam1808):
                        var31 = enumParam1808;
                }
                item12._itemData = dataItem9.byId.get(var31);
            }
            var113 = item12._itemData;
        }
        var commonPropsScaledValueCap: Float = cast(var113.commonProps.scaledValueCap, Float);
        var dmgBuff: Float;
        if (var1629 < propsPrct2) {
            dmgBuff = propsPrct2;
        } else {
            if (commonPropsScaledValueCap < var1629) {
                dmgBuff = commonPropsScaledValueCap;
            } else {
                dmgBuff = var1629;
            }
        }
        this.owner.setAffectS(123, duration, dmgBuff, null);
        this.owner.setAffectS(48, duration);
        if (this.item.hasAffix("Assassin")) {
            this.owner.setAffectS(136, duration);
        }
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (!atk.hasTag(29) && this.item.hasAffix("Assassin") && Std.is(target, en.Mob)) {
            if (this.owner.affects[136].length > 0 && target.life <= 0) {
                var aff: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                aff = this.owner.getShortestAffect(136, null);
                this.owner.removeAffects(aff);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var40: Float;
                var40 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(-2000683008);
                if (get2 != null && var40 < get2.frames && false) {
                } else {
                    if (var40 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var40;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(-2000683008, var40);
                            cd2.fastCheck.set(-2000683008, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var owner2: Entity = this.owner;
        if (owner2.life > 0 && !owner2.destroyed && !this.cd.fastCheck.exists(-2000683008)) {
            if (this.owner.affects[48].length <= 0 && !this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    super.onEnd();
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
    }

    public override function getCLID(): Int {
        return pow.SmokeBomb.__clid;
    }
}
