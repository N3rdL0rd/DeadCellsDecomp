// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.HParticle;

class GiantWhistle extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.GiantWhistle);

    public var target: Entity;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam114):
                        var12 = enumParam114;
                    case Active(enumParam115):
                        var12 = enumParam115;
                    case Talisman(enumParam116):
                        var12 = enumParam116;
                    case BagItem(enumParam117):
                        var12 = enumParam117;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam118):
                        var12 = enumParam118;
                    case PreciousLoot(enumParam119):
                        var12 = enumParam119;
                    case Meta(enumParam120):
                        var12 = enumParam120;
                    case Perk(enumParam121):
                        var12 = enumParam121;
                    case Skin(enumParam122):
                        var12 = enumParam122;
                    case Head(enumParam123):
                        var12 = enumParam123;
                    case Aspect(enumParam124):
                        var12 = enumParam124;
                    case BossRushStatueUnlock(enumParam125):
                        var12 = enumParam125;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = (cast item3._itemData);
        }
        super.setDurationS(cast(var6.props.duration, Float) + 0.1);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_giant_whistle_call.wav", hxd.res.Sound) : hxd.res.Sound), this.owner.get_headX(), this.owner.get_headY(), null, null, null);
        this.owner._level.fx.wakeUp(this.owner, 16777215);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            var31 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam126):
                        var12 = enumParam126;
                    case Active(enumParam127):
                        var12 = enumParam127;
                    case Talisman(enumParam128):
                        var12 = enumParam128;
                    case BagItem(enumParam129):
                        var12 = enumParam129;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam130):
                        var12 = enumParam130;
                    case PreciousLoot(enumParam131):
                        var12 = enumParam131;
                    case Meta(enumParam132):
                        var12 = enumParam132;
                    case Perk(enumParam133):
                        var12 = enumParam133;
                    case Skin(enumParam134):
                        var12 = enumParam134;
                    case Head(enumParam135):
                        var12 = enumParam135;
                    case Aspect(enumParam136):
                        var12 = enumParam136;
                    case BossRushStatueUnlock(enumParam137):
                        var12 = enumParam137;
                }
                item4._itemData = dataItem2.byId.get(var12);
            }
            var31 = (cast item4._itemData);
        }
        cd2._setF(-1971322880, cast(var31.props.duration, Float) * 0.5 * cd3.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        var var11: Bool;
        var var25: String;
        var e: en.Mob;
        switch (k) {
            case "answer":
                if (this.target != null) {
                    var target3: Entity;
                    target3 = this.target;
                    var11 = target3.life > 0 && !target3.destroyed;
                } else {
                    var11 = false;
                }
                if (var11) {
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var target4: Entity;
                    target4 = this.target;
                    var var79: Float;
                    var79 = target4.cx + target4.xr;
                    var target2: Entity;
                    target2 = this.target;
                    var var84: Float;
                    var84 = target2.cy + target2.yr;
                    var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var20 = null;
                    } else {
                        var item3: tool.InventItem;
                        item3 = this.item;
                        if (item3._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind2: tool.InventItemKind;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam319):
                                    var25 = enumParam319;
                                case Active(enumParam320):
                                    var25 = enumParam320;
                                case Talisman(enumParam321):
                                    var25 = enumParam321;
                                case BagItem(enumParam322):
                                    var25 = enumParam322;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam323):
                                    var25 = enumParam323;
                                case PreciousLoot(enumParam324):
                                    var25 = enumParam324;
                                case Meta(enumParam325):
                                    var25 = enumParam325;
                                case Perk(enumParam326):
                                    var25 = enumParam326;
                                case Skin(enumParam327):
                                    var25 = enumParam327;
                                case Head(enumParam328):
                                    var25 = enumParam328;
                                case Aspect(enumParam329):
                                    var25 = enumParam329;
                                case BossRushStatueUnlock(enumParam330):
                                    var25 = enumParam330;
                            }
                            item3._itemData = dataItem.byId.get(var25);
                        }
                        var20 = (cast item3._itemData);
                    }
                    fx2.giantShoryuken(var79 * 24.0, var84 * 24.0, cast(var20.props.duration, Float) / 2.0, this.target);
                    this.shoryuken(this.target);
                    (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.item.posID);
                    if (this.item.hasAffix("Echo")) {
                        e = this.lockTarget();
                        if (e != null && !pr.Game.ME.hasCinematic()) {
                            e.interruptSkills();
                            if (e._infos == null) {
                                e._infos = Data.mob.byId.get(e.type);
                            }
                            if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                                e.lockAiS(0.3);
                            }
                            this.owner._level.fx.wakeUp(e);
                            var audioTmp2 = this.owner._level.lAudio;
                            var loaderTmp2 = hxd.Res.get_loader();
                            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_giant_whistle_answer.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            var var53: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                            if (this.item == null) {
                                var53 = null;
                            } else {
                                var item4: tool.InventItem;
                                item4 = this.item;
                                if (item4._itemData == null) {
                                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                                    dataItem2 = Data.item;
                                    var kind3: tool.InventItemKind;
                                    kind3 = item4.kind;
                                    switch (kind3) {
                                        case Weapon(enumParam331):
                                            var25 = enumParam331;
                                        case Active(enumParam332):
                                            var25 = enumParam332;
                                        case Talisman(enumParam333):
                                            var25 = enumParam333;
                                        case BagItem(enumParam334):
                                            var25 = enumParam334;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam335):
                                            var25 = enumParam335;
                                        case PreciousLoot(enumParam336):
                                            var25 = enumParam336;
                                        case Meta(enumParam337):
                                            var25 = enumParam337;
                                        case Perk(enumParam338):
                                            var25 = enumParam338;
                                        case Skin(enumParam339):
                                            var25 = enumParam339;
                                        case Head(enumParam340):
                                            var25 = enumParam340;
                                        case Aspect(enumParam341):
                                            var25 = enumParam341;
                                        case BossRushStatueUnlock(enumParam342):
                                            var25 = enumParam342;
                                    }
                                    item4._itemData = dataItem2.byId.get(var25);
                                }
                                var53 = (cast item4._itemData);
                            }
                            var var163: Float;
                            cd2._setF(-1948254208, cast(var53.props.duration, Float) / 8.0 * cd3.baseFps, false);
                            this.target = e;
                        } else {
                            if (!this.destroyed) {
                                this.destroyed = true;
                                if (!this.owner.destroyed && this.owner._level != null) {
                                    super.onEnd();
                                }
                            }
                        }
                    } else {
                        if (!this.destroyed) {
                            this.destroyed = true;
                            if (!this.owner.destroyed && this.owner._level != null) {
                                super.onEnd();
                            }
                        }
                    }
                } else {
                    this.fail();
                }
            case "answerEcho":
                if (this.target != null) {
                    var target5: Entity;
                    target5 = this.target;
                    var11 = target5.life > 0 && !target5.destroyed;
                } else {
                    var11 = false;
                }
                if (var11) {
                    var fx3: Fx;
                    fx3 = this.owner._level.fx;
                    var target6: Entity;
                    target6 = this.target;
                    var var193: Float;
                    var193 = target6.cx + target6.xr;
                    var target7: Entity;
                    target7 = this.target;
                    var var200: Float;
                    var200 = target7.cy + target7.yr;
                    var var204: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var204 = null;
                    } else {
                        var item5: tool.InventItem;
                        item5 = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam343):
                                    var25 = enumParam343;
                                case Active(enumParam344):
                                    var25 = enumParam344;
                                case Talisman(enumParam345):
                                    var25 = enumParam345;
                                case BagItem(enumParam346):
                                    var25 = enumParam346;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam347):
                                    var25 = enumParam347;
                                case PreciousLoot(enumParam348):
                                    var25 = enumParam348;
                                case Meta(enumParam349):
                                    var25 = enumParam349;
                                case Perk(enumParam350):
                                    var25 = enumParam350;
                                case Skin(enumParam351):
                                    var25 = enumParam351;
                                case Head(enumParam352):
                                    var25 = enumParam352;
                                case Aspect(enumParam353):
                                    var25 = enumParam353;
                                case BossRushStatueUnlock(enumParam354):
                                    var25 = enumParam354;
                            }
                            item5._itemData = dataItem3.byId.get(var25);
                        }
                        var204 = (cast item5._itemData);
                    }
                    fx3.giantShoryuken(var193 * 24.0, var200 * 24.0, cast(var204.props.duration, Float) / 2.0, this.target, true);
                    this.shoryuken(this.target);
                    if (!this.destroyed) {
                        this.destroyed = true;
                        if (!this.owner.destroyed && this.owner._level != null) {
                            super.onEnd();
                        }
                    }
                } else {
                    this.fail();
                }
            case "calling":
                e = this.lockTarget();
                if (e != null && !pr.Game.ME.hasCinematic()) {
                    e.interruptSkills();
                    if (e._infos == null) {
                        e._infos = Data.mob.byId.get(e.type);
                    }
                    if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                        e.lockAiS(0.3);
                    }
                    this.owner._level.fx.wakeUp(e);
                    var audioTmp3 = this.owner._level.lAudio;
                    var loaderTmp3 = hxd.Res.get_loader();
                    audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/active/active_giant_whistle_answer.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var var278: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var278 = null;
                    } else {
                        var item6: tool.InventItem;
                        item6 = this.item;
                        if (item6._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = item6.kind;
                            switch (kind5) {
                                case Weapon(enumParam355):
                                    var25 = enumParam355;
                                case Active(enumParam356):
                                    var25 = enumParam356;
                                case Talisman(enumParam357):
                                    var25 = enumParam357;
                                case BagItem(enumParam358):
                                    var25 = enumParam358;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam359):
                                    var25 = enumParam359;
                                case PreciousLoot(enumParam360):
                                    var25 = enumParam360;
                                case Meta(enumParam361):
                                    var25 = enumParam361;
                                case Perk(enumParam362):
                                    var25 = enumParam362;
                                case Skin(enumParam363):
                                    var25 = enumParam363;
                                case Head(enumParam364):
                                    var25 = enumParam364;
                                case Aspect(enumParam365):
                                    var25 = enumParam365;
                                case BossRushStatueUnlock(enumParam366):
                                    var25 = enumParam366;
                            }
                            item6._itemData = dataItem4.byId.get(var25);
                        }
                        var278 = (cast item6._itemData);
                    }
                    var var312: Float;
                    cd4._setF(-1950351360, cast(var278.props.duration, Float) / 8.0 * cd5.baseFps, false);
                    this.target = e;
                } else {
                    this.fail();
                }
        }
    }

    public function fail(): Void {
        (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function lockTarget(): en.Mob {
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(element1) {
            var var96: Bool;
            if (element1.life > 0 && !element1.destroyed && element1._targetable && this.owner.isOpponent(element1) && element1.canBeDetected()) {
                var viewport2: Viewport = this.owner._level.viewport;
                var var73: Float = (element1.cx + element1.xr) * 24.0 - viewport2.x;
                var var24: Bool;
                if ((var73 < 0.0 ? -var73 : var73) <= (viewport2.wid >> 1 : Float)) {
                    var var89: Float = (element1.cy + element1.yr) * 24.0 - element1.hei * 0.5 - viewport2.y;
                    var24 = (var89 < 0.0 ? -var89 : var89) <= (viewport2.hei >> 1 : Float);
                } else {
                    var24 = false;
                }
                var96 = !var24;
            } else {
                var96 = true;
            }
            return var96 || !element1.canBeHitBy(this.owner);
        });
        dh.score(function(element2) {
            var owner2: Entity = this.owner;
            return owner2.dir == ((element2 == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (element2.cx + element2.xr) * 24.0 ? -1 : 1))) ? 2.0 : 0.0;
        });
        dh.score(function(element3) {
            var owner3: Entity = this.owner;
            return element3.dir == ((owner3 == null ? element3.dir : ((element3.cx + element3.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 ? -1 : 1))) ? 2.0 : 0.0;
        });
        dh.score(function(element4) return element4.getLifeRatio() * 3.0);
        dh.score(function(element5) return element5.isSideKick() ? -10.0 : 0.0);
        dh.score(function(element6) return element6.elite ? 10.0 : 0.0);
        dh.score(function(element7) return element7.aTarget == this.owner ? 5.0 : 0.0);
        dh.score(function(element8) {
            if (element8._infos == null) {
                element8._infos = Data.mob.byId.get(element8.type);
            }
            var life2: Dynamic = element8._infos.life;
            var var33: libs.Rand;
            var33 = null;
            var var313: Bool;
            var313 = false;
            var var315: Float;
            if (life2 == null) {
                var315 = 0.0;
            } else {
                switch (Type.typeof(life2)) {
                    case TInt, TFloat:
                        var315 = cast(life2, Float);
                    case TBool:
                        var315 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var37):
                        if (var37 != hl.types.ArrayBase) {
                            if (var37 != String) {
                                var315 = 0.0;
                            } else {
                                var315 = cast(Std.parseInt("0x" + ((life2 == null ? null : Std.string(life2))).substr(1, 999)), Int);
                            }
                        } else {
                            var var40: Array<Float> = life2;
                            if (var40.length == 1) {
                                if (var313 || Cdb.NO_RANDOM) {
                                    var315 = var40[0];
                                } else {
                                    var var356: Float = var40[0] * (var33 == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + var33.rand() * 0.20000000000000007);
                                    var315 = ((Type.typeof(var40[0]) == Type.ValueType.TInt ? Std.int((var356 > 0.0 ? var356 + 0.5 : (var356 < 0.0 ? var356 - 0.5 : 0.0))) : var356));
                                }
                            } else {
                                if (var313) {
                                    var315 = (var40[0] + var40[1]) * 0.5;
                                } else {
                                    if (var33 == null) {
                                        var var387: Float = var40[0];
                                        var var393: Float;
                                        var393 = var40[1];
                                        var315 = var387 + Math.random() * (var393 - var387);
                                    } else {
                                        var var403: Float = var40[0];
                                        var315 = var403 + var33.rand() * (var40[1] - var403);
                                    }
                                }
                            }
                        }
                    default:
                        var315 = 0.0;
                }
            }
            return var315 / 50.0;
        });
        dh.score(function(element9) {
            var owner4: Entity = this.owner;
            var var464: Float;
            if (owner4 == null) {
                var464 = 99999.0;
            } else {
                var var466: Float;
                if (owner4 == null) {
                    var466 = 99999.0;
                } else {
                    var var476: Float = element9.cx + element9.xr - (owner4.cx + owner4.xr);
                    var var490: Float = element9.cy + element9.yr - 0.020833333333333332 * element9.hei - (owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei);
                    var466 = var476 * var476 + var490 * var490;
                }
                var464 = Math.sqrt(var466);
            }
            return -var464 / 4.0;
        });
        dh.score(function(element10) return (element10.affects[28].length <= 0 ? (element10.affects[5].length > 0 ? -100.0 : 0.0) : -100.0));
        dh.score(function(element11) return (element11.affects[23].length <= 0 ? (element11.affects[8].length > 0 ? -2.0 : 0.0) : -2.0));
        return dh.getBest();
    }

    public function shoryuken(e: Entity): Void {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var13: String;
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
                    case Weapon(enumParam881):
                        var13 = enumParam881;
                    case Active(enumParam882):
                        var13 = enumParam882;
                    case Talisman(enumParam883):
                        var13 = enumParam883;
                    case BagItem(enumParam884):
                        var13 = enumParam884;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam885):
                        var13 = enumParam885;
                    case PreciousLoot(enumParam886):
                        var13 = enumParam886;
                    case Meta(enumParam887):
                        var13 = enumParam887;
                    case Perk(enumParam888):
                        var13 = enumParam888;
                    case Skin(enumParam889):
                        var13 = enumParam889;
                    case Head(enumParam890):
                        var13 = enumParam890;
                    case Aspect(enumParam891):
                        var13 = enumParam891;
                    case BossRushStatueUnlock(enumParam892):
                        var13 = enumParam892;
                }
                item4._itemData = dataItem.byId.get(var13);
            }
            var6 = (cast item4._itemData);
        }
        var propsPower: Dynamic = var6.props.power;
        var var20: Float;
        var var34: Float;
        if (propsPower == null) {
            var20 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var20 = cast(propsPower, Float);
                case TBool:
                    var20 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var26):
                    if (var26 != hl.types.ArrayBase) {
                        if (var26 != String) {
                            var20 = 0.0;
                        } else {
                            var var221: String = (propsPower == null ? null : Std.string(propsPower));
                            var13 = var221.substr(1, 999);
                            var20 = cast(Std.parseInt("0x" + var13), Int);
                        }
                    } else {
                        var var29: Array<Float>;
                        var29 = propsPower;
                        if (var29.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var131: Float;
                                var131 = var29[0];
                                if (null == null) {
                                    var34 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var141: Float;
                                    var141 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var141;
                                    var34 = 0.9 + ((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var153: Float;
                                var153 = var131 * var34;
                                var var166: Float = (Type.typeof(var29[0]) == Type.ValueType.TInt ? Std.int((var153 > 0.0 ? var153 + 0.5 : (var153 < 0.0 ? var153 - 0.5 : 0.0))) : var153);
                                var20 = var166;
                            } else {
                                var20 = var29[0];
                            }
                        } else {
                            if (false) {
                                var20 = (var29[0] + var29[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var182: Float;
                                    var182 = var29[0];
                                    var20 = var182 + Math.random() * (var29[1] - var182);
                                } else {
                                    var var197: Float;
                                    var197 = var29[0];
                                    var34 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var34;
                                    var20 = var197 + ((Std.int(var34) & 1073741823) : Int) % 10007 / 10007.0 * (var29[1] - var197);
                                }
                            }
                        }
                    }
                default:
                    var20 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, var20);
        a.addTag(14);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        var isSuccess2: Bool = a.isSuccess();
        if (isSuccess2) {
            var var285: Bool;
            if (e._level != null) {
                var var45: LevelMap = (e._level == null ? null : e._level.map);
                if (var45 != null) {
                    var var235: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var var239: Int;
                    var239 = e.cy + 1;
                    var var267: LevelMap;
                    var var269: Int;
                    var var270: Int;
                    if (var235.hasColl(eCx, var239)) {
                        var eYr: Float;
                        eYr = e.yr;
                        var var48: LevelMap = (e._level == null ? null : e._level.map);
                        var34 = var48.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                        if (eYr >= var34 && e.dy == 0.0) {
                            var285 = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var267 = null;
                                } else {
                                    var267 = e._level.map;
                                }
                                var269 = e.cx;
                                var270 = e.cy;
                                var285 = var269 >= 0 && var269 < var267.wid && var270 >= 0 && var270 < var267.hei && var267.collisions[var269 + var270 * var267.wid] & 512 != 0;
                            } else {
                                var285 = false;
                            }
                        }
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var267 = null;
                            } else {
                                var267 = e._level.map;
                            }
                            var269 = e.cx;
                            var270 = e.cy;
                            var285 = var269 >= 0 && var269 < var267.wid && var270 >= 0 && var270 < var267.hei && var267.collisions[var269 + var270 * var267.wid] & 512 != 0;
                        } else {
                            var285 = false;
                        }
                    }
                } else {
                    var285 = false;
                }
            } else {
                var285 = false;
            }
            var var345: Bool;
            if (var285) {
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var eCx2: Int;
                eCx2 = e.cx;
                var var291: Int;
                var291 = e.cy + 1;
                var var55: Bool;
                if (eCx2 >= 0 && eCx2 < map2.wid && var291 >= 0 && var291 < map2.hei) {
                    if (map2.collisions[eCx2 + var291 * map2.wid] & 8 != 0) {
                        if (map2.hasColl(eCx2, var291 + 1)) {
                            var55 = eCx2 >= 0 && eCx2 < map2.wid && var291 - 1 >= 0 && var291 - 1 < map2.hei && map2.collisions[eCx2 + (var291 - 1) * map2.wid] & 512 != 0;
                        } else {
                            var55 = true;
                        }
                    } else {
                        var55 = false;
                    }
                } else {
                    var55 = false;
                }
                var345 = !var55;
            } else {
                var345 = false;
            }
            if (var345) {
                this.owner._level.fx.groundStones((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, null, 1.5);
            }
            var p: HParticle = this.owner._level.fx.playAnimOld("fxGiantFist", (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1, cast 1, 1.5, true);
            var audioTmp4 = this.owner._level.lAudio;
            var loaderTmp4 = hxd.Res.get_loader();
            audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/active/active_giant_whistle_hit.wav", hxd.res.Sound) : hxd.res.Sound), e.get_headX(), e.get_headY(), null, null, null);
            this.owner._level.viewport.shakeS(0.0, 4.0, 0.5);
            var var70: Boot = Boot.ME;
            var var72: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var72 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam893):
                            var13 = enumParam893;
                        case Active(enumParam894):
                            var13 = enumParam894;
                        case Talisman(enumParam895):
                            var13 = enumParam895;
                        case BagItem(enumParam896):
                            var13 = enumParam896;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam897):
                            var13 = enumParam897;
                        case PreciousLoot(enumParam898):
                            var13 = enumParam898;
                        case Meta(enumParam899):
                            var13 = enumParam899;
                        case Perk(enumParam900):
                            var13 = enumParam900;
                        case Skin(enumParam901):
                            var13 = enumParam901;
                        case Head(enumParam902):
                            var13 = enumParam902;
                        case Aspect(enumParam903):
                            var13 = enumParam903;
                        case BossRushStatueUnlock(enumParam904):
                            var13 = enumParam904;
                    }
                    item5._itemData = dataItem2.byId.get(var13);
                }
                var72 = (cast item5._itemData);
            }
            var70.slowMo(cast(var72.props.duration2, Float), 0.35, true, null);
            var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var74 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item6.kind;
                    switch (kind4) {
                        case Weapon(enumParam905):
                            var13 = enumParam905;
                        case Active(enumParam906):
                            var13 = enumParam906;
                        case Talisman(enumParam907):
                            var13 = enumParam907;
                        case BagItem(enumParam908):
                            var13 = enumParam908;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam909):
                            var13 = enumParam909;
                        case PreciousLoot(enumParam910):
                            var13 = enumParam910;
                        case Meta(enumParam911):
                            var13 = enumParam911;
                        case Perk(enumParam912):
                            var13 = enumParam912;
                        case Skin(enumParam913):
                            var13 = enumParam913;
                        case Head(enumParam914):
                            var13 = enumParam914;
                        case Aspect(enumParam915):
                            var13 = enumParam915;
                        case BossRushStatueUnlock(enumParam916):
                            var13 = enumParam916;
                    }
                    item6._itemData = dataItem3.byId.get(var13);
                }
                var74 = (cast item6._itemData);
            }
            e.bump(0.0, -cast(var74.props.bump, Float), null);
            if ((e.life <= 0 || e.destroyed) && Std.random(100) <= 5) {
                var var76: (Void -> Event);
                var76 = () -> this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/rtc_giant_laugh.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                var var77: (Void -> Void);
                var77 = var76;
                haxe.Timer.delay(var77, 2);
            }
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var oth: tool.Team.TeamIterator;
            if (owner3._team == null) {
                oth = null;
            } else {
                var var468: tool.Team;
                var468 = owner3._team;
                oth = var468.opponentsIterator.reset(var468);
            }
            while (oth.hasNext()) {
                var oth1: Entity;
                oth1 = oth.next();
                if (oth1 == e) {
                    continue;
                }
                var var473: Float;
                if (e == null) {
                    var473 = 99999.0;
                } else {
                    var var475: Float;
                    if (e == null) {
                        var475 = 99999.0;
                    } else {
                        var var483: Float;
                        var483 = oth1.cx + oth1.xr - (e.cx + e.xr);
                        var var496: Float;
                        var496 = oth1.cy + oth1.yr - 0.020833333333333332 * oth1.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var475 = var483 * var483 + var496 * var496;
                    }
                    var473 = Math.sqrt(var475);
                }
                var var87: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var87 = null;
                } else {
                    var item7: tool.InventItem;
                    item7 = this.item;
                    if (item7._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        var kind5: tool.InventItemKind;
                        kind5 = item7.kind;
                        switch (kind5) {
                            case Weapon(enumParam917):
                                var13 = enumParam917;
                            case Active(enumParam918):
                                var13 = enumParam918;
                            case Talisman(enumParam919):
                                var13 = enumParam919;
                            case BagItem(enumParam920):
                                var13 = enumParam920;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam921):
                                var13 = enumParam921;
                            case PreciousLoot(enumParam922):
                                var13 = enumParam922;
                            case Meta(enumParam923):
                                var13 = enumParam923;
                            case Perk(enumParam924):
                                var13 = enumParam924;
                            case Skin(enumParam925):
                                var13 = enumParam925;
                            case Head(enumParam926):
                                var13 = enumParam926;
                            case Aspect(enumParam927):
                                var13 = enumParam927;
                            case BossRushStatueUnlock(enumParam928):
                                var13 = enumParam928;
                        }
                        item7._itemData = dataItem4.byId.get(var13);
                    }
                    var87 = (cast item7._itemData);
                }
                if (cast(var87.props.distance, Float) >= var473) {
                    var var88: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var88 = null;
                    } else {
                        var item8: tool.InventItem;
                        item8 = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind6: tool.InventItemKind;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam929):
                                    var13 = enumParam929;
                                case Active(enumParam930):
                                    var13 = enumParam930;
                                case Talisman(enumParam931):
                                    var13 = enumParam931;
                                case BagItem(enumParam932):
                                    var13 = enumParam932;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam933):
                                    var13 = enumParam933;
                                case PreciousLoot(enumParam934):
                                    var13 = enumParam934;
                                case Meta(enumParam935):
                                    var13 = enumParam935;
                                case Perk(enumParam936):
                                    var13 = enumParam936;
                                case Skin(enumParam937):
                                    var13 = enumParam937;
                                case Head(enumParam938):
                                    var13 = enumParam938;
                                case Aspect(enumParam939):
                                    var13 = enumParam939;
                                case BossRushStatueUnlock(enumParam940):
                                    var13 = enumParam940;
                            }
                            item8._itemData = dataItem5.byId.get(var13);
                        }
                        var88 = (cast item8._itemData);
                    }
                    var propsBump: Float;
                    propsBump = cast(var88.props.bump, Float);
                    var var553: Int = (oth1 == null ? e.dir : ((oth1.cx + oth1.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1));
                    var var573: Float;
                    var573 = propsBump * var553 * (0.8 + Math.random() * 0.3999999999999999);
                    var var89: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var89 = null;
                    } else {
                        var item9: tool.InventItem;
                        item9 = this.item;
                        if (item9._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem6 = Data.item;
                            var kind7: tool.InventItemKind;
                            kind7 = item9.kind;
                            switch (kind7) {
                                case Weapon(enumParam941):
                                    var13 = enumParam941;
                                case Active(enumParam942):
                                    var13 = enumParam942;
                                case Talisman(enumParam943):
                                    var13 = enumParam943;
                                case BagItem(enumParam944):
                                    var13 = enumParam944;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam945):
                                    var13 = enumParam945;
                                case PreciousLoot(enumParam946):
                                    var13 = enumParam946;
                                case Meta(enumParam947):
                                    var13 = enumParam947;
                                case Perk(enumParam948):
                                    var13 = enumParam948;
                                case Skin(enumParam949):
                                    var13 = enumParam949;
                                case Head(enumParam950):
                                    var13 = enumParam950;
                                case Aspect(enumParam951):
                                    var13 = enumParam951;
                                case BossRushStatueUnlock(enumParam952):
                                    var13 = enumParam952;
                            }
                            item9._itemData = dataItem6.byId.get(var13);
                        }
                        var89 = (cast item9._itemData);
                    }
                    oth1.bump(var573, -cast(var89.props.bump, Float) * (0.4 + Math.random() * 0.19999999999999996), null);
                    oth1.setAffectS(8, 0.5);
                }
            }
            var var625: Bool;
            if (this.owner._level != null) {
                var var91: Null<Int>;
                var91 = 5;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                if (null != null) {
                    var625 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var625 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var91 != null) {
                            var625 = infosFlagsProps.gameplayFlags & 1 << cast(var91, Int) != 0;
                        } else {
                            if (null != null) {
                                var625 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var625 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                var625 = false;
            }
            if (var625) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var var657: Float;
                    if (entity == null) {
                        var657 = 99999.0;
                    } else {
                        var var659: Float;
                        if (entity == null) {
                            var659 = 99999.0;
                        } else {
                            var var669: Float;
                            var669 = e.cx + e.xr - (entity.cx + entity.xr);
                            var var684: Float;
                            var684 = e.cy + e.yr - 0.020833333333333332 * e.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                            var659 = var669 * var669 + var684 * var684;
                        }
                        var657 = Math.sqrt(var659);
                    }
                    var var690: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var690 = null;
                    } else {
                        var item10: tool.InventItem;
                        item10 = this.item;
                        if (item10._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem7 = Data.item;
                            var kind8: tool.InventItemKind;
                            kind8 = item10.kind;
                            switch (kind8) {
                                case Weapon(enumParam953):
                                    var13 = enumParam953;
                                case Active(enumParam954):
                                    var13 = enumParam954;
                                case Talisman(enumParam955):
                                    var13 = enumParam955;
                                case BagItem(enumParam956):
                                    var13 = enumParam956;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam957):
                                    var13 = enumParam957;
                                case PreciousLoot(enumParam958):
                                    var13 = enumParam958;
                                case Meta(enumParam959):
                                    var13 = enumParam959;
                                case Perk(enumParam960):
                                    var13 = enumParam960;
                                case Skin(enumParam961):
                                    var13 = enumParam961;
                                case Head(enumParam962):
                                    var13 = enumParam962;
                                case Aspect(enumParam963):
                                    var13 = enumParam963;
                                case BossRushStatueUnlock(enumParam964):
                                    var13 = enumParam964;
                            }
                            item10._itemData = dataItem7.byId.get(var13);
                        }
                        var690 = (cast item10._itemData);
                    }
                    if (var657 < cast(var690.props.distance, Float)) {
                        var owner4: Entity;
                        owner4 = this.owner;
                        var item11: tool.InventItem;
                        item11 = this.item;
                        var var717: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var717 = null;
                        } else {
                            var item12: tool.InventItem;
                            item12 = this.item;
                            if (item12._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem8 = Data.item;
                                var kind9: tool.InventItemKind;
                                kind9 = item12.kind;
                                switch (kind9) {
                                    case Weapon(enumParam965):
                                        var13 = enumParam965;
                                    case Active(enumParam966):
                                        var13 = enumParam966;
                                    case Talisman(enumParam967):
                                        var13 = enumParam967;
                                    case BagItem(enumParam968):
                                        var13 = enumParam968;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam969):
                                        var13 = enumParam969;
                                    case PreciousLoot(enumParam970):
                                        var13 = enumParam970;
                                    case Meta(enumParam971):
                                        var13 = enumParam971;
                                    case Perk(enumParam972):
                                        var13 = enumParam972;
                                    case Skin(enumParam973):
                                        var13 = enumParam973;
                                    case Head(enumParam974):
                                        var13 = enumParam974;
                                    case Aspect(enumParam975):
                                        var13 = enumParam975;
                                    case BossRushStatueUnlock(enumParam976):
                                        var13 = enumParam976;
                                }
                                item12._itemData = dataItem8.byId.get(var13);
                            }
                            var717 = (cast item12._itemData);
                        }
                        var propsPower2: Dynamic;
                        propsPower2 = var717.props.power;
                        var var744: Float;
                        if (propsPower2 == null) {
                            var744 = 0.0;
                        } else {
                            var typeof3: Type.ValueType;
                            typeof3 = Type.typeof(propsPower2);
                            switch (typeof3) {
                                case TInt, TFloat:
                                    var744 = cast(propsPower2, Float);
                                case TBool:
                                    var744 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                                case TClass(var750):
                                    if (var750 != hl.types.ArrayBase) {
                                        if (var750 != String) {
                                            var744 = 0.0;
                                        } else {
                                            var var870: String = (propsPower2 == null ? null : Std.string(propsPower2));
                                            var744 = cast(Std.parseInt("0x" + var870.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var var754: Array<Float>;
                                        var754 = propsPower2;
                                        if (var754.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var var767: Float;
                                                var767 = var754[0];
                                                var var776: Float;
                                                if (null == null) {
                                                    var776 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var var781: Float;
                                                    var781 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var781;
                                                    var776 = 0.9 + ((Std.int(var781) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var var794: Float;
                                                var794 = var767 * var776;
                                                var var809: Float = (Type.typeof(var754[0]) == Type.ValueType.TInt ? Std.int((var794 > 0.0 ? var794 + 0.5 : (var794 < 0.0 ? var794 - 0.5 : 0.0))) : var794);
                                                var744 = var809;
                                            } else {
                                                var744 = var754[0];
                                            }
                                        } else {
                                            if (false) {
                                                var744 = (var754[0] + var754[1]) * 0.5;
                                            } else {
                                                if (null == null) {
                                                    var var827: Float;
                                                    var827 = var754[0];
                                                    var744 = var827 + Math.random() * (var754[1] - var827);
                                                } else {
                                                    var var843: Float;
                                                    var843 = var754[0];
                                                    var var851: Float;
                                                    var851 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var851;
                                                    var744 = var843 + ((Std.int(var851) & 1073741823) : Int) % 10007 / 10007.0 * (var754[1] - var843);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var744 = 0.0;
                            }
                        }
                        a = tool.atk.AttackUtils.createFromHeroItem(owner4, item11, var744);
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
        } else {
            this.fail();
        }
    }

    public override function getCLID(): Int {
        return pow.GiantWhistle.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.GiantWhistle.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }
}
