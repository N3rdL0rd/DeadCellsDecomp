// This file has been completely decompiled.
package pow;

import tool.skill.OldSkill;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class ExtraHeal extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.ExtraHeal);

    public var cooldownToSet: Float;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var cdInst: tool.Cooldown.CdInst;
        var var32: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var36: String;
        var spd: Float = 3.0;
        var play2: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        var var69: Float = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(257949696);
        if (get2 != null && var69 < get2.frames && false) {
        } else {
            if (var69 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var69;
                } else {
                    cdInst = new tool.Cooldown.CdInst(257949696, var69);
                    cd2.fastCheck.set(257949696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item == null) {
            var32 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam119):
                        var36 = enumParam119;
                    case Active(enumParam120):
                        var36 = enumParam120;
                    case Talisman(enumParam121):
                        var36 = enumParam121;
                    case BagItem(enumParam122):
                        var36 = enumParam122;
                    case __D_Passive:
                        var36 = null;
                    case Consumable(enumParam123):
                        var36 = enumParam123;
                    case PreciousLoot(enumParam124):
                        var36 = enumParam124;
                    case Meta(enumParam125):
                        var36 = enumParam125;
                    case Perk(enumParam126):
                        var36 = enumParam126;
                    case Skin(enumParam127):
                        var36 = enumParam127;
                    case Head(enumParam128):
                        var36 = enumParam128;
                    case Aspect(enumParam129):
                        var36 = enumParam129;
                    case BossRushStatueUnlock(enumParam130):
                        var36 = enumParam130;
                }
                item3._itemData = dataItem.byId.get(var36);
            }
            var32 = item3._itemData;
        }
        super.setDurationS(d + super.getModifiedDuration(cast(var32.props.duration, Float)));
        var oldSkill: OldSkill = (cast this.owner : en.Hero).activeSkillsManager.getOldSkill(i);
        this.cooldownToSet = oldSkill.framesToSec(oldSkill.coolDownF);
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.get_hudSkill().hideIcon();
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function get_hudSkill(): Skill {
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var owner2: en.Hero;
            owner2 = (cast this.owner : en.Hero);
            var inventory2: tool.Inventory;
            inventory2 = owner2.inventory;
            if (owner2.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).startCooldownForItem(this.item, this.cooldownToSet);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var var6: String = "casting";
        if (k == "casting") {
            var c: Int = 1109865;
            var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var8 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam318):
                            var6 = enumParam318;
                        case Active(enumParam319):
                            var6 = enumParam319;
                        case Talisman(enumParam320):
                            var6 = enumParam320;
                        case BagItem(enumParam321):
                            var6 = enumParam321;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam322):
                            var6 = enumParam322;
                        case PreciousLoot(enumParam323):
                            var6 = enumParam323;
                        case Meta(enumParam324):
                            var6 = enumParam324;
                        case Perk(enumParam325):
                            var6 = enumParam325;
                        case Skin(enumParam326):
                            var6 = enumParam326;
                        case Head(enumParam327):
                            var6 = enumParam327;
                        case Aspect(enumParam328):
                            var6 = enumParam328;
                        case BossRushStatueUnlock(enumParam329):
                            var6 = enumParam329;
                    }
                    item3._itemData = dataItem.byId.get(var6);
                }
                var8 = item3._itemData;
            }
            var duration: Float = super.getModifiedDuration(cast(var8.props.duration, Float));
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var19 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam330):
                            var6 = enumParam330;
                        case Active(enumParam331):
                            var6 = enumParam331;
                        case Talisman(enumParam332):
                            var6 = enumParam332;
                        case BagItem(enumParam333):
                            var6 = enumParam333;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam334):
                            var6 = enumParam334;
                        case PreciousLoot(enumParam335):
                            var6 = enumParam335;
                        case Meta(enumParam336):
                            var6 = enumParam336;
                        case Perk(enumParam337):
                            var6 = enumParam337;
                        case Skin(enumParam338):
                            var6 = enumParam338;
                        case Head(enumParam339):
                            var6 = enumParam339;
                        case Aspect(enumParam340):
                            var6 = enumParam340;
                        case BossRushStatueUnlock(enumParam341):
                            var6 = enumParam341;
                    }
                    item4._itemData = dataItem2.byId.get(var6);
                }
                var19 = item4._itemData;
            }
            var propsPrct: Null<Float> = var19.props.prct;
            var var23: Float;
            if (propsPrct == null) {
                var23 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(propsPrct);
                switch (typeof2) {
                    case TInt, TFloat:
                        var23 = cast(propsPrct, Float);
                    case TBool:
                        var23 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(var27):
                        if (var27 != hl.types.ArrayBase) {
                            if (var27 != String) {
                                var23 = 0.0;
                            } else {
                                var var129: String;
                                if (propsPrct == null) {
                                    var129 = null;
                                } else {
                                    var129 = Std.string(propsPrct);
                                }
                                var6 = var129.substr(1, 999);
                                var23 = cast(Std.parseInt("0x" + var6), Int);
                            }
                        } else {
                            var var30: Array<Float>;
                            var30 = cast cast propsPrct;
                            if (var30.length == 1) {
                                var23 = var30[0];
                            } else {
                                var23 = (var30[0] + var30[1]) * 0.5;
                            }
                        }
                    default:
                        var23 = 0.0;
                }
            }
            var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var35 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam342):
                            var6 = enumParam342;
                        case Active(enumParam343):
                            var6 = enumParam343;
                        case Talisman(enumParam344):
                            var6 = enumParam344;
                        case BagItem(enumParam345):
                            var6 = enumParam345;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam346):
                            var6 = enumParam346;
                        case PreciousLoot(enumParam347):
                            var6 = enumParam347;
                        case Meta(enumParam348):
                            var6 = enumParam348;
                        case Perk(enumParam349):
                            var6 = enumParam349;
                        case Skin(enumParam350):
                            var6 = enumParam350;
                        case Head(enumParam351):
                            var6 = enumParam351;
                        case Aspect(enumParam352):
                            var6 = enumParam352;
                        case BossRushStatueUnlock(enumParam353):
                            var6 = enumParam353;
                    }
                    item5._itemData = dataItem3.byId.get(var6);
                }
                var35 = item5._itemData;
            }
            var scale: Float = var23 + cast(var35.commonProps.customScaling, Float) * (tier - 1);
            var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var38 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam354):
                            var6 = enumParam354;
                        case Active(enumParam355):
                            var6 = enumParam355;
                        case Talisman(enumParam356):
                            var6 = enumParam356;
                        case BagItem(enumParam357):
                            var6 = enumParam357;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam358):
                            var6 = enumParam358;
                        case PreciousLoot(enumParam359):
                            var6 = enumParam359;
                        case Meta(enumParam360):
                            var6 = enumParam360;
                        case Perk(enumParam361):
                            var6 = enumParam361;
                        case Skin(enumParam362):
                            var6 = enumParam362;
                        case Head(enumParam363):
                            var6 = enumParam363;
                        case Aspect(enumParam364):
                            var6 = enumParam364;
                        case BossRushStatueUnlock(enumParam365):
                            var6 = enumParam365;
                    }
                    item6._itemData = dataItem4.byId.get(var6);
                }
                var38 = item6._itemData;
            }
            var commonPropsScaledValueCap: Float = cast(var38.commonProps.scaledValueCap, Float);
            var var188: Float;
            if (scale < 0.0) {
                var188 = 0.0;
            } else {
                if (commonPropsScaledValueCap < scale) {
                    var188 = commonPropsScaledValueCap;
                } else {
                    var188 = scale;
                }
            }
            scale = var188;
            var missingLife: Int = this.owner.maxLife - this.owner.life;
            this.owner.setAffectS(125, duration, missingLife * scale, null);
            var owner3: Entity = this.owner;
            var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var44 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var kind6: tool.InventItemKind;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam366):
                            var6 = enumParam366;
                        case Active(enumParam367):
                            var6 = enumParam367;
                        case Talisman(enumParam368):
                            var6 = enumParam368;
                        case BagItem(enumParam369):
                            var6 = enumParam369;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam370):
                            var6 = enumParam370;
                        case PreciousLoot(enumParam371):
                            var6 = enumParam371;
                        case Meta(enumParam372):
                            var6 = enumParam372;
                        case Perk(enumParam373):
                            var6 = enumParam373;
                        case Skin(enumParam374):
                            var6 = enumParam374;
                        case Head(enumParam375):
                            var6 = enumParam375;
                        case Aspect(enumParam376):
                            var6 = enumParam376;
                        case BossRushStatueUnlock(enumParam377):
                            var6 = enumParam377;
                    }
                    item7._itemData = dataItem5.byId.get(var6);
                }
                var44 = item7._itemData;
            }
            owner3.setAffectS(120, duration, var44.props.prct2, null);
            this.owner.setAffectS(77, duration);
            var owner4: Entity = this.owner;
            var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var46 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam378):
                            var6 = enumParam378;
                        case Active(enumParam379):
                            var6 = enumParam379;
                        case Talisman(enumParam380):
                            var6 = enumParam380;
                        case BagItem(enumParam381):
                            var6 = enumParam381;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam382):
                            var6 = enumParam382;
                        case PreciousLoot(enumParam383):
                            var6 = enumParam383;
                        case Meta(enumParam384):
                            var6 = enumParam384;
                        case Perk(enumParam385):
                            var6 = enumParam385;
                        case Skin(enumParam386):
                            var6 = enumParam386;
                        case Head(enumParam387):
                            var6 = enumParam387;
                        case Aspect(enumParam388):
                            var6 = enumParam388;
                        case BossRushStatueUnlock(enumParam389):
                            var6 = enumParam389;
                    }
                    item8._itemData = dataItem6.byId.get(var6);
                }
                var46 = item8._itemData;
            }
            owner4.setAffectS(28, cast(var46.props.duration2, Float));
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames2: Float = super.secToFrames(0.2);
            if (secToFrames2 > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames2;
                }
            }
            (cast this.owner : en.Hero).setHeadMode(tool.HeadMode.Electric(c, c), duration, null);
            this.owner._level.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner5: Entity = this.owner;
            var owner2: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner5.cx + owner5.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, c, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), c, null, null);
            this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        }
    }

    public override function getCLID(): Int {
        return pow.ExtraHeal.__clid;
    }
}
