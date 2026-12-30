// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;

class Tornado extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Tornado);

    public var dir: Int;
    public var dx: Float;
    public var curX: Float;
    public var curY: Float;
    public var onGround: Bool;
    public var speed: Float;
    public var tickRate: Float;
    public var sharknado: Bool;
    public var area: tool.Area;

    public function new(e: Entity, i: tool.InventItem) {
        this.sharknado = false;
        super(e, i);
        this.onGround = true;
        var owner2: Entity = this.owner;
        this.curX = (owner2.cx + owner2.xr) * 24.0;
        var owner3: Entity = this.owner;
        this.curY = (owner3.cy + owner3.yr) * 24.0;
        this.dir = this.owner.dir;
        this.dx = 0.0;
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var12 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var17: String;
                switch (kind2) {
                    case Weapon(enumParam115):
                        var17 = enumParam115;
                    case Active(enumParam116):
                        var17 = enumParam116;
                    case Talisman(enumParam117):
                        var17 = enumParam117;
                    case BagItem(enumParam118):
                        var17 = enumParam118;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam119):
                        var17 = enumParam119;
                    case PreciousLoot(enumParam120):
                        var17 = enumParam120;
                    case Meta(enumParam121):
                        var17 = enumParam121;
                    case Perk(enumParam122):
                        var17 = enumParam122;
                    case Skin(enumParam123):
                        var17 = enumParam123;
                    case Head(enumParam124):
                        var17 = enumParam124;
                    case Aspect(enumParam125):
                        var17 = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        var17 = enumParam126;
                }
                item3._itemData = dataItem.byId.get(var17);
            }
            var12 = (cast item3._itemData);
        }
        super.setDurationS(cast(var12.props.duration, Float));
        if (this.item == null) {
            var22 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var var17: String;
                switch (kind3) {
                    case Weapon(enumParam127):
                        var17 = enumParam127;
                    case Active(enumParam128):
                        var17 = enumParam128;
                    case Talisman(enumParam129):
                        var17 = enumParam129;
                    case BagItem(enumParam130):
                        var17 = enumParam130;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam131):
                        var17 = enumParam131;
                    case PreciousLoot(enumParam132):
                        var17 = enumParam132;
                    case Meta(enumParam133):
                        var17 = enumParam133;
                    case Perk(enumParam134):
                        var17 = enumParam134;
                    case Skin(enumParam135):
                        var17 = enumParam135;
                    case Head(enumParam136):
                        var17 = enumParam136;
                    case Aspect(enumParam137):
                        var17 = enumParam137;
                    case BossRushStatueUnlock(enumParam138):
                        var17 = enumParam138;
                }
                item4._itemData = dataItem2.byId.get(var17);
            }
            var22 = (cast item4._itemData);
        }
        var propsSpeed: Null<Float> = var22.props.speed;
        this.speed = cast(propsSpeed, Float);
        if (this.item == null) {
            var23 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                var var17: String;
                switch (kind4) {
                    case Weapon(enumParam139):
                        var17 = enumParam139;
                    case Active(enumParam140):
                        var17 = enumParam140;
                    case Talisman(enumParam141):
                        var17 = enumParam141;
                    case BagItem(enumParam142):
                        var17 = enumParam142;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(enumParam143):
                        var17 = enumParam143;
                    case PreciousLoot(enumParam144):
                        var17 = enumParam144;
                    case Meta(enumParam145):
                        var17 = enumParam145;
                    case Perk(enumParam146):
                        var17 = enumParam146;
                    case Skin(enumParam147):
                        var17 = enumParam147;
                    case Head(enumParam148):
                        var17 = enumParam148;
                    case Aspect(enumParam149):
                        var17 = enumParam149;
                    case BossRushStatueUnlock(enumParam150):
                        var17 = enumParam150;
                }
                item5._itemData = dataItem3.byId.get(var17);
            }
            var23 = (cast item5._itemData);
        }
        this.tickRate = cast(var23.props.tick, Float);
        if (this.item.hasAffix("DoubleSpeed")) {
            this.speed *= 2.0;
            this.tickRate *= 0.5;
        }
    }

    public function updateSoundPosition(c: hxd.snd.Channel): Void {
        var s: hxd.snd.effect.Spatialization = (cast c.getEffect(hxd.snd.effect.Spatialization) : hxd.snd.effect.Spatialization);
        s.position.x = this.curX / 24.0;
        s.position.y = this.curY / 24.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var viewport2: Viewport = this.owner._level.viewport;
        var var54: Float = this.curX - viewport2.x;
        var var10: Bool;
        if (((viewport2.wid >> 1) + 200 : Float) >= (var54 < 0.0 ? -var54 : var54)) {
            var var62: Float = this.curY - viewport2.y;
            var10 = (var62 < 0.0 ? -var62 : var62) <= ((viewport2.hei >> 1) + 200 : Float);
        } else {
            var10 = false;
        }
        if (var10) {
            var cd2: tool.Cooldown = this.cd;
            var var72: Float = 0.03 * this.cd.baseFps;
            var var15: Bool;
            if (cd2.fastCheck.exists(-1937768448)) {
                var15 = true;
            } else {
                var var78: Float;
                cd2._setF(-1937768448, var72, false);
                var15 = false;
            }
            if (!var15) {
                var var28: String;
                if (this.sharknado) {
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var curX2: Float;
                    curX2 = this.curX;
                    var curY2: Float;
                    curY2 = this.curY;
                    var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var23 = null;
                    } else {
                        var item3: tool.InventItem;
                        item3 = this.item;
                        if (item3._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind2: tool.InventItemKind;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam373):
                                    var28 = enumParam373;
                                case Active(enumParam374):
                                    var28 = enumParam374;
                                case Talisman(enumParam375):
                                    var28 = enumParam375;
                                case BagItem(enumParam376):
                                    var28 = enumParam376;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam377):
                                    var28 = enumParam377;
                                case PreciousLoot(enumParam378):
                                    var28 = enumParam378;
                                case Meta(enumParam379):
                                    var28 = enumParam379;
                                case Perk(enumParam380):
                                    var28 = enumParam380;
                                case Skin(enumParam381):
                                    var28 = enumParam381;
                                case Head(enumParam382):
                                    var28 = enumParam382;
                                case Aspect(enumParam383):
                                    var28 = enumParam383;
                                case BossRushStatueUnlock(enumParam384):
                                    var28 = enumParam384;
                            }
                            item3._itemData = dataItem.byId.get(var28);
                        }
                        var23 = (cast item3._itemData);
                    }
                    var var117: Float;
                    var117 = 24.0 * cast(var23.props.width, Float);
                    var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var33 = null;
                    } else {
                        var item4: tool.InventItem;
                        item4 = this.item;
                        if (item4._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem2 = Data.item;
                            var kind3: tool.InventItemKind;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam385):
                                    var28 = enumParam385;
                                case Active(enumParam386):
                                    var28 = enumParam386;
                                case Talisman(enumParam387):
                                    var28 = enumParam387;
                                case BagItem(enumParam388):
                                    var28 = enumParam388;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam389):
                                    var28 = enumParam389;
                                case PreciousLoot(enumParam390):
                                    var28 = enumParam390;
                                case Meta(enumParam391):
                                    var28 = enumParam391;
                                case Perk(enumParam392):
                                    var28 = enumParam392;
                                case Skin(enumParam393):
                                    var28 = enumParam393;
                                case Head(enumParam394):
                                    var28 = enumParam394;
                                case Aspect(enumParam395):
                                    var28 = enumParam395;
                                case BossRushStatueUnlock(enumParam396):
                                    var28 = enumParam396;
                            }
                            item4._itemData = dataItem2.byId.get(var28);
                        }
                        var33 = (cast item4._itemData);
                    }
                    fx2.tornado(curX2, curY2, var117, 24.0 * cast(var33.props.height, Float), this.dx, 3594456, 3048661);
                } else {
                    var fx3: Fx;
                    fx3 = this.owner._level.fx;
                    var curX3: Float;
                    curX3 = this.curX;
                    var curY3: Float;
                    curY3 = this.curY;
                    var var153: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var153 = null;
                    } else {
                        var item5: tool.InventItem;
                        item5 = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam397):
                                    var28 = enumParam397;
                                case Active(enumParam398):
                                    var28 = enumParam398;
                                case Talisman(enumParam399):
                                    var28 = enumParam399;
                                case BagItem(enumParam400):
                                    var28 = enumParam400;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam401):
                                    var28 = enumParam401;
                                case PreciousLoot(enumParam402):
                                    var28 = enumParam402;
                                case Meta(enumParam403):
                                    var28 = enumParam403;
                                case Perk(enumParam404):
                                    var28 = enumParam404;
                                case Skin(enumParam405):
                                    var28 = enumParam405;
                                case Head(enumParam406):
                                    var28 = enumParam406;
                                case Aspect(enumParam407):
                                    var28 = enumParam407;
                                case BossRushStatueUnlock(enumParam408):
                                    var28 = enumParam408;
                            }
                            item5._itemData = dataItem3.byId.get(var28);
                        }
                        var153 = (cast item5._itemData);
                    }
                    var var180: Float;
                    var180 = 24.0 * cast(var153.props.width, Float);
                    var var182: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var182 = null;
                    } else {
                        var item6: tool.InventItem;
                        item6 = this.item;
                        if (item6._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = item6.kind;
                            switch (kind5) {
                                case Weapon(enumParam409):
                                    var28 = enumParam409;
                                case Active(enumParam410):
                                    var28 = enumParam410;
                                case Talisman(enumParam411):
                                    var28 = enumParam411;
                                case BagItem(enumParam412):
                                    var28 = enumParam412;
                                case __D_Passive:
                                    var28 = null;
                                case Consumable(enumParam413):
                                    var28 = enumParam413;
                                case PreciousLoot(enumParam414):
                                    var28 = enumParam414;
                                case Meta(enumParam415):
                                    var28 = enumParam415;
                                case Perk(enumParam416):
                                    var28 = enumParam416;
                                case Skin(enumParam417):
                                    var28 = enumParam417;
                                case Head(enumParam418):
                                    var28 = enumParam418;
                                case Aspect(enumParam419):
                                    var28 = enumParam419;
                                case BossRushStatueUnlock(enumParam420):
                                    var28 = enumParam420;
                            }
                            item6._itemData = dataItem4.byId.get(var28);
                        }
                        var182 = (cast item6._itemData);
                    }
                    fx3.tornado(curX3, curY3, var180, 24.0 * cast(var182.props.height, Float), this.dx, 12075813, 8078903);
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var var216: Float = 0.06 * this.cd.baseFps;
            var var39: Bool;
            if (cd3.fastCheck.exists(-1935671296)) {
                var39 = true;
            } else {
                var var224: Float;
                cd3._setF(-1935671296, var216, false);
                var39 = false;
            }
            var var42: Bool;
            if (!var39) {
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var var249: Int;
                var249 = Std.int(this.curX / 24.0);
                var var256: Int;
                var256 = Std.int((this.curY - 5.0) / 24.0) - 2;
                var42 = map2.getGroundY(var249, var256) - var256 <= 4;
            } else {
                var42 = false;
            }
            if (var42) {
                if (this.sharknado) {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 3594456, 3279611);
                } else {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 14179133, 10377799);
                }
            }
            var var348: Bool;
            if (this.sharknado && !this.cd.fastCheck.exists(-1933574144)) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                var var320: Float;
                var320 = 0.7 * this.cd.baseFps;
                var var45: Bool;
                if (cd4.fastCheck.exists(-1931476992)) {
                    var45 = true;
                } else {
                    var var328: Float;
                    cd4._setF(-1931476992, var320, false);
                    var45 = false;
                }
                var348 = !var45;
            } else {
                var348 = false;
            }
            if (var348) {
                var hero: en.Hero;
                hero = (cast this.owner : en.Hero);
                var sharkW: tool.Cooldown.Weapon;
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var i: Int;
                    i = 0;
                    var var370: Int;
                    var370 = Std.int((1.0 - (1.0 - this.cd._getRatio(241172480))) * cast((cast Data.truelle.byId.get("SharkTornado") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0[1], Float)) + 1;
                    while (i < var370) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.area == null) {
            var var4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            var var10: String;
            if (this.item == null) {
                var4 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam84):
                            var10 = enumParam84;
                        case Active(enumParam85):
                            var10 = enumParam85;
                        case Talisman(enumParam86):
                            var10 = enumParam86;
                        case BagItem(enumParam87):
                            var10 = enumParam87;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam88):
                            var10 = enumParam88;
                        case PreciousLoot(enumParam89):
                            var10 = enumParam89;
                        case Meta(enumParam90):
                            var10 = enumParam90;
                        case Perk(enumParam91):
                            var10 = enumParam91;
                        case Skin(enumParam92):
                            var10 = enumParam92;
                        case Head(enumParam93):
                            var10 = enumParam93;
                        case Aspect(enumParam94):
                            var10 = enumParam94;
                        case BossRushStatueUnlock(enumParam95):
                            var10 = enumParam95;
                    }
                    item3._itemData = dataItem.byId.get(var10);
                }
                var4 = (cast item3._itemData);
            }
            var var49: Float = cast(var4.props.width, Float) * 24.0;
            var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var17 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam96):
                            var10 = enumParam96;
                        case Active(enumParam97):
                            var10 = enumParam97;
                        case Talisman(enumParam98):
                            var10 = enumParam98;
                        case BagItem(enumParam99):
                            var10 = enumParam99;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam100):
                            var10 = enumParam100;
                        case PreciousLoot(enumParam101):
                            var10 = enumParam101;
                        case Meta(enumParam102):
                            var10 = enumParam102;
                        case Perk(enumParam103):
                            var10 = enumParam103;
                        case Skin(enumParam104):
                            var10 = enumParam104;
                        case Head(enumParam105):
                            var10 = enumParam105;
                        case Aspect(enumParam106):
                            var10 = enumParam106;
                        case BossRushStatueUnlock(enumParam107):
                            var10 = enumParam107;
                    }
                    item4._itemData = dataItem2.byId.get(var10);
                }
                var17 = (cast item4._itemData);
            }
            this.area = new tool.Area(var49, cast(var17.props.height, Float) * 24.0);
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            var sfx: Event = audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_tornado.wav", hxd.res.Sound) : hxd.res.Sound), this.curX, this.curY, 0.4, null, null);
            sfx.holdWhile(() -> !this.destroyed, true, 0.2, this.updateSoundPosition);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        var var101: Float = Std.int(this.curX / 24.0);
        var var107: Float = Std.int((this.curY - 5.0) / 24.0) - 2;
        var var109: Float = owner2.cx + owner2.xr;
        var var115: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei;
        var var117: Float = var101 + 0.5;
        var rpY = var107 + 0.5;
        var var124: Float = Math.sqrt((var109 - var117) * (var109 - var117) + (var115 - rpY) * (var115 - rpY));
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var19 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var25: String;
                switch (kind2) {
                    case Weapon(enumParam3504):
                        var25 = enumParam3504;
                    case Active(enumParam3505):
                        var25 = enumParam3505;
                    case Talisman(enumParam3506):
                        var25 = enumParam3506;
                    case BagItem(enumParam3507):
                        var25 = enumParam3507;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam3508):
                        var25 = enumParam3508;
                    case PreciousLoot(enumParam3509):
                        var25 = enumParam3509;
                    case Meta(enumParam3510):
                        var25 = enumParam3510;
                    case Perk(enumParam3511):
                        var25 = enumParam3511;
                    case Skin(enumParam3512):
                        var25 = enumParam3512;
                    case Head(enumParam3513):
                        var25 = enumParam3513;
                    case Aspect(enumParam3514):
                        var25 = enumParam3514;
                    case BossRushStatueUnlock(enumParam3515):
                        var25 = enumParam3515;
                }
                item3._itemData = dataItem.byId.get(var25);
            }
            var19 = (cast item3._itemData);
        }
        if (cast(var19.props.width, Float) * 0.5 >= var124) {
            (cast this.owner : en.Hero).pushScarf(Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        }
        var map2: LevelMap = this.owner._level.map;
        var var158: Int = Std.int(this.curX / 24.0);
        var var165: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
        var var35: Bool = (var158 >= 0 && var158 < map2.wid && var165 >= 0 && var165 < map2.hei ? map2.collisions[var158 + var165 * map2.wid] & 1 != 0 : true);
        if (!var35) {
            this.onGround = false;
        }
        if (!this.onGround) {
            this.curY += 10.0;
            var map3: LevelMap = this.owner._level.map;
            var var187: Int = Std.int(this.curX / 24.0);
            var var192: Int = Std.int((this.curY - 5.0) / 24.0);
            if (map3.hasColl(var187, var192)) {
                this.onGround = true;
                var var217: Int;
                var217 = Std.int((this.curY - 5.0) / 24.0) * 24 - 1;
                this.curY = var217;
            }
        }
        if (this.onGround) {
            var var47: Bool;
            if (this.dir == 1) {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var var228: Int;
                var228 = Std.int(this.curX / 24.0);
                var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var46 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item4.kind;
                        var var25: String;
                        switch (kind3) {
                            case Weapon(enumParam3516):
                                var25 = enumParam3516;
                            case Active(enumParam3517):
                                var25 = enumParam3517;
                            case Talisman(enumParam3518):
                                var25 = enumParam3518;
                            case BagItem(enumParam3519):
                                var25 = enumParam3519;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam3520):
                                var25 = enumParam3520;
                            case PreciousLoot(enumParam3521):
                                var25 = enumParam3521;
                            case Meta(enumParam3522):
                                var25 = enumParam3522;
                            case Perk(enumParam3523):
                                var25 = enumParam3523;
                            case Skin(enumParam3524):
                                var25 = enumParam3524;
                            case Head(enumParam3525):
                                var25 = enumParam3525;
                            case Aspect(enumParam3526):
                                var25 = enumParam3526;
                            case BossRushStatueUnlock(enumParam3527):
                                var25 = enumParam3527;
                        }
                        item4._itemData = dataItem2.byId.get(var25);
                    }
                    var46 = (cast item4._itemData);
                }
                var var258: Int;
                var258 = var228 + Std.int(cast(var46.props.width, Float) * 0.5);
                var var266: Int;
                var266 = Std.int((this.curY - 5.0) / 24.0) + -1;
                var47 = map4.hasColl(var258, var266);
            } else {
                var47 = false;
            }
            if (var47) {
                this.dir = -1;
            } else {
                var var49: Bool;
                if (this.dir == -1) {
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var var291: Int;
                    var291 = Std.int(this.curX / 24.0);
                    var var293: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var293 = null;
                    } else {
                        var item5: tool.InventItem;
                        item5 = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item5.kind;
                            var var25: String;
                            switch (kind4) {
                                case Weapon(enumParam3528):
                                    var25 = enumParam3528;
                                case Active(enumParam3529):
                                    var25 = enumParam3529;
                                case Talisman(enumParam3530):
                                    var25 = enumParam3530;
                                case BagItem(enumParam3531):
                                    var25 = enumParam3531;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3532):
                                    var25 = enumParam3532;
                                case PreciousLoot(enumParam3533):
                                    var25 = enumParam3533;
                                case Meta(enumParam3534):
                                    var25 = enumParam3534;
                                case Perk(enumParam3535):
                                    var25 = enumParam3535;
                                case Skin(enumParam3536):
                                    var25 = enumParam3536;
                                case Head(enumParam3537):
                                    var25 = enumParam3537;
                                case Aspect(enumParam3538):
                                    var25 = enumParam3538;
                                case BossRushStatueUnlock(enumParam3539):
                                    var25 = enumParam3539;
                            }
                            item5._itemData = dataItem3.byId.get(var25);
                        }
                        var293 = (cast item5._itemData);
                    }
                    var var322: Int;
                    var322 = var291 - Std.int(cast(var293.props.width, Float) * 0.5);
                    var var330: Int;
                    var330 = Std.int((this.curY - 5.0) / 24.0) + -1;
                    var49 = map5.hasColl(var322, var330);
                } else {
                    var49 = false;
                }
                if (var49) {
                    this.dir = 1;
                }
            }
            {
                var var410: Bool;
                if (this.dir == 1) {
                    var map6: LevelMap;
                    map6 = this.owner._level.map;
                    var var356: Int;
                    var356 = Std.int(this.curX / 24.0);
                    var var358: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var358 = null;
                    } else {
                        var item6: tool.InventItem;
                        item6 = this.item;
                        if (item6._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = item6.kind;
                            var var25: String;
                            switch (kind5) {
                                case Weapon(enumParam3540):
                                    var25 = enumParam3540;
                                case Active(enumParam3541):
                                    var25 = enumParam3541;
                                case Talisman(enumParam3542):
                                    var25 = enumParam3542;
                                case BagItem(enumParam3543):
                                    var25 = enumParam3543;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3544):
                                    var25 = enumParam3544;
                                case PreciousLoot(enumParam3545):
                                    var25 = enumParam3545;
                                case Meta(enumParam3546):
                                    var25 = enumParam3546;
                                case Perk(enumParam3547):
                                    var25 = enumParam3547;
                                case Skin(enumParam3548):
                                    var25 = enumParam3548;
                                case Head(enumParam3549):
                                    var25 = enumParam3549;
                                case Aspect(enumParam3550):
                                    var25 = enumParam3550;
                                case BossRushStatueUnlock(enumParam3551):
                                    var25 = enumParam3551;
                            }
                            item6._itemData = dataItem4.byId.get(var25);
                        }
                        var358 = (cast item6._itemData);
                    }
                    var var387: Int;
                    var387 = var356 + Std.int(cast(var358.props.width, Float) * 0.5);
                    var var393: Int;
                    var393 = Std.int((this.curY - 5.0) / 24.0);
                    var410 = map6.hasColl(var387, var393);
                } else {
                    var410 = false;
                }
                if (var410) {
                    this.dir = -1;
                } else {
                    var var50: Bool;
                    if (this.dir == -1) {
                        var map7: LevelMap;
                        map7 = this.owner._level.map;
                        var var420: Int;
                        var420 = Std.int(this.curX / 24.0);
                        var var422: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var422 = null;
                        } else {
                            var item7: tool.InventItem;
                            item7 = this.item;
                            if (item7._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem5 = Data.item;
                                var kind6: tool.InventItemKind;
                                kind6 = item7.kind;
                                var var25: String;
                                switch (kind6) {
                                    case Weapon(enumParam3552):
                                        var25 = enumParam3552;
                                    case Active(enumParam3553):
                                        var25 = enumParam3553;
                                    case Talisman(enumParam3554):
                                        var25 = enumParam3554;
                                    case BagItem(enumParam3555):
                                        var25 = enumParam3555;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam3556):
                                        var25 = enumParam3556;
                                    case PreciousLoot(enumParam3557):
                                        var25 = enumParam3557;
                                    case Meta(enumParam3558):
                                        var25 = enumParam3558;
                                    case Perk(enumParam3559):
                                        var25 = enumParam3559;
                                    case Skin(enumParam3560):
                                        var25 = enumParam3560;
                                    case Head(enumParam3561):
                                        var25 = enumParam3561;
                                    case Aspect(enumParam3562):
                                        var25 = enumParam3562;
                                    case BossRushStatueUnlock(enumParam3563):
                                        var25 = enumParam3563;
                                }
                                item7._itemData = dataItem5.byId.get(var25);
                            }
                            var422 = (cast item7._itemData);
                        }
                        var var451: Int;
                        var451 = var420 - Std.int(cast(var422.props.width, Float) * 0.5);
                        var var457: Int;
                        var457 = Std.int((this.curY - 5.0) / 24.0);
                        var50 = map7.hasColl(var451, var457);
                    } else {
                        var50 = false;
                    }
                    if (var50) {
                        this.dir = 1;
                    }
                }
            }
            var var511: Bool;
            if (this.dir == 1) {
                var map8: LevelMap;
                map8 = this.owner._level.map;
                var var485: Int;
                var485 = Std.int(this.curX / 24.0) + this.dir;
                var var493: Int;
                var493 = Std.int((this.curY - 5.0) / 24.0) + 1;
                var511 = !(map8.hasColl(var485, var493));
            } else {
                var511 = false;
            }
            if (var511) {
                this.dir = -1;
            }
            if (this.dir == -1) {
                var map9: LevelMap;
                map9 = this.owner._level.map;
                var var523: Int;
                var523 = Std.int(this.curX / 24.0) + this.dir;
                var var531: Int;
                var531 = Std.int((this.curY - 5.0) / 24.0) + 1;
                var511 = !(map9.hasColl(var523, var531));
            } else {
                var511 = false;
            }
            if (var511) {
                this.dir = 1;
            }
            this.dx += this.dir * this.speed;
            this.curX += this.dx;
            var rpSelf = this;
            var dx2: Float = rpSelf.dx;
            var var562: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var562 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = item8.kind;
                    var var25: String;
                    switch (kind7) {
                        case Weapon(enumParam3564):
                            var25 = enumParam3564;
                        case Active(enumParam3565):
                            var25 = enumParam3565;
                        case Talisman(enumParam3566):
                            var25 = enumParam3566;
                        case BagItem(enumParam3567):
                            var25 = enumParam3567;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam3568):
                            var25 = enumParam3568;
                        case PreciousLoot(enumParam3569):
                            var25 = enumParam3569;
                        case Meta(enumParam3570):
                            var25 = enumParam3570;
                        case Perk(enumParam3571):
                            var25 = enumParam3571;
                        case Skin(enumParam3572):
                            var25 = enumParam3572;
                        case Head(enumParam3573):
                            var25 = enumParam3573;
                        case Aspect(enumParam3574):
                            var25 = enumParam3574;
                        case BossRushStatueUnlock(enumParam3575):
                            var25 = enumParam3575;
                    }
                    item8._itemData = dataItem6.byId.get(var25);
                }
                var562 = (cast item8._itemData);
            }
            rpSelf.dx = dx2 * cast(var562.props.frict, Float);
            this.area.setAbsolutePos(this.curX, this.curY - this.area.heiPx * 0.5);
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var area2: tool.Area;
            area2 = this.area;
            var var607: Bool;
            if (e.life <= 0 || e.destroyed) {
                var607 = false;
            } else {
                if (e.useRectHitbox) {
                    if (area2.isCircle) {
                        var rpHit0Var17: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var17 = area2.x;
                        } else {
                            var rpHit0Relativeto2: Entity;
                            rpHit0Relativeto2 = area2.relativeTo;
                            rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var22: Bool;
                        if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var rpHit0Var64: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var64 = area2.x;
                            } else {
                                var rpHit0Relativeto3: Entity;
                                rpHit0Relativeto3 = area2.relativeTo;
                                rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            rpHit0Var22 = rpHit0Var64 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var22 = false;
                        }
                        var rpHit0Var26: Bool;
                        if (rpHit0Var22) {
                            var rpHit0Var95: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var95 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto4: Entity;
                                    rpHit0Relativeto4 = area2.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto5: Entity;
                                    rpHit0Relativeto5 = area2.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area2.y;
                                }
                            }
                            rpHit0Var26 = rpHit0Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var26 = false;
                        }
                        if (rpHit0Var26) {
                            var rpHit0Var153: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var153 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto6: Entity;
                                    rpHit0Relativeto6 = area2.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto7: Entity;
                                    rpHit0Relativeto7 = area2.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area2.y;
                                }
                            }
                            var607 = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var607 = false;
                        }
                    } else {
                        var rpHit0Var215: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var215 = area2.x;
                        } else {
                            var rpHit0Relativeto8: Entity;
                            rpHit0Relativeto8 = area2.relativeTo;
                            rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var266: Bool;
                        if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx * 0.5) {
                            var rpHit0Var241: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var241 = area2.x;
                            } else {
                                var rpHit0Relativeto9: Entity;
                                rpHit0Relativeto9 = area2.relativeTo;
                                rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            rpHit0Var266 = rpHit0Var241 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx * 0.5;
                        } else {
                            rpHit0Var266 = false;
                        }
                        var rpHit0Var321: Bool;
                        if (rpHit0Var266) {
                            var rpHit0Var268: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var268 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto10: Entity;
                                    rpHit0Relativeto10 = area2.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto11: Entity;
                                    rpHit0Relativeto11 = area2.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area2.y;
                                }
                            }
                            rpHit0Var321 = rpHit0Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            rpHit0Var321 = false;
                        }
                        if (rpHit0Var321) {
                            var rpHit0Var323: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var323 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto12: Entity;
                                    rpHit0Relativeto12 = area2.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto13: Entity;
                                    rpHit0Relativeto13 = area2.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area2.y;
                                }
                            }
                            var607 = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var607 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var rpHit0Var16: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var16 = area2.x;
                        } else {
                            var rpHit0Relativeto14: Entity;
                            rpHit0Relativeto14 = area2.relativeTo;
                            rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var396: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var396 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var rpHit0Relativeto15: Entity;
                                rpHit0Relativeto15 = area2.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var rpHit0Relativeto16: Entity;
                                rpHit0Relativeto16 = area2.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area2.y;
                            }
                        }
                        var rpHit0Var438: Float;
                        rpHit0Var438 = (e.cx + e.xr) * 24.0;
                        var rpHit0Var448: Float;
                        rpHit0Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var607 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var rpHit0Var476: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var476 = area2.x;
                        } else {
                            var rpHit0Relativeto17: Entity;
                            rpHit0Relativeto17 = area2.relativeTo;
                            rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var534: Bool;
                        if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - area2.widPx * 0.5 - e.radius * 0.75) {
                            var rpHit0Var506: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var506 = area2.x;
                            } else {
                                var rpHit0Relativeto18: Entity;
                                rpHit0Relativeto18 = area2.relativeTo;
                                rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            rpHit0Var534 = (e.cx + e.xr) * 24.0 < rpHit0Var506 + area2.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            rpHit0Var534 = false;
                        }
                        var rpHit0Var592: Bool;
                        if (rpHit0Var534) {
                            var rpHit0Var537: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var537 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto19: Entity;
                                    rpHit0Relativeto19 = area2.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto20: Entity;
                                    rpHit0Relativeto20 = area2.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area2.y;
                                }
                            }
                            rpHit0Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit0Var537 - area2.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            rpHit0Var592 = false;
                        }
                        if (rpHit0Var592) {
                            var rpHit0Var595: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var595 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto21: Entity;
                                    rpHit0Relativeto21 = area2.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto22: Entity;
                                    rpHit0Relativeto22 = area2.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area2.y;
                                }
                            }
                            var607 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + area2.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            var607 = false;
                        }
                    }
                }
            }
            if (var607 && Std.is(e, en.bu.Shark) && (cast e : en.bu.Shark).sharknadoed == false) {
                this.sharknado = true;
                var hero: en.Hero;
                hero = (cast this.owner : en.Hero);
                var var1230: en.bu.Shark;
                var1230 = (cast e : en.bu.Shark);
                var1230.sharknadoed = true;
                var sharkW: tool.Cooldown.Weapon;
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var cd2 = this.cd;
                    cd2._setF(-1933574144, 0.8 * this.cd.baseFps, false);
                    var i: Int;
                    i = 0;
                    var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataTruelle = Data.truelle;
                    var get3: Dynamic;
                    get3 = dataTruelle.byId.get("SharkTornado");
                    var var72: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                    var72 = get3;
                    var dyn: Dynamic;
                    dyn = var72.value0[0];
                    var var1265: Int;
                    var1265 = cast(dyn, Int);
                    while (i < var1265) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var1271: Float = this.tickRate * this.cd.baseFps;
        var var1275: Bool;
        if (cd4.fastCheck.exists(1463812096)) {
            var1275 = true;
        } else {
            cd4._setF(1463812096, var1271, false);
            var1275 = false;
        }
        if (!var1275) {
            var owner5: Entity = this.owner;
            var e1: tool.Team.TeamIterator;
            if (owner5._team == null) {
                e1 = null;
            } else {
                var var1301: tool.Team;
                var1301 = owner5._team;
                e1 = var1301.opponentsIterator.reset(var1301);
            }
            while (e1.hasNext()) {
                var e3: Entity;
                e3 = e1.next();
                var var1311: Bool;
                if (e3.canBeHitBy(this.owner)) {
                    var area3: tool.Area;
                    area3 = this.area;
                    if (e3.life <= 0 || e3.destroyed) {
                        var1311 = false;
                    } else {
                        if (e3.useRectHitbox) {
                            if (area3.isCircle) {
                                var rpHit1Var17: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var17 = area3.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = area3.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (e3.cx + e3.xr) * 24.0 - e3.radius - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var64 = area3.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = area3.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (e3.cx + e3.xr) * 24.0 + e3.radius + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var95 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + area3.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 - e3.hei * 0.5 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var153 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var1311 = rpHit1Var153 < (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 + e3.hei * 0.5 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1311 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var215 = area3.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = area3.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (e3.cx + e3.xr) * 24.0 - e3.radius - area3.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var241 = area3.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = area3.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (e3.cx + e3.xr) * 24.0 + e3.radius + area3.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var268 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + area3.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 - e3.hei * 0.5 - area3.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var323 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var1311 = rpHit1Var323 < (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 + e3.hei * 0.5 + area3.heiPx * 0.5;
                                } else {
                                    var1311 = false;
                                }
                            }
                        } else {
                            if (area3.isCircle) {
                                var rpHit1Var16: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var16 = area3.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = area3.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var396 = area3.y;
                                } else {
                                    if (area3.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + area3.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (e3.cx + e3.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5;
                                var1311 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area3.widPx / 24.0 * 24.0 * 0.5 + e3.radius) * (area3.widPx / 24.0 * 24.0 * 0.5 + e3.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var476 = area3.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = area3.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((e3.cx + e3.xr) * 24.0 >= rpHit1Var476 - area3.widPx * 0.5 - e3.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var506 = area3.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = area3.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (e3.cx + e3.xr) * 24.0 < rpHit1Var506 + area3.widPx * 0.5 + e3.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var537 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + area3.y;
                                        }
                                    }
                                    rpHit1Var592 = (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 >= rpHit1Var537 - area3.heiPx * 0.5 - e3.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var595 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var1311 = (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 < rpHit1Var595 + area3.heiPx * 0.5 + e3.radius * 0.75;
                                } else {
                                    var1311 = false;
                                }
                            }
                        }
                    }
                } else {
                    var1311 = false;
                }
                var var50: Bool;
                if (var1311) {
                    var var1941: Int;
                    var1941 = Std.int(this.curX / 24.0);
                    var50 = e3.sightCheckCase(var1941, Std.int((this.curY - 5.0) / 24.0) - 2, (null:Null<Int>));
                } else {
                    var50 = false;
                }
                if (var50) {
                    var owner6: Entity;
                    owner6 = this.owner;
                    var item9: tool.InventItem;
                    item9 = this.item;
                    var var1953: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var1953 = null;
                    } else {
                        var item10: tool.InventItem;
                        item10 = this.item;
                        if (item10._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem7 = Data.item;
                            var kind8: tool.InventItemKind;
                            kind8 = item10.kind;
                            var var25: String;
                            switch (kind8) {
                                case Weapon(enumParam3576):
                                    var25 = enumParam3576;
                                case Active(enumParam3577):
                                    var25 = enumParam3577;
                                case Talisman(enumParam3578):
                                    var25 = enumParam3578;
                                case BagItem(enumParam3579):
                                    var25 = enumParam3579;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3580):
                                    var25 = enumParam3580;
                                case PreciousLoot(enumParam3581):
                                    var25 = enumParam3581;
                                case Meta(enumParam3582):
                                    var25 = enumParam3582;
                                case Perk(enumParam3583):
                                    var25 = enumParam3583;
                                case Skin(enumParam3584):
                                    var25 = enumParam3584;
                                case Head(enumParam3585):
                                    var25 = enumParam3585;
                                case Aspect(enumParam3586):
                                    var25 = enumParam3586;
                                case BossRushStatueUnlock(enumParam3587):
                                    var25 = enumParam3587;
                            }
                            item10._itemData = dataItem7.byId.get(var25);
                        }
                        var1953 = (cast item10._itemData);
                    }
                    var propsDps: Dynamic;
                    propsDps = var1953.props.dps;
                    var var1979: Float;
                    var var2D: libs.Rand = null;
                    var var3D: Bool = false;
                    if (propsDps == null) {
                        var1979 = 0.0;
                    } else {
                        var typeof2D: Type.ValueType = Type.typeof(propsDps);
                        switch (typeof2D) {
                            case TInt, TFloat:
                                var1979 = cast(propsDps, Float);
                            case TBool:
                                var1979 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var var15D: Array<Float>;
                                var15D = propsDps;
                                if (var15D.length == 1) {
                                    if (var3D || Cdb.NO_RANDOM) {
                                        var1979 = var15D[0];
                                    } else {
                                        var var41D: Float = var15D[0];
                                        var var19D: Float;
                                        if (var2D == null) {
                                            var19D = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var51D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                            var2D.seed = var51D;
                                            var19D = 0.9 + ((Std.int(var51D) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var63D: Float = var41D * var19D;
                                        var1979 = (Type.typeof(var15D[0]) == Type.ValueType.TInt ? Std.int((var63D > 0.0 ? var63D + 0.5 : (var63D < 0.0 ? var63D - 0.5 : 0.0))) : var63D);
                                    }
                                } else {
                                    if (var3D) {
                                        var1979 = (var15D[0] + var15D[1]) * 0.5;
                                    } else {
                                        if (var2D == null) {
                                            var var94D: Float = var15D[0];
                                            var var100D: Float = var15D[1];
                                            var1979 = var94D + Math.random() * (var100D - var94D);
                                        } else {
                                            var var110D: Float = var15D[0];
                                            var var118D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                            var2D.seed = var118D;
                                            var1979 = var110D + ((Std.int(var118D) & 1073741823) : Int) % 10007 / 10007.0 * (var15D[1] - var110D);
                                        }
                                    }
                                }
                            case TClass(String):
                                var1979 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                            default:
                                var1979 = 0.0;
                        }
                    }
                    var var93: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var93 = null;
                    } else {
                        var item11: tool.InventItem;
                        item11 = this.item;
                        if (item11._itemData == null) {
                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem8 = Data.item;
                            var kind9: tool.InventItemKind;
                            kind9 = item11.kind;
                            var var25: String;
                            switch (kind9) {
                                case Weapon(enumParam3588):
                                    var25 = enumParam3588;
                                case Active(enumParam3589):
                                    var25 = enumParam3589;
                                case Talisman(enumParam3590):
                                    var25 = enumParam3590;
                                case BagItem(enumParam3591):
                                    var25 = enumParam3591;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam3592):
                                    var25 = enumParam3592;
                                case PreciousLoot(enumParam3593):
                                    var25 = enumParam3593;
                                case Meta(enumParam3594):
                                    var25 = enumParam3594;
                                case Perk(enumParam3595):
                                    var25 = enumParam3595;
                                case Skin(enumParam3596):
                                    var25 = enumParam3596;
                                case Head(enumParam3597):
                                    var25 = enumParam3597;
                                case Aspect(enumParam3598):
                                    var25 = enumParam3598;
                                case BossRushStatueUnlock(enumParam3599):
                                    var25 = enumParam3599;
                            }
                            item11._itemData = dataItem8.byId.get(var25);
                        }
                        var93 = (cast item11._itemData);
                    }
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, var1979 * cast(var93.props.tick, Float));
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e3);
                    if (a.isSuccess()) {
                        this.dx *= 0.4;
                        var dir2: Int;
                        dir2 = this.dir;
                        var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var95 = null;
                        } else {
                            var item12: tool.InventItem;
                            item12 = this.item;
                            if (item12._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem9 = Data.item;
                                var kind10: tool.InventItemKind;
                                kind10 = item12.kind;
                                var var25: String;
                                switch (kind10) {
                                    case Weapon(enumParam3600):
                                        var25 = enumParam3600;
                                    case Active(enumParam3601):
                                        var25 = enumParam3601;
                                    case Talisman(enumParam3602):
                                        var25 = enumParam3602;
                                    case BagItem(enumParam3603):
                                        var25 = enumParam3603;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam3604):
                                        var25 = enumParam3604;
                                    case PreciousLoot(enumParam3605):
                                        var25 = enumParam3605;
                                    case Meta(enumParam3606):
                                        var25 = enumParam3606;
                                    case Perk(enumParam3607):
                                        var25 = enumParam3607;
                                    case Skin(enumParam3608):
                                        var25 = enumParam3608;
                                    case Head(enumParam3609):
                                        var25 = enumParam3609;
                                    case Aspect(enumParam3610):
                                        var25 = enumParam3610;
                                    case BossRushStatueUnlock(enumParam3611):
                                        var25 = enumParam3611;
                                }
                                item12._itemData = dataItem9.byId.get(var25);
                            }
                            var95 = (cast item12._itemData);
                        }
                        var var2163: Float;
                        var2163 = dir2;
                        var propsBump: Float;
                        propsBump = cast(var95.props.bump, Float);
                        e3.bump(var2163 * propsBump * (0.75 + Math.random() * 0.25), 0.0, null);
                    }
                }
            }
        }
        var cd5: tool.Cooldown = this.cd;
        var var2180: Float = this.tickRate * 2.0 * this.cd.baseFps;
        var var2184: Bool;
        if (cd5.fastCheck.exists(-1929379840)) {
            var2184 = true;
        } else {
            cd5._setF(-1929379840, var2180, false);
            var2184 = false;
        }
        if (!var2184) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var area4: tool.Area;
                area4 = this.area;
                var var2224: Bool;
                if (e.life <= 0 || e.destroyed) {
                    var2224 = false;
                } else {
                    if (e.useRectHitbox) {
                        if (area4.isCircle) {
                            var rpHit2Var17: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var17 = area4.x;
                            } else {
                                var rpHit2Relativeto2: Entity;
                                rpHit2Relativeto2 = area4.relativeTo;
                                rpHit2Var17 = (rpHit2Relativeto2.cx + rpHit2Relativeto2.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var22: Bool;
                            if (rpHit2Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit2Var64: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var64 = area4.x;
                                } else {
                                    var rpHit2Relativeto3: Entity;
                                    rpHit2Relativeto3 = area4.relativeTo;
                                    rpHit2Var64 = (rpHit2Relativeto3.cx + rpHit2Relativeto3.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                rpHit2Var22 = rpHit2Var64 < (e.cx + e.xr) * 24.0 + e.radius + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit2Var22 = false;
                            }
                            var rpHit2Var26: Bool;
                            if (rpHit2Var22) {
                                var rpHit2Var95: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var95 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto4: Entity;
                                        rpHit2Relativeto4 = area4.relativeTo;
                                        rpHit2Var95 = (rpHit2Relativeto4.cy + rpHit2Relativeto4.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto5: Entity;
                                        rpHit2Relativeto5 = area4.relativeTo;
                                        rpHit2Var95 = (rpHit2Relativeto5.cy + rpHit2Relativeto5.yr) * 24.0 - rpHit2Relativeto5.hei * 0.5 + area4.y;
                                    }
                                }
                                rpHit2Var26 = rpHit2Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit2Var26 = false;
                            }
                            if (rpHit2Var26) {
                                var rpHit2Var153: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var153 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto6: Entity;
                                        rpHit2Relativeto6 = area4.relativeTo;
                                        rpHit2Var153 = (rpHit2Relativeto6.cy + rpHit2Relativeto6.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto7: Entity;
                                        rpHit2Relativeto7 = area4.relativeTo;
                                        rpHit2Var153 = (rpHit2Relativeto7.cy + rpHit2Relativeto7.yr) * 24.0 - rpHit2Relativeto7.hei * 0.5 + area4.y;
                                    }
                                }
                                var2224 = rpHit2Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2224 = false;
                            }
                        } else {
                            var rpHit2Var215: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var215 = area4.x;
                            } else {
                                var rpHit2Relativeto8: Entity;
                                rpHit2Relativeto8 = area4.relativeTo;
                                rpHit2Var215 = (rpHit2Relativeto8.cx + rpHit2Relativeto8.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var266: Bool;
                            if (rpHit2Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area4.widPx * 0.5) {
                                var rpHit2Var241: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var241 = area4.x;
                                } else {
                                    var rpHit2Relativeto9: Entity;
                                    rpHit2Relativeto9 = area4.relativeTo;
                                    rpHit2Var241 = (rpHit2Relativeto9.cx + rpHit2Relativeto9.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                rpHit2Var266 = rpHit2Var241 < (e.cx + e.xr) * 24.0 + e.radius + area4.widPx * 0.5;
                            } else {
                                rpHit2Var266 = false;
                            }
                            var rpHit2Var321: Bool;
                            if (rpHit2Var266) {
                                var rpHit2Var268: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var268 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto10: Entity;
                                        rpHit2Relativeto10 = area4.relativeTo;
                                        rpHit2Var268 = (rpHit2Relativeto10.cy + rpHit2Relativeto10.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto11: Entity;
                                        rpHit2Relativeto11 = area4.relativeTo;
                                        rpHit2Var268 = (rpHit2Relativeto11.cy + rpHit2Relativeto11.yr) * 24.0 - rpHit2Relativeto11.hei * 0.5 + area4.y;
                                    }
                                }
                                rpHit2Var321 = rpHit2Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area4.heiPx * 0.5;
                            } else {
                                rpHit2Var321 = false;
                            }
                            if (rpHit2Var321) {
                                var rpHit2Var323: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var323 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto12: Entity;
                                        rpHit2Relativeto12 = area4.relativeTo;
                                        rpHit2Var323 = (rpHit2Relativeto12.cy + rpHit2Relativeto12.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto13: Entity;
                                        rpHit2Relativeto13 = area4.relativeTo;
                                        rpHit2Var323 = (rpHit2Relativeto13.cy + rpHit2Relativeto13.yr) * 24.0 - rpHit2Relativeto13.hei * 0.5 + area4.y;
                                    }
                                }
                                var2224 = rpHit2Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area4.heiPx * 0.5;
                            } else {
                                var2224 = false;
                            }
                        }
                    } else {
                        if (area4.isCircle) {
                            var rpHit2Var16: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var16 = area4.x;
                            } else {
                                var rpHit2Relativeto14: Entity;
                                rpHit2Relativeto14 = area4.relativeTo;
                                rpHit2Var16 = (rpHit2Relativeto14.cx + rpHit2Relativeto14.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var396: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var396 = area4.y;
                            } else {
                                if (area4.relativeTo.affects[0].length > 0) {
                                    var rpHit2Relativeto15: Entity;
                                    rpHit2Relativeto15 = area4.relativeTo;
                                    rpHit2Var396 = (rpHit2Relativeto15.cy + rpHit2Relativeto15.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                } else {
                                    var rpHit2Relativeto16: Entity;
                                    rpHit2Relativeto16 = area4.relativeTo;
                                    rpHit2Var396 = (rpHit2Relativeto16.cy + rpHit2Relativeto16.yr) * 24.0 - rpHit2Relativeto16.hei * 0.5 + area4.y;
                                }
                            }
                            var rpHit2Var438: Float;
                            rpHit2Var438 = (e.cx + e.xr) * 24.0;
                            var rpHit2Var448: Float;
                            rpHit2Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            var2224 = (rpHit2Var16 - rpHit2Var438) * (rpHit2Var16 - rpHit2Var438) + (rpHit2Var396 - rpHit2Var448) * (rpHit2Var396 - rpHit2Var448) <= (area4.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area4.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var rpHit2Var476: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var476 = area4.x;
                            } else {
                                var rpHit2Relativeto17: Entity;
                                rpHit2Relativeto17 = area4.relativeTo;
                                rpHit2Var476 = (rpHit2Relativeto17.cx + rpHit2Relativeto17.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var534: Bool;
                            if ((e.cx + e.xr) * 24.0 >= rpHit2Var476 - area4.widPx * 0.5 - e.radius * 0.75) {
                                var rpHit2Var506: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var506 = area4.x;
                                } else {
                                    var rpHit2Relativeto18: Entity;
                                    rpHit2Relativeto18 = area4.relativeTo;
                                    rpHit2Var506 = (rpHit2Relativeto18.cx + rpHit2Relativeto18.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                rpHit2Var534 = (e.cx + e.xr) * 24.0 < rpHit2Var506 + area4.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                rpHit2Var534 = false;
                            }
                            var rpHit2Var592: Bool;
                            if (rpHit2Var534) {
                                var rpHit2Var537: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var537 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto19: Entity;
                                        rpHit2Relativeto19 = area4.relativeTo;
                                        rpHit2Var537 = (rpHit2Relativeto19.cy + rpHit2Relativeto19.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto20: Entity;
                                        rpHit2Relativeto20 = area4.relativeTo;
                                        rpHit2Var537 = (rpHit2Relativeto20.cy + rpHit2Relativeto20.yr) * 24.0 - rpHit2Relativeto20.hei * 0.5 + area4.y;
                                    }
                                }
                                rpHit2Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit2Var537 - area4.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                rpHit2Var592 = false;
                            }
                            if (rpHit2Var592) {
                                var rpHit2Var595: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var595 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto21: Entity;
                                        rpHit2Relativeto21 = area4.relativeTo;
                                        rpHit2Var595 = (rpHit2Relativeto21.cy + rpHit2Relativeto21.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto22: Entity;
                                        rpHit2Relativeto22 = area4.relativeTo;
                                        rpHit2Var595 = (rpHit2Relativeto22.cy + rpHit2Relativeto22.yr) * 24.0 - rpHit2Relativeto22.hei * 0.5 + area4.y;
                                    }
                                }
                                var2224 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit2Var595 + area4.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                var2224 = false;
                            }
                        }
                    }
                }
                if (var2224 && this.owner.isOpponent(e)) {
                    e.block(true);
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var area5: tool.Area;
                area5 = this.area;
                var var2867: Bool;
                if (e2.life <= 0 || e2.destroyed) {
                    var2867 = false;
                } else {
                    if (e2.useRectHitbox) {
                        if (area5.isCircle) {
                            var rpHit3Var17: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var17 = area5.x;
                            } else {
                                var rpHit3Relativeto2: Entity;
                                rpHit3Relativeto2 = area5.relativeTo;
                                rpHit3Var17 = (rpHit3Relativeto2.cx + rpHit3Relativeto2.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var22: Bool;
                            if (rpHit3Var17 >= (e2.cx + e2.xr) * 24.0 - e2.radius - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit3Var64: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var64 = area5.x;
                                } else {
                                    var rpHit3Relativeto3: Entity;
                                    rpHit3Relativeto3 = area5.relativeTo;
                                    rpHit3Var64 = (rpHit3Relativeto3.cx + rpHit3Relativeto3.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                rpHit3Var22 = rpHit3Var64 < (e2.cx + e2.xr) * 24.0 + e2.radius + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit3Var22 = false;
                            }
                            var rpHit3Var26: Bool;
                            if (rpHit3Var22) {
                                var rpHit3Var95: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var95 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto4: Entity;
                                        rpHit3Relativeto4 = area5.relativeTo;
                                        rpHit3Var95 = (rpHit3Relativeto4.cy + rpHit3Relativeto4.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto5: Entity;
                                        rpHit3Relativeto5 = area5.relativeTo;
                                        rpHit3Var95 = (rpHit3Relativeto5.cy + rpHit3Relativeto5.yr) * 24.0 - rpHit3Relativeto5.hei * 0.5 + area5.y;
                                    }
                                }
                                rpHit3Var26 = rpHit3Var95 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit3Var26 = false;
                            }
                            if (rpHit3Var26) {
                                var rpHit3Var153: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var153 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto6: Entity;
                                        rpHit3Relativeto6 = area5.relativeTo;
                                        rpHit3Var153 = (rpHit3Relativeto6.cy + rpHit3Relativeto6.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto7: Entity;
                                        rpHit3Relativeto7 = area5.relativeTo;
                                        rpHit3Var153 = (rpHit3Relativeto7.cy + rpHit3Relativeto7.yr) * 24.0 - rpHit3Relativeto7.hei * 0.5 + area5.y;
                                    }
                                }
                                var2867 = rpHit3Var153 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2867 = false;
                            }
                        } else {
                            var rpHit3Var215: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var215 = area5.x;
                            } else {
                                var rpHit3Relativeto8: Entity;
                                rpHit3Relativeto8 = area5.relativeTo;
                                rpHit3Var215 = (rpHit3Relativeto8.cx + rpHit3Relativeto8.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var266: Bool;
                            if (rpHit3Var215 >= (e2.cx + e2.xr) * 24.0 - e2.radius - area5.widPx * 0.5) {
                                var rpHit3Var241: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var241 = area5.x;
                                } else {
                                    var rpHit3Relativeto9: Entity;
                                    rpHit3Relativeto9 = area5.relativeTo;
                                    rpHit3Var241 = (rpHit3Relativeto9.cx + rpHit3Relativeto9.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                rpHit3Var266 = rpHit3Var241 < (e2.cx + e2.xr) * 24.0 + e2.radius + area5.widPx * 0.5;
                            } else {
                                rpHit3Var266 = false;
                            }
                            var rpHit3Var321: Bool;
                            if (rpHit3Var266) {
                                var rpHit3Var268: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var268 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto10: Entity;
                                        rpHit3Relativeto10 = area5.relativeTo;
                                        rpHit3Var268 = (rpHit3Relativeto10.cy + rpHit3Relativeto10.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto11: Entity;
                                        rpHit3Relativeto11 = area5.relativeTo;
                                        rpHit3Var268 = (rpHit3Relativeto11.cy + rpHit3Relativeto11.yr) * 24.0 - rpHit3Relativeto11.hei * 0.5 + area5.y;
                                    }
                                }
                                rpHit3Var321 = rpHit3Var268 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - area5.heiPx * 0.5;
                            } else {
                                rpHit3Var321 = false;
                            }
                            if (rpHit3Var321) {
                                var rpHit3Var323: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var323 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto12: Entity;
                                        rpHit3Relativeto12 = area5.relativeTo;
                                        rpHit3Var323 = (rpHit3Relativeto12.cy + rpHit3Relativeto12.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto13: Entity;
                                        rpHit3Relativeto13 = area5.relativeTo;
                                        rpHit3Var323 = (rpHit3Relativeto13.cy + rpHit3Relativeto13.yr) * 24.0 - rpHit3Relativeto13.hei * 0.5 + area5.y;
                                    }
                                }
                                var2867 = rpHit3Var323 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + area5.heiPx * 0.5;
                            } else {
                                var2867 = false;
                            }
                        }
                    } else {
                        if (area5.isCircle) {
                            var rpHit3Var16: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var16 = area5.x;
                            } else {
                                var rpHit3Relativeto14: Entity;
                                rpHit3Relativeto14 = area5.relativeTo;
                                rpHit3Var16 = (rpHit3Relativeto14.cx + rpHit3Relativeto14.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var396: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var396 = area5.y;
                            } else {
                                if (area5.relativeTo.affects[0].length > 0) {
                                    var rpHit3Relativeto15: Entity;
                                    rpHit3Relativeto15 = area5.relativeTo;
                                    rpHit3Var396 = (rpHit3Relativeto15.cy + rpHit3Relativeto15.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                } else {
                                    var rpHit3Relativeto16: Entity;
                                    rpHit3Relativeto16 = area5.relativeTo;
                                    rpHit3Var396 = (rpHit3Relativeto16.cy + rpHit3Relativeto16.yr) * 24.0 - rpHit3Relativeto16.hei * 0.5 + area5.y;
                                }
                            }
                            var rpHit3Var438: Float;
                            rpHit3Var438 = (e2.cx + e2.xr) * 24.0;
                            var rpHit3Var448: Float;
                            rpHit3Var448 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                            var2867 = (rpHit3Var16 - rpHit3Var438) * (rpHit3Var16 - rpHit3Var438) + (rpHit3Var396 - rpHit3Var448) * (rpHit3Var396 - rpHit3Var448) <= (area5.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (area5.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                        } else {
                            var rpHit3Var476: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var476 = area5.x;
                            } else {
                                var rpHit3Relativeto17: Entity;
                                rpHit3Relativeto17 = area5.relativeTo;
                                rpHit3Var476 = (rpHit3Relativeto17.cx + rpHit3Relativeto17.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var534: Bool;
                            if ((e2.cx + e2.xr) * 24.0 >= rpHit3Var476 - area5.widPx * 0.5 - e2.radius * 0.75) {
                                var rpHit3Var506: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var506 = area5.x;
                                } else {
                                    var rpHit3Relativeto18: Entity;
                                    rpHit3Relativeto18 = area5.relativeTo;
                                    rpHit3Var506 = (rpHit3Relativeto18.cx + rpHit3Relativeto18.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                rpHit3Var534 = (e2.cx + e2.xr) * 24.0 < rpHit3Var506 + area5.widPx * 0.5 + e2.radius * 0.75;
                            } else {
                                rpHit3Var534 = false;
                            }
                            var rpHit3Var592: Bool;
                            if (rpHit3Var534) {
                                var rpHit3Var537: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var537 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto19: Entity;
                                        rpHit3Relativeto19 = area5.relativeTo;
                                        rpHit3Var537 = (rpHit3Relativeto19.cy + rpHit3Relativeto19.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto20: Entity;
                                        rpHit3Relativeto20 = area5.relativeTo;
                                        rpHit3Var537 = (rpHit3Relativeto20.cy + rpHit3Relativeto20.yr) * 24.0 - rpHit3Relativeto20.hei * 0.5 + area5.y;
                                    }
                                }
                                rpHit3Var592 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= rpHit3Var537 - area5.heiPx * 0.5 - e2.radius * 0.75;
                            } else {
                                rpHit3Var592 = false;
                            }
                            if (rpHit3Var592) {
                                var rpHit3Var595: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var595 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto21: Entity;
                                        rpHit3Relativeto21 = area5.relativeTo;
                                        rpHit3Var595 = (rpHit3Relativeto21.cy + rpHit3Relativeto21.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto22: Entity;
                                        rpHit3Relativeto22 = area5.relativeTo;
                                        rpHit3Var595 = (rpHit3Relativeto22.cy + rpHit3Relativeto22.yr) * 24.0 - rpHit3Relativeto22.hei * 0.5 + area5.y;
                                    }
                                }
                                var2867 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < rpHit3Var595 + area5.heiPx * 0.5 + e2.radius * 0.75;
                            } else {
                                var2867 = false;
                            }
                        }
                    }
                }
                if (var2867 && this.owner.isOpponent(e2)) {
                    e2.counter(this.item, this.tier, false);
                }
            }
        }
    }

    public function spawnShark(sharkW: tool.Cooldown.Weapon): en.bu.Shark {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(sharkW, null);
        var var12: String;
        var sharkWItem: tool.InventItem = sharkW.item;
        if (sharkWItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = sharkWItem.kind;
            switch (kind2) {
                case Weapon(enumParam84):
                    var12 = enumParam84;
                case Active(enumParam85):
                    var12 = enumParam85;
                case Talisman(enumParam86):
                    var12 = enumParam86;
                case BagItem(enumParam87):
                    var12 = enumParam87;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam88):
                    var12 = enumParam88;
                case PreciousLoot(enumParam89):
                    var12 = enumParam89;
                case Meta(enumParam90):
                    var12 = enumParam90;
                case Perk(enumParam91):
                    var12 = enumParam91;
                case Skin(enumParam92):
                    var12 = enumParam92;
                case Head(enumParam93):
                    var12 = enumParam93;
                case Aspect(enumParam94):
                    var12 = enumParam94;
                case BossRushStatueUnlock(enumParam95):
                    var12 = enumParam95;
            }
            sharkWItem._itemData = dataItem.byId.get(var12);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast sharkWItem._itemData);
        var sharknadoInf: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("SharkTornado");
        var owner2: Entity = this.owner;
        var var50: Float = -Math.PI / 3.0;
        var var56: Float = -Math.PI + Math.PI / 3.0;
        var var59: Float = var50 + Math.random() * (var56 - var50);
        var dyn: Float = cast(sharknadoInf.value1[0], Float);
        var dyn2: Float = cast(sharknadoInf.value1[1], Float);
        var b: en.bu.Shark = new en.bu.Shark(owner2, atk, var59, dyn + Math.random() * (dyn2 - dyn));
        b.init();
        b.sharknadoed = true;
        b.setPosPixel(this.curX + (-48.0 + Math.random() * 96.0), this.curY - (50.0 + Math.random() * 100.0));
        return b;
    }

    public override function getCLID(): Int {
        return pow.Tornado.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var dir2: Int = this.dir;
        if (dir2 >= 0 && dir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = dir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), dir2);
            @:privateAccess out4.pos += 4;
        }
        var dx2: Float = this.dx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), dx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var curX2: Float = this.curX;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), curX2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, curX2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var curY2: Float = this.curY;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), curY2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, curY2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var var116: Int = (this.onGround ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out8.b);
        var pos4: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos4 + 1;
        b4[pos4] = var116;
        var speed2: Float = this.speed;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), speed2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, speed2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var tickRate2: Float = this.tickRate;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), tickRate2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, tickRate2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var var180: Int = (this.sharknado ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out11.b);
        var pos5: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos5 + 1;
        b5[pos5] = var180;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("onGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tickRate");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sharknado");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.Tornado.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sharknado = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dir = v;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curX = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curY = float3;
        this.onGround = __ctx.input.get(__ctx.inPos++) != 0;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tickRate = float5;
        this.sharknado = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
