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
        var var12: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
            var12 = item3._itemData;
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
            var22 = item4._itemData;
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
            var23 = item5._itemData;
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
                var78 = Math.ffloor(var72 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(-1937768448);
                if (get2 != null && var78 < get2.frames && false) {
                } else {
                    if (var78 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var78;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(-1937768448, var78);
                            cd2.fastCheck.set(-1937768448, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
                    var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        var23 = item3._itemData;
                    }
                    var var117: Float;
                    var117 = 24.0 * cast(var23.props.width, Float);
                    var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        var33 = item4._itemData;
                    }
                    fx2.tornado(curX2, curY2, var117, 24.0 * cast(var33.props.height, Float), this.dx, 3594456, 3048661);
                } else {
                    var fx3: Fx;
                    fx3 = this.owner._level.fx;
                    var curX3: Float;
                    curX3 = this.curX;
                    var curY3: Float;
                    curY3 = this.curY;
                    var var153: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        var153 = item5._itemData;
                    }
                    var var180: Float;
                    var180 = 24.0 * cast(var153.props.width, Float);
                    var var182: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        var182 = item6._itemData;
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
                var224 = Math.ffloor(var216 * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst;
                get3 = cd3.fastCheck.get(-1935671296);
                if (get3 != null && var224 < get3.frames && false) {
                } else {
                    if (var224 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var224;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(-1935671296, var224);
                            cd3.fastCheck.set(-1935671296, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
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
                    var328 = Math.ffloor(var320 * 1000.0) / 1000.0;
                    var get4: tool.Cooldown.CdInst;
                    get4 = cd4.fastCheck.get(-1931476992);
                    if (get4 != null && var328 < get4.frames && false) {
                    } else {
                        if (var328 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var328;
                            } else {
                                var cdInst3: tool.Cooldown.CdInst;
                                cdInst3 = new tool.Cooldown.CdInst(-1931476992, var328);
                                cd4.fastCheck.set(-1931476992, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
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
            var var4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                var4 = item3._itemData;
            }
            var var49: Float = cast(var4.props.width, Float) * 24.0;
            var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                var17 = item4._itemData;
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
        var var124: Float = Math.sqrt((var109 - var117) * (var109 - var117) + (var115 - (var107 + 0.5)) * (var115 - (var107 + 0.5)));
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var25: String;
        if (this.item == null) {
            var19 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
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
            var19 = item3._itemData;
        }
        if (cast(var19.props.width, Float) * 0.5 >= var124) {
            (cast this.owner : en.Hero).pushScarf(Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        }
        var map2: LevelMap = this.owner._level.map;
        var var158: Int = Std.int(this.curX / 24.0);
        var var165: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
        var var35: Bool;
        if (var158 >= 0 && var158 < map2.wid && var165 >= 0 && var165 < map2.hei) {
            var35 = map2.collisions[var158 + var165 * map2.wid] & 1 != 0;
        } else {
            var35 = true;
        }
        if (!var35) {
            this.onGround = false;
        }
        if (!this.onGround) {
            this.curY += 10.0;
            var map3: LevelMap = this.owner._level.map;
            var var187: Int = Std.int(this.curX / 24.0);
            var var192: Int = Std.int((this.curY - 5.0) / 24.0);
            if (var187 < 0 || var187 >= map3.wid || var192 < 0 || var192 >= map3.hei || map3.collisions[var187 + var192 * map3.wid] & 1 != 0) {
                this.onGround = true;
                var var217: Int;
                var217 = Std.int((this.curY - 5.0) / 24.0) * 24 - 1;
                this.curY = var217;
            }
        }
        var var50: Bool;
        if (this.onGround) {
            var var47: Bool;
            if (this.dir == 1) {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var var228: Int;
                var228 = Std.int(this.curX / 24.0);
                var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                    var46 = item4._itemData;
                }
                var var258: Int;
                var258 = var228 + Std.int(cast(var46.props.width, Float) * 0.5);
                var var266: Int;
                var266 = Std.int((this.curY - 5.0) / 24.0) + -1;
                var47 = var258 < 0 || var258 >= map4.wid || var266 < 0 || var266 >= map4.hei || map4.collisions[var258 + var266 * map4.wid] & 1 != 0;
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
                    var var293: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        var293 = item5._itemData;
                    }
                    var var322: Int;
                    var322 = var291 - Std.int(cast(var293.props.width, Float) * 0.5);
                    var var330: Int;
                    var330 = Std.int((this.curY - 5.0) / 24.0) + -1;
                    var49 = var322 < 0 || var322 >= map5.wid || var330 < 0 || var330 >= map5.hei || map5.collisions[var322 + var330 * map5.wid] & 1 != 0;
                } else {
                    var49 = false;
                }
                if (var49) {
                    this.dir = 1;
                }
            }
            var var410: Bool;
            if (this.dir == 1) {
                var map6: LevelMap;
                map6 = this.owner._level.map;
                var var356: Int;
                var356 = Std.int(this.curX / 24.0);
                var var358: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                    var358 = item6._itemData;
                }
                var var387: Int;
                var387 = var356 + Std.int(cast(var358.props.width, Float) * 0.5);
                var var393: Int;
                var393 = Std.int((this.curY - 5.0) / 24.0);
                var410 = var387 < 0 || var387 >= map6.wid || var393 < 0 || var393 >= map6.hei || map6.collisions[var387 + var393 * map6.wid] & 1 != 0;
            } else {
                var410 = false;
            }
            if (var410) {
                this.dir = -1;
            } else {
                if (this.dir == -1) {
                    var map7: LevelMap;
                    map7 = this.owner._level.map;
                    var var420: Int;
                    var420 = Std.int(this.curX / 24.0);
                    var var422: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        var422 = item7._itemData;
                    }
                    var var451: Int;
                    var451 = var420 - Std.int(cast(var422.props.width, Float) * 0.5);
                    var var457: Int;
                    var457 = Std.int((this.curY - 5.0) / 24.0);
                    var50 = var451 < 0 || var451 >= map7.wid || var457 < 0 || var457 >= map7.hei || map7.collisions[var451 + var457 * map7.wid] & 1 != 0;
                } else {
                    var50 = false;
                }
                if (var50) {
                    this.dir = 1;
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
                var511 = !(var485 < 0 || var485 >= map8.wid || var493 < 0 || var493 >= map8.hei || map8.collisions[var485 + var493 * map8.wid] & 1 != 0);
            } else {
                var511 = false;
            }
            if (var511) {
                this.dir = -1;
            }
            var var549: Bool;
            if (this.dir == -1) {
                var map9: LevelMap;
                map9 = this.owner._level.map;
                var var523: Int;
                var523 = Std.int(this.curX / 24.0) + this.dir;
                var var531: Int;
                var531 = Std.int((this.curY - 5.0) / 24.0) + 1;
                var549 = !(var523 < 0 || var523 >= map9.wid || var531 < 0 || var531 >= map9.hei || map9.collisions[var523 + var531 * map9.wid] & 1 != 0);
            } else {
                var549 = false;
            }
            if (var549) {
                this.dir = 1;
            }
            this.dx += this.dir * this.speed;
            this.curX += this.dx;
            var dx2: Float = this.dx;
            var var562: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                var562 = item8._itemData;
            }
            this.dx = dx2 * cast(var562.props.frict, Float);
            this.area.setAbsolutePos(this.curX, this.curY - this.area.heiPx * 0.5);
        }
        var e: en.Bullet = null;
        for (e_it in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e = e_it;
            var area2: tool.Area;
            area2 = this.area;
            var var607: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (area2.isCircle) {
                        var var611: Float;
                        if (area2.relativeTo == null) {
                            var611 = area2.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = area2.relativeTo;
                            var cx2: Int;
                            cx2 = relativeTo3.cx;
                            var cx3: Float;
                            cx3 = relativeTo3.cx;
                            var xr2: Float;
                            xr2 = relativeTo3.xr;
                            var var618: Float;
                            var618 = (cx3 + relativeTo3.xr) * 24.0;
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var611 = var618 + area2.x * area2.relativeTo.dir;
                        }
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var628: Float;
                        var628 = (eCx2 + e.xr) * 24.0;
                        var eRadius: Float;
                        eRadius = e.radius;
                        var var630: Float;
                        var630 = var628 - e.radius;
                        var widPx2: Float;
                        widPx2 = area2.widPx;
                        var var672: Bool;
                        if (var611 >= var630 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var642: Float;
                            if (area2.relativeTo == null) {
                                var642 = area2.x;
                            } else {
                                var relativeTo4: Entity;
                                relativeTo4 = area2.relativeTo;
                                var cx4: Int;
                                cx4 = relativeTo4.cx;
                                var cx5: Float;
                                cx5 = relativeTo4.cx;
                                var xr3: Float;
                                xr3 = relativeTo4.xr;
                                var var649: Float;
                                var649 = (cx5 + relativeTo4.xr) * 24.0;
                                var relativeTo5: Entity;
                                relativeTo5 = area2.relativeTo;
                                var642 = var649 + area2.x * area2.relativeTo.dir;
                            }
                            var eCx3: Int;
                            eCx3 = e.cx;
                            var eCx4: Float;
                            eCx4 = e.cx;
                            var eXr2: Float;
                            eXr2 = e.xr;
                            var var660: Float;
                            var660 = (eCx4 + e.xr) * 24.0;
                            var eRadius2: Float;
                            eRadius2 = e.radius;
                            var var662: Float;
                            var662 = var660 + e.radius;
                            var widPx3: Float;
                            widPx3 = area2.widPx;
                            var672 = var642 < var662 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var672 = false;
                        }
                        if (var672) {
                            var var674: Float;
                            if (area2.relativeTo == null) {
                                var674 = area2.y;
                            } else {
                                var relativeTo6: Entity;
                                relativeTo6 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var cy2: Int;
                                    cy2 = relativeTo7.cy;
                                    var cy3: Float;
                                    cy3 = relativeTo7.cy;
                                    var yr2: Float;
                                    yr2 = relativeTo7.yr;
                                    var var689: Float;
                                    var689 = (cy3 + relativeTo7.yr) * 24.0;
                                    var relativeTo8: Entity;
                                    relativeTo8 = area2.relativeTo;
                                    var674 = var689 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = area2.relativeTo;
                                    var cy4: Int;
                                    cy4 = relativeTo9.cy;
                                    var cy5: Float;
                                    cy5 = relativeTo9.cy;
                                    var yr3: Float;
                                    yr3 = relativeTo9.yr;
                                    var var702: Float;
                                    var702 = (cy5 + relativeTo9.yr) * 24.0;
                                    var hei2: Float;
                                    hei2 = relativeTo9.hei;
                                    var674 = var702 - relativeTo9.hei * 0.5 + area2.y;
                                }
                            }
                            var eCy: Int;
                            eCy = e.cy;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var var713: Float;
                            var713 = (eCy2 + e.yr) * 24.0;
                            var eHei: Float;
                            eHei = e.hei;
                            var var717: Float;
                            var717 = var713 - e.hei * 0.5;
                            var eHei2: Float;
                            eHei2 = e.hei;
                            var var721: Float;
                            var721 = var717 - e.hei * 0.5;
                            var widPx4: Float;
                            widPx4 = area2.widPx;
                            var50 = var674 >= var721 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var50 = false;
                        }
                        if (var50) {
                            var var733: Float;
                            if (area2.relativeTo == null) {
                                var733 = area2.y;
                            } else {
                                var relativeTo10: Entity;
                                relativeTo10 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var cy6: Int;
                                    cy6 = relativeTo11.cy;
                                    var cy7: Float;
                                    cy7 = relativeTo11.cy;
                                    var yr4: Float;
                                    yr4 = relativeTo11.yr;
                                    var var749: Float;
                                    var749 = (cy7 + relativeTo11.yr) * 24.0;
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var733 = var749 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var cy8: Int;
                                    cy8 = relativeTo13.cy;
                                    var cy9: Float;
                                    cy9 = relativeTo13.cy;
                                    var yr5: Float;
                                    yr5 = relativeTo13.yr;
                                    var var762: Float;
                                    var762 = (cy9 + relativeTo13.yr) * 24.0;
                                    var hei3: Float;
                                    hei3 = relativeTo13.hei;
                                    var733 = var762 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var eCy3: Int;
                            eCy3 = e.cy;
                            var eCy4: Float;
                            eCy4 = e.cy;
                            var eYr2: Float;
                            eYr2 = e.yr;
                            var var773: Float;
                            var773 = (eCy4 + e.yr) * 24.0;
                            var eHei3: Float;
                            eHei3 = e.hei;
                            var var777: Float;
                            var777 = var773 - e.hei * 0.5;
                            var eHei4: Float;
                            eHei4 = e.hei;
                            var var781: Float;
                            var781 = var777 + e.hei * 0.5;
                            var widPx5: Float;
                            widPx5 = area2.widPx;
                            var50 = var733 < var781 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            var607 = var50;
                        } else {
                            var50 = false;
                            var607 = false;
                        }
                    } else {
                        var var793: Float;
                        if (area2.relativeTo == null) {
                            var793 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var cx6: Int;
                            cx6 = relativeTo14.cx;
                            var cx7: Float;
                            cx7 = relativeTo14.cx;
                            var xr4: Float;
                            xr4 = relativeTo14.xr;
                            var var800: Float;
                            var800 = (cx7 + relativeTo14.xr) * 24.0;
                            var relativeTo15: Entity;
                            relativeTo15 = area2.relativeTo;
                            var793 = var800 + area2.x * area2.relativeTo.dir;
                        }
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr3: Float;
                        eXr3 = e.xr;
                        var var811: Float;
                        var811 = (eCx6 + e.xr) * 24.0;
                        var eRadius3: Float;
                        eRadius3 = e.radius;
                        var var813: Float;
                        var813 = var811 - e.radius;
                        var widPx6: Float;
                        widPx6 = area2.widPx;
                        var var844: Bool;
                        if (var793 >= var813 - area2.widPx * 0.5) {
                            var var819: Float;
                            if (area2.relativeTo == null) {
                                var819 = area2.x;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var cx8: Int;
                                cx8 = relativeTo16.cx;
                                var cx9: Float;
                                cx9 = relativeTo16.cx;
                                var xr5: Float;
                                xr5 = relativeTo16.xr;
                                var var826: Float;
                                var826 = (cx9 + relativeTo16.xr) * 24.0;
                                var relativeTo17: Entity;
                                relativeTo17 = area2.relativeTo;
                                var819 = var826 + area2.x * area2.relativeTo.dir;
                            }
                            var eCx7: Int;
                            eCx7 = e.cx;
                            var eCx8: Float;
                            eCx8 = e.cx;
                            var eXr4: Float;
                            eXr4 = e.xr;
                            var var837: Float;
                            var837 = (eCx8 + e.xr) * 24.0;
                            var eRadius4: Float;
                            eRadius4 = e.radius;
                            var var839: Float;
                            var839 = var837 + e.radius;
                            var widPx7: Float;
                            widPx7 = area2.widPx;
                            var844 = var819 < var839 + area2.widPx * 0.5;
                        } else {
                            var844 = false;
                        }
                        if (var844) {
                            var var846: Float;
                            if (area2.relativeTo == null) {
                                var846 = area2.y;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var cy10: Int;
                                    cy10 = relativeTo19.cy;
                                    var cy11: Float;
                                    cy11 = relativeTo19.cy;
                                    var yr6: Float;
                                    yr6 = relativeTo19.yr;
                                    var var862: Float;
                                    var862 = (cy11 + relativeTo19.yr) * 24.0;
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var846 = var862 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var cy12: Int;
                                    cy12 = relativeTo21.cy;
                                    var cy13: Float;
                                    cy13 = relativeTo21.cy;
                                    var yr7: Float;
                                    yr7 = relativeTo21.yr;
                                    var var875: Float;
                                    var875 = (cy13 + relativeTo21.yr) * 24.0;
                                    var hei4: Float;
                                    hei4 = relativeTo21.hei;
                                    var846 = var875 - relativeTo21.hei * 0.5 + area2.y;
                                }
                            }
                            var eCy5: Int;
                            eCy5 = e.cy;
                            var eCy6: Float;
                            eCy6 = e.cy;
                            var eYr3: Float;
                            eYr3 = e.yr;
                            var var886: Float;
                            var886 = (eCy6 + e.yr) * 24.0;
                            var eHei5: Float;
                            eHei5 = e.hei;
                            var var890: Float;
                            var890 = var886 - e.hei * 0.5;
                            var eHei6: Float;
                            eHei6 = e.hei;
                            var var894: Float;
                            var894 = var890 - e.hei * 0.5;
                            var heiPx2: Float;
                            heiPx2 = area2.heiPx;
                            var50 = var846 >= var894 - area2.heiPx * 0.5;
                        } else {
                            var50 = false;
                        }
                        if (var50) {
                            var var900: Float;
                            if (area2.relativeTo == null) {
                                var900 = area2.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo23: Entity;
                                    relativeTo23 = area2.relativeTo;
                                    var cy14: Int;
                                    cy14 = relativeTo23.cy;
                                    var cy15: Float;
                                    cy15 = relativeTo23.cy;
                                    var yr8: Float;
                                    yr8 = relativeTo23.yr;
                                    var var916: Float;
                                    var916 = (cy15 + relativeTo23.yr) * 24.0;
                                    var relativeTo24: Entity;
                                    relativeTo24 = area2.relativeTo;
                                    var900 = var916 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo25: Entity;
                                    relativeTo25 = area2.relativeTo;
                                    var cy16: Int;
                                    cy16 = relativeTo25.cy;
                                    var cy17: Float;
                                    cy17 = relativeTo25.cy;
                                    var yr9: Float;
                                    yr9 = relativeTo25.yr;
                                    var var929: Float;
                                    var929 = (cy17 + relativeTo25.yr) * 24.0;
                                    var hei5: Float;
                                    hei5 = relativeTo25.hei;
                                    var900 = var929 - relativeTo25.hei * 0.5 + area2.y;
                                }
                            }
                            var eCy7: Int;
                            eCy7 = e.cy;
                            var eCy8: Float;
                            eCy8 = e.cy;
                            var eYr4: Float;
                            eYr4 = e.yr;
                            var var940: Float;
                            var940 = (eCy8 + e.yr) * 24.0;
                            var eHei7: Float;
                            eHei7 = e.hei;
                            var var944: Float;
                            var944 = var940 - e.hei * 0.5;
                            var eHei8: Float;
                            eHei8 = e.hei;
                            var var948: Float;
                            var948 = var944 + e.hei * 0.5;
                            var heiPx3: Float;
                            heiPx3 = area2.heiPx;
                            var50 = var900 < var948 + area2.heiPx * 0.5;
                            var607 = var50;
                        } else {
                            var50 = false;
                            var607 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var956: Float;
                        if (area2.relativeTo == null) {
                            var956 = area2.x;
                        } else {
                            var relativeTo26: Entity;
                            relativeTo26 = area2.relativeTo;
                            var cx10: Int;
                            cx10 = relativeTo26.cx;
                            var cx11: Float;
                            cx11 = relativeTo26.cx;
                            var xr6: Float;
                            xr6 = relativeTo26.xr;
                            var var961: Float;
                            var961 = cx11 + relativeTo26.xr;
                            var relativeTo27: Entity;
                            relativeTo27 = area2.relativeTo;
                            var956 = var961 * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var972: Float;
                        if (area2.relativeTo == null) {
                            var972 = area2.y;
                        } else {
                            var relativeTo28: Entity;
                            relativeTo28 = area2.relativeTo;
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo29: Entity;
                                relativeTo29 = area2.relativeTo;
                                var cy18: Int;
                                cy18 = relativeTo29.cy;
                                var cy19: Float;
                                cy19 = relativeTo29.cy;
                                var yr10: Float;
                                yr10 = relativeTo29.yr;
                                var var986: Float;
                                var986 = cy19 + relativeTo29.yr;
                                var relativeTo30: Entity;
                                relativeTo30 = area2.relativeTo;
                                var972 = var986 * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo31: Entity;
                                relativeTo31 = area2.relativeTo;
                                var cy20: Int;
                                cy20 = relativeTo31.cy;
                                var cy21: Float;
                                cy21 = relativeTo31.cy;
                                var yr11: Float;
                                yr11 = relativeTo31.yr;
                                var var1000: Float;
                                var1000 = cy21 + relativeTo31.yr;
                                var hei6: Float;
                                hei6 = relativeTo31.hei;
                                var972 = var1000 * 24.0 - relativeTo31.hei * 0.5 + area2.y;
                            }
                        }
                        var eCx9: Int;
                        eCx9 = e.cx;
                        var eCx10: Float;
                        eCx10 = e.cx;
                        var eXr5: Float;
                        eXr5 = e.xr;
                        var var1014: Float;
                        var1014 = (eCx10 + e.xr) * 24.0;
                        var eCy9: Int;
                        eCy9 = e.cy;
                        var eCy10: Float;
                        eCy10 = e.cy;
                        var eYr5: Float;
                        eYr5 = e.yr;
                        var var1020: Float;
                        var1020 = (eCy10 + e.yr) * 24.0;
                        var eHei9: Float;
                        eHei9 = e.hei;
                        var var1024: Float;
                        var1024 = var1020 - e.hei * 0.5;
                        var widPx8: Float;
                        widPx8 = area2.widPx;
                        var var1037: Float;
                        var1037 = area2.widPx / 24.0 * 24.0 * 0.5;
                        var eRadius5: Float;
                        eRadius5 = e.radius;
                        var var1039: Float;
                        var1039 = var1037 + e.radius;
                        var widPx9: Float;
                        widPx9 = area2.widPx;
                        var var1041: Float;
                        var1041 = area2.widPx / 24.0;
                        var eRadius6: Float;
                        eRadius6 = e.radius;
                        var607 = (var956 - var1014) * (var956 - var1014) + (var972 - var1024) * (var972 - var1024) <= var1039 * (var1041 * 24.0 * 0.5 + e.radius);
                    } else {
                        var var1052: Float;
                        if (area2.relativeTo == null) {
                            var1052 = area2.x;
                        } else {
                            var relativeTo32: Entity;
                            relativeTo32 = area2.relativeTo;
                            var cx12: Int;
                            cx12 = relativeTo32.cx;
                            var cx13: Float;
                            cx13 = relativeTo32.cx;
                            var xr7: Float;
                            xr7 = relativeTo32.xr;
                            var var1057: Float;
                            var1057 = cx13 + relativeTo32.xr;
                            var relativeTo33: Entity;
                            relativeTo33 = area2.relativeTo;
                            var1052 = var1057 * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var eCx11: Int;
                        eCx11 = e.cx;
                        var eCx12: Float;
                        eCx12 = e.cx;
                        var eXr6: Float;
                        eXr6 = e.xr;
                        var var1071: Float;
                        var1071 = (eCx12 + e.xr) * 24.0;
                        var widPx10: Float;
                        widPx10 = area2.widPx;
                        var var1075: Float;
                        var1075 = var1052 - area2.widPx * 0.5;
                        var eRadius7: Float;
                        eRadius7 = e.radius;
                        var var1110: Bool;
                        if (var1071 >= var1075 - e.radius * 0.75) {
                            var var1082: Float;
                            if (area2.relativeTo == null) {
                                var1082 = area2.x;
                            } else {
                                var relativeTo34: Entity;
                                relativeTo34 = area2.relativeTo;
                                var cx14: Int;
                                cx14 = relativeTo34.cx;
                                var cx15: Float;
                                cx15 = relativeTo34.cx;
                                var xr8: Float;
                                xr8 = relativeTo34.xr;
                                var var1087: Float;
                                var1087 = cx15 + relativeTo34.xr;
                                var relativeTo35: Entity;
                                relativeTo35 = area2.relativeTo;
                                var1082 = var1087 * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var eCx13: Int;
                            eCx13 = e.cx;
                            var eCx14: Float;
                            eCx14 = e.cx;
                            var eXr7: Float;
                            eXr7 = e.xr;
                            var var1099: Float;
                            var1099 = eCx14 + e.xr;
                            var widPx11: Float;
                            widPx11 = area2.widPx;
                            var var1105: Float;
                            var1105 = var1082 + area2.widPx * 0.5;
                            var eRadius8: Float;
                            eRadius8 = e.radius;
                            var1110 = var1099 * 24.0 < var1105 + e.radius * 0.75;
                        } else {
                            var1110 = false;
                        }
                        if (var1110) {
                            var var1113: Float;
                            if (area2.relativeTo == null) {
                                var1113 = area2.y;
                            } else {
                                var relativeTo36: Entity;
                                relativeTo36 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo37: Entity;
                                    relativeTo37 = area2.relativeTo;
                                    var cy22: Int;
                                    cy22 = relativeTo37.cy;
                                    var cy23: Float;
                                    cy23 = relativeTo37.cy;
                                    var yr12: Float;
                                    yr12 = relativeTo37.yr;
                                    var var1127: Float;
                                    var1127 = cy23 + relativeTo37.yr;
                                    var relativeTo38: Entity;
                                    relativeTo38 = area2.relativeTo;
                                    var1113 = var1127 * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo39: Entity;
                                    relativeTo39 = area2.relativeTo;
                                    var cy24: Int;
                                    cy24 = relativeTo39.cy;
                                    var cy25: Float;
                                    cy25 = relativeTo39.cy;
                                    var yr13: Float;
                                    yr13 = relativeTo39.yr;
                                    var var1141: Float;
                                    var1141 = cy25 + relativeTo39.yr;
                                    var hei7: Float;
                                    hei7 = relativeTo39.hei;
                                    var1113 = var1141 * 24.0 - relativeTo39.hei * 0.5 + area2.y;
                                }
                            }
                            var eCy11: Int;
                            eCy11 = e.cy;
                            var eCy12: Float;
                            eCy12 = e.cy;
                            var eYr6: Float;
                            eYr6 = e.yr;
                            var var1155: Float;
                            var1155 = (eCy12 + e.yr) * 24.0;
                            var eHei10: Float;
                            eHei10 = e.hei;
                            var var1159: Float;
                            var1159 = var1155 - e.hei * 0.5;
                            var heiPx4: Float;
                            heiPx4 = area2.heiPx;
                            var var1163: Float;
                            var1163 = var1113 - area2.heiPx * 0.5;
                            var eRadius9: Float;
                            eRadius9 = e.radius;
                            var50 = var1159 >= var1163 - e.radius * 0.75;
                        } else {
                            var50 = false;
                        }
                        if (var50) {
                            var var1170: Float;
                            if (area2.relativeTo == null) {
                                var1170 = area2.y;
                            } else {
                                var relativeTo40: Entity;
                                relativeTo40 = area2.relativeTo;
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo41: Entity;
                                    relativeTo41 = area2.relativeTo;
                                    var cy26: Int;
                                    cy26 = relativeTo41.cy;
                                    var cy27: Float;
                                    cy27 = relativeTo41.cy;
                                    var yr14: Float;
                                    yr14 = relativeTo41.yr;
                                    var var1184: Float;
                                    var1184 = cy27 + relativeTo41.yr;
                                    var relativeTo42: Entity;
                                    relativeTo42 = area2.relativeTo;
                                    var1170 = var1184 * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo43: Entity;
                                    relativeTo43 = area2.relativeTo;
                                    var cy28: Int;
                                    cy28 = relativeTo43.cy;
                                    var cy29: Float;
                                    cy29 = relativeTo43.cy;
                                    var yr15: Float;
                                    yr15 = relativeTo43.yr;
                                    var var1198: Float;
                                    var1198 = cy29 + relativeTo43.yr;
                                    var hei8: Float;
                                    hei8 = relativeTo43.hei;
                                    var1170 = var1198 * 24.0 - relativeTo43.hei * 0.5 + area2.y;
                                }
                            }
                            var eCy13: Int;
                            eCy13 = e.cy;
                            var eCy14: Float;
                            eCy14 = e.cy;
                            var eYr7: Float;
                            eYr7 = e.yr;
                            var var1212: Float;
                            var1212 = (eCy14 + e.yr) * 24.0;
                            var eHei11: Float;
                            eHei11 = e.hei;
                            var var1216: Float;
                            var1216 = var1212 - e.hei * 0.5;
                            var heiPx5: Float;
                            heiPx5 = area2.heiPx;
                            var var1220: Float;
                            var1220 = var1170 + area2.heiPx * 0.5;
                            var eRadius10: Float;
                            eRadius10 = e.radius;
                            var50 = var1216 < var1220 + e.radius * 0.75;
                            var607 = var50;
                        } else {
                            var50 = false;
                            var607 = false;
                        }
                    }
                }
            } else {
                var607 = false;
            }
            if (var607 && Std.is(e, en.bu.Shark) && (cast e : en.bu.Shark).sharknadoed == false) {
                this.sharknado = true;
                var owner4: Entity;
                owner4 = this.owner;
                var hero: en.Hero;
                hero = (cast this.owner : en.Hero);
                var var1230: en.bu.Shark;
                var1230 = (cast e : en.bu.Shark);
                var1230.sharknadoed = true;
                var heroWeaponsManager: tool.hero.HeroWeaponsManager;
                heroWeaponsManager = hero.weaponsManager;
                var sharkW: tool.Cooldown.Weapon;
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var var1237: Float;
                    var1237 = Math.ffloor(0.8 * this.cd.baseFps * 1000.0);
                    var var1239: Float;
                    var1239 = var1237 / 1000.0;
                    var fastCheck2: haxe.ds.IntMap<Dynamic>;
                    fastCheck2 = cd2.fastCheck;
                    var get2: Dynamic;
                    get2 = cd2.fastCheck.get(-1933574144);
                    var var70: tool.Cooldown.CdInst;
                    var70 = get2;
                    if (var70 != null && var1239 < var70.frames && false) {
                    } else {
                        if (var1239 <= 0.0 && var70 != null) {
                            if (var70 != null) {
                                var cdList2: Array<tool.Cooldown.CdInst>;
                                cdList2 = cast cd2.cdList;
                                cd2.cdList.remove(var70);
                                var70.frames = 0.0;
                                cd2.fastCheck.remove(var70.k);
                            }
                        } else {
                            if (var70 != null) {
                                var70.frames = var1239;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(-1933574144, var1239);
                                var fastCheck3: haxe.ds.IntMap<Dynamic>;
                                fastCheck3 = cd2.fastCheck;
                                cd2.fastCheck.set(-1933574144, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var i: Int;
                    i = 0;
                    var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataTruelle = Data.truelle;
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataTruelle.byId;
                    var get3: Dynamic;
                    get3 = dataTruelle.byId.get("SharkTornado");
                    var var72: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                    var72 = get3;
                    var value02: Dynamic;
                    value02 = var72.value0;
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
            var var1280: Float = Math.ffloor(var1271 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1463812096);
            if (get4 != null && var1280 < get4.frames && false) {
            } else {
                if (var1280 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var1280;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(1463812096, var1280);
                        cd4.fastCheck.set(1463812096, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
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
                var owner3: Entity;
                owner3 = this.owner;
                var e3CanBeHitBy: Bool;
                e3CanBeHitBy = e3.canBeHitBy(this.owner);
                var var1311: Bool;
                if (e3CanBeHitBy) {
                    var area3: tool.Area;
                    area3 = this.area;
                    if (e3.life > 0 && !e3.destroyed) {
                        if (e3.useRectHitbox) {
                            if (area3.isCircle) {
                                var var1314: Float;
                                if (area3.relativeTo == null) {
                                    var1314 = area3.x;
                                } else {
                                    var relativeTo44: Entity;
                                    relativeTo44 = area3.relativeTo;
                                    var cx16: Int;
                                    cx16 = relativeTo44.cx;
                                    var cx17: Float;
                                    cx17 = relativeTo44.cx;
                                    var xr9: Float;
                                    xr9 = relativeTo44.xr;
                                    var var1321: Float;
                                    var1321 = (cx17 + relativeTo44.xr) * 24.0;
                                    var relativeTo45: Entity;
                                    relativeTo45 = area3.relativeTo;
                                    var1314 = var1321 + area3.x * area3.relativeTo.dir;
                                }
                                var e3Cx: Int;
                                e3Cx = e3.cx;
                                var e3Cx2: Float;
                                e3Cx2 = e3.cx;
                                var e3Xr: Float;
                                e3Xr = e3.xr;
                                var var1332: Float;
                                var1332 = (e3Cx2 + e3.xr) * 24.0;
                                var e3Radius: Float;
                                e3Radius = e3.radius;
                                var var1334: Float;
                                var1334 = var1332 - e3.radius;
                                var widPx12: Float;
                                widPx12 = area3.widPx;
                                if (var1314 >= var1334 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var1346: Float;
                                    if (area3.relativeTo == null) {
                                        var1346 = area3.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = area3.relativeTo;
                                        var cx18: Int;
                                        cx18 = relativeTo46.cx;
                                        var cx19: Float;
                                        cx19 = relativeTo46.cx;
                                        var xr10: Float;
                                        xr10 = relativeTo46.xr;
                                        var var1353: Float;
                                        var1353 = (cx19 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = area3.relativeTo;
                                        var1346 = var1353 + area3.x * area3.relativeTo.dir;
                                    }
                                    var e3Cx3: Int;
                                    e3Cx3 = e3.cx;
                                    var e3Cx4: Float;
                                    e3Cx4 = e3.cx;
                                    var e3Xr2: Float;
                                    e3Xr2 = e3.xr;
                                    var var1364: Float;
                                    var1364 = (e3Cx4 + e3.xr) * 24.0;
                                    var e3Radius2: Float;
                                    e3Radius2 = e3.radius;
                                    var var1366: Float;
                                    var1366 = var1364 + e3.radius;
                                    var widPx13: Float;
                                    widPx13 = area3.widPx;
                                    var50 = var1346 < var1366 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var50 = false;
                                }
                                var var79: Bool;
                                if (var50) {
                                    var var1378: Float;
                                    if (area3.relativeTo == null) {
                                        var1378 = area3.y;
                                    } else {
                                        var relativeTo48: Entity;
                                        relativeTo48 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = area3.relativeTo;
                                            var cy30: Int;
                                            cy30 = relativeTo49.cy;
                                            var cy31: Float;
                                            cy31 = relativeTo49.cy;
                                            var yr16: Float;
                                            yr16 = relativeTo49.yr;
                                            var var1394: Float;
                                            var1394 = (cy31 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = area3.relativeTo;
                                            var1378 = var1394 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = area3.relativeTo;
                                            var cy32: Int;
                                            cy32 = relativeTo51.cy;
                                            var cy33: Float;
                                            cy33 = relativeTo51.cy;
                                            var yr17: Float;
                                            yr17 = relativeTo51.yr;
                                            var var1407: Float;
                                            var1407 = (cy33 + relativeTo51.yr) * 24.0;
                                            var hei9: Float;
                                            hei9 = relativeTo51.hei;
                                            var1378 = var1407 - relativeTo51.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var e3Cy: Int;
                                    e3Cy = e3.cy;
                                    var e3Cy2: Float;
                                    e3Cy2 = e3.cy;
                                    var e3Yr: Float;
                                    e3Yr = e3.yr;
                                    var var1418: Float;
                                    var1418 = (e3Cy2 + e3.yr) * 24.0;
                                    var e3Hei: Float;
                                    e3Hei = e3.hei;
                                    var var1422: Float;
                                    var1422 = var1418 - e3.hei * 0.5;
                                    var e3Hei2: Float;
                                    e3Hei2 = e3.hei;
                                    var var1426: Float;
                                    var1426 = var1422 - e3.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = area3.widPx;
                                    var79 = var1378 >= var1426 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var79 = false;
                                }
                                if (var79) {
                                    var var1438: Float;
                                    if (area3.relativeTo == null) {
                                        var1438 = area3.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = area3.relativeTo;
                                            var cy34: Int;
                                            cy34 = relativeTo53.cy;
                                            var cy35: Float;
                                            cy35 = relativeTo53.cy;
                                            var yr18: Float;
                                            yr18 = relativeTo53.yr;
                                            var var1454: Float;
                                            var1454 = (cy35 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = area3.relativeTo;
                                            var1438 = var1454 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = area3.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo55.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo55.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo55.yr;
                                            var var1467: Float;
                                            var1467 = (cy37 + relativeTo55.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = relativeTo55.hei;
                                            var1438 = var1467 - relativeTo55.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var e3Cy3: Int;
                                    e3Cy3 = e3.cy;
                                    var e3Cy4: Float;
                                    e3Cy4 = e3.cy;
                                    var e3Yr2: Float;
                                    e3Yr2 = e3.yr;
                                    var var1478: Float;
                                    var1478 = (e3Cy4 + e3.yr) * 24.0;
                                    var e3Hei3: Float;
                                    e3Hei3 = e3.hei;
                                    var var1482: Float;
                                    var1482 = var1478 - e3.hei * 0.5;
                                    var e3Hei4: Float;
                                    e3Hei4 = e3.hei;
                                    var var1486: Float;
                                    var1486 = var1482 + e3.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = area3.widPx;
                                    var1311 = var1438 < var1486 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1311 = false;
                                }
                            } else {
                                var var1500: Float;
                                if (area3.relativeTo == null) {
                                    var1500 = area3.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = area3.relativeTo;
                                    var cx20: Int;
                                    cx20 = relativeTo56.cx;
                                    var cx21: Float;
                                    cx21 = relativeTo56.cx;
                                    var xr11: Float;
                                    xr11 = relativeTo56.xr;
                                    var var1507: Float;
                                    var1507 = (cx21 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = area3.relativeTo;
                                    var1500 = var1507 + area3.x * area3.relativeTo.dir;
                                }
                                var e3Cx5: Int;
                                e3Cx5 = e3.cx;
                                var e3Cx6: Float;
                                e3Cx6 = e3.cx;
                                var e3Xr3: Float;
                                e3Xr3 = e3.xr;
                                var var1518: Float;
                                var1518 = (e3Cx6 + e3.xr) * 24.0;
                                var e3Radius3: Float;
                                e3Radius3 = e3.radius;
                                var var1520: Float;
                                var1520 = var1518 - e3.radius;
                                var widPx16: Float;
                                widPx16 = area3.widPx;
                                if (var1500 >= var1520 - area3.widPx * 0.5) {
                                    var var1526: Float;
                                    if (area3.relativeTo == null) {
                                        var1526 = area3.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = area3.relativeTo;
                                        var cx22: Int;
                                        cx22 = relativeTo58.cx;
                                        var cx23: Float;
                                        cx23 = relativeTo58.cx;
                                        var xr12: Float;
                                        xr12 = relativeTo58.xr;
                                        var var1533: Float;
                                        var1533 = (cx23 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = area3.relativeTo;
                                        var1526 = var1533 + area3.x * area3.relativeTo.dir;
                                    }
                                    var e3Cx7: Int;
                                    e3Cx7 = e3.cx;
                                    var e3Cx8: Float;
                                    e3Cx8 = e3.cx;
                                    var e3Xr4: Float;
                                    e3Xr4 = e3.xr;
                                    var var1544: Float;
                                    var1544 = (e3Cx8 + e3.xr) * 24.0;
                                    var e3Radius4: Float;
                                    e3Radius4 = e3.radius;
                                    var var1546: Float;
                                    var1546 = var1544 + e3.radius;
                                    var widPx17: Float;
                                    widPx17 = area3.widPx;
                                    var50 = var1526 < var1546 + area3.widPx * 0.5;
                                } else {
                                    var50 = false;
                                }
                                var var1605: Bool;
                                if (var50) {
                                    var var1552: Float;
                                    if (area3.relativeTo == null) {
                                        var1552 = area3.y;
                                    } else {
                                        var relativeTo60: Entity;
                                        relativeTo60 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = area3.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo61.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo61.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo61.yr;
                                            var var1568: Float;
                                            var1568 = (cy39 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = area3.relativeTo;
                                            var1552 = var1568 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = area3.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo63.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo63.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo63.yr;
                                            var var1581: Float;
                                            var1581 = (cy41 + relativeTo63.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = relativeTo63.hei;
                                            var1552 = var1581 - relativeTo63.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var e3Cy5: Int;
                                    e3Cy5 = e3.cy;
                                    var e3Cy6: Float;
                                    e3Cy6 = e3.cy;
                                    var e3Yr3: Float;
                                    e3Yr3 = e3.yr;
                                    var var1592: Float;
                                    var1592 = (e3Cy6 + e3.yr) * 24.0;
                                    var e3Hei5: Float;
                                    e3Hei5 = e3.hei;
                                    var var1596: Float;
                                    var1596 = var1592 - e3.hei * 0.5;
                                    var e3Hei6: Float;
                                    e3Hei6 = e3.hei;
                                    var var1600: Float;
                                    var1600 = var1596 - e3.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = area3.heiPx;
                                    var1605 = var1552 >= var1600 - area3.heiPx * 0.5;
                                } else {
                                    var1605 = false;
                                }
                                if (var1605) {
                                    var var1607: Float;
                                    if (area3.relativeTo == null) {
                                        var1607 = area3.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = area3.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo65.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo65.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo65.yr;
                                            var var1623: Float;
                                            var1623 = (cy43 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = area3.relativeTo;
                                            var1607 = var1623 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = area3.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo67.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo67.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo67.yr;
                                            var var1636: Float;
                                            var1636 = (cy45 + relativeTo67.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo67.hei;
                                            var1607 = var1636 - relativeTo67.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var e3Cy7: Int;
                                    e3Cy7 = e3.cy;
                                    var e3Cy8: Float;
                                    e3Cy8 = e3.cy;
                                    var e3Yr4: Float;
                                    e3Yr4 = e3.yr;
                                    var var1647: Float;
                                    var1647 = (e3Cy8 + e3.yr) * 24.0;
                                    var e3Hei7: Float;
                                    e3Hei7 = e3.hei;
                                    var var1651: Float;
                                    var1651 = var1647 - e3.hei * 0.5;
                                    var e3Hei8: Float;
                                    e3Hei8 = e3.hei;
                                    var var1655: Float;
                                    var1655 = var1651 + e3.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = area3.heiPx;
                                    var1311 = var1607 < var1655 + area3.heiPx * 0.5;
                                } else {
                                    var1311 = false;
                                }
                            }
                        } else {
                            if (area3.isCircle) {
                                var var1665: Float;
                                if (area3.relativeTo == null) {
                                    var1665 = area3.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = area3.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo68.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo68.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo68.xr;
                                    var var1670: Float;
                                    var1670 = cx25 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = area3.relativeTo;
                                    var1665 = var1670 * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var var1681: Float;
                                if (area3.relativeTo == null) {
                                    var1681 = area3.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = area3.relativeTo;
                                    if (area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = area3.relativeTo;
                                        var cy46: Int;
                                        cy46 = relativeTo71.cy;
                                        var cy47: Float;
                                        cy47 = relativeTo71.cy;
                                        var yr24: Float;
                                        yr24 = relativeTo71.yr;
                                        var var1695: Float;
                                        var1695 = cy47 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = area3.relativeTo;
                                        var1681 = var1695 * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = area3.relativeTo;
                                        var cy48: Int;
                                        cy48 = relativeTo73.cy;
                                        var cy49: Float;
                                        cy49 = relativeTo73.cy;
                                        var yr25: Float;
                                        yr25 = relativeTo73.yr;
                                        var var1709: Float;
                                        var1709 = cy49 + relativeTo73.yr;
                                        var hei13: Float;
                                        hei13 = relativeTo73.hei;
                                        var1681 = var1709 * 24.0 - relativeTo73.hei * 0.5 + area3.y;
                                    }
                                }
                                var e3Cx9: Int;
                                e3Cx9 = e3.cx;
                                var e3Cx10: Float;
                                e3Cx10 = e3.cx;
                                var e3Xr5: Float;
                                e3Xr5 = e3.xr;
                                var var1723: Float;
                                var1723 = (e3Cx10 + e3.xr) * 24.0;
                                var e3Cy9: Int;
                                e3Cy9 = e3.cy;
                                var e3Cy10: Float;
                                e3Cy10 = e3.cy;
                                var e3Yr5: Float;
                                e3Yr5 = e3.yr;
                                var var1729: Float;
                                var1729 = (e3Cy10 + e3.yr) * 24.0;
                                var e3Hei9: Float;
                                e3Hei9 = e3.hei;
                                var var1733: Float;
                                var1733 = var1729 - e3.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = area3.widPx;
                                var var1747: Float;
                                var1747 = area3.widPx / 24.0 * 24.0 * 0.5;
                                var e3Radius5: Float;
                                e3Radius5 = e3.radius;
                                var var1749: Float;
                                var1749 = var1747 + e3.radius;
                                var widPx19: Float;
                                widPx19 = area3.widPx;
                                var var1751: Float;
                                var1751 = area3.widPx / 24.0;
                                var e3Radius6: Float;
                                e3Radius6 = e3.radius;
                                var1311 = (var1665 - var1723) * (var1665 - var1723) + (var1681 - var1733) * (var1681 - var1733) <= var1749 * (var1751 * 24.0 * 0.5 + e3.radius);
                            } else {
                                var var1762: Float;
                                if (area3.relativeTo == null) {
                                    var1762 = area3.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = area3.relativeTo;
                                    var cx26: Int;
                                    cx26 = relativeTo74.cx;
                                    var cx27: Float;
                                    cx27 = relativeTo74.cx;
                                    var xr14: Float;
                                    xr14 = relativeTo74.xr;
                                    var var1767: Float;
                                    var1767 = cx27 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = area3.relativeTo;
                                    var1762 = var1767 * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var e3Cx11: Int;
                                e3Cx11 = e3.cx;
                                var e3Cx12: Float;
                                e3Cx12 = e3.cx;
                                var e3Xr6: Float;
                                e3Xr6 = e3.xr;
                                var var1781: Float;
                                var1781 = (e3Cx12 + e3.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = area3.widPx;
                                var var1785: Float;
                                var1785 = var1762 - area3.widPx * 0.5;
                                var e3Radius7: Float;
                                e3Radius7 = e3.radius;
                                if (var1781 >= var1785 - e3.radius * 0.75) {
                                    var var1792: Float;
                                    if (area3.relativeTo == null) {
                                        var1792 = area3.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = area3.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo76.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo76.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo76.xr;
                                        var var1797: Float;
                                        var1797 = cx29 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = area3.relativeTo;
                                        var1792 = var1797 * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    var e3Cx13: Int;
                                    e3Cx13 = e3.cx;
                                    var e3Cx14: Float;
                                    e3Cx14 = e3.cx;
                                    var e3Xr7: Float;
                                    e3Xr7 = e3.xr;
                                    var var1809: Float;
                                    var1809 = e3Cx14 + e3.xr;
                                    var widPx21: Float;
                                    widPx21 = area3.widPx;
                                    var var1815: Float;
                                    var1815 = var1792 + area3.widPx * 0.5;
                                    var e3Radius8: Float;
                                    e3Radius8 = e3.radius;
                                    var50 = var1809 * 24.0 < var1815 + e3.radius * 0.75;
                                } else {
                                    var50 = false;
                                }
                                var var1877: Bool;
                                if (var50) {
                                    var var1822: Float;
                                    if (area3.relativeTo == null) {
                                        var1822 = area3.y;
                                    } else {
                                        var relativeTo78: Entity;
                                        relativeTo78 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = area3.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo79.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo79.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo79.yr;
                                            var var1836: Float;
                                            var1836 = cy51 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = area3.relativeTo;
                                            var1822 = var1836 * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = area3.relativeTo;
                                            var cy52: Int;
                                            cy52 = relativeTo81.cy;
                                            var cy53: Float;
                                            cy53 = relativeTo81.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo81.yr;
                                            var var1850: Float;
                                            var1850 = cy53 + relativeTo81.yr;
                                            var hei14: Float;
                                            hei14 = relativeTo81.hei;
                                            var1822 = var1850 * 24.0 - relativeTo81.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var e3Cy11: Int;
                                    e3Cy11 = e3.cy;
                                    var e3Cy12: Float;
                                    e3Cy12 = e3.cy;
                                    var e3Yr6: Float;
                                    e3Yr6 = e3.yr;
                                    var var1864: Float;
                                    var1864 = (e3Cy12 + e3.yr) * 24.0;
                                    var e3Hei10: Float;
                                    e3Hei10 = e3.hei;
                                    var var1868: Float;
                                    var1868 = var1864 - e3.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = area3.heiPx;
                                    var var1872: Float;
                                    var1872 = var1822 - area3.heiPx * 0.5;
                                    var e3Radius9: Float;
                                    e3Radius9 = e3.radius;
                                    var1877 = var1868 >= var1872 - e3.radius * 0.75;
                                } else {
                                    var1877 = false;
                                }
                                if (var1877) {
                                    var var1880: Float;
                                    if (area3.relativeTo == null) {
                                        var1880 = area3.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = area3.relativeTo;
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = area3.relativeTo;
                                            var cy54: Int;
                                            cy54 = relativeTo83.cy;
                                            var cy55: Float;
                                            cy55 = relativeTo83.cy;
                                            var yr28: Float;
                                            yr28 = relativeTo83.yr;
                                            var var1894: Float;
                                            var1894 = cy55 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = area3.relativeTo;
                                            var1880 = var1894 * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = area3.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo85.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo85.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo85.yr;
                                            var var1908: Float;
                                            var1908 = cy57 + relativeTo85.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo85.hei;
                                            var1880 = var1908 * 24.0 - relativeTo85.hei * 0.5 + area3.y;
                                        }
                                    }
                                    var e3Cy13: Int;
                                    e3Cy13 = e3.cy;
                                    var e3Cy14: Float;
                                    e3Cy14 = e3.cy;
                                    var e3Yr7: Float;
                                    e3Yr7 = e3.yr;
                                    var var1922: Float;
                                    var1922 = (e3Cy14 + e3.yr) * 24.0;
                                    var e3Hei11: Float;
                                    e3Hei11 = e3.hei;
                                    var var1926: Float;
                                    var1926 = var1922 - e3.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = area3.heiPx;
                                    var var1930: Float;
                                    var1930 = var1880 + area3.heiPx * 0.5;
                                    var e3Radius10: Float;
                                    e3Radius10 = e3.radius;
                                    var1311 = var1926 < var1930 + e3.radius * 0.75;
                                } else {
                                    var1311 = false;
                                }
                            }
                        }
                    } else {
                        var1311 = false;
                    }
                } else {
                    var1311 = false;
                }
                if (var1311) {
                    var curX2: Float;
                    curX2 = this.curX;
                    var var1941: Int;
                    var1941 = Std.int(this.curX / 24.0);
                    var curY2: Float;
                    curY2 = this.curY;
                    var50 = e3.sightCheckCase(var1941, Std.int((this.curY - 5.0) / 24.0) - 2, false, null);
                } else {
                    var50 = false;
                }
                if (var50) {
                    var owner6: Entity;
                    owner6 = this.owner;
                    var item9: tool.InventItem;
                    item9 = this.item;
                    var var1953: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem7.byId;
                            item10._itemData = dataItem7.byId.get(var25);
                        }
                        var1953 = item10._itemData;
                    }
                    var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props2 = var1953.props;
                    var propsDps: Dynamic;
                    propsDps = var1953.props.dps;
                    var50 = false;
                    var var1979: Float;
                    if (propsDps == null) {
                        var1979 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1979 = cast(propsDps, Float);
                            case TBool:
                                var1979 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var87):
                                if (var87 != hl.types.ArrayBase) {
                                    if (var87 != String) {
                                        var1979 = 0.0;
                                    } else {
                                        var var2098: String;
                                        if (propsDps == null) {
                                            var2098 = null;
                                        } else {
                                            var2098 = Std.string(propsDps);
                                        }
                                        var25 = var2098.substr(1, 999);
                                        var1979 = cast(Std.parseInt("0x" + var25), Int);
                                    }
                                } else {
                                    var var90: Array<Float>;
                                    var90 = propsDps;
                                    if (var90.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1997: Float;
                                            var1997 = var90[0];
                                            var var2006: Float;
                                            if (null == null) {
                                                var2006 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = null.seed;
                                                var var2011: Float;
                                                var2011 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var2011;
                                                var2006 = 0.9 + ((Std.int(var2011) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var2024: Float;
                                            var2024 = var1997 * var2006;
                                            var typeof3: Type.ValueType;
                                            typeof3 = Type.typeof(var90[0]);
                                            var var92: Type.ValueType;
                                            var92 = Type.ValueType.TInt;
                                            var var2037: Float;
                                            if (typeof3 == var92) {
                                                var2037 = Std.int((var2024 > 0.0 ? var2024 + 0.5 : (var2024 < 0.0 ? var2024 - 0.5 : 0.0)));
                                            } else {
                                                var2037 = var2024;
                                            }
                                            var1979 = var2037;
                                        } else {
                                            var1979 = var90[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1979 = (var90[0] + var90[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var2055: Float;
                                                var2055 = var90[0];
                                                var1979 = var2055 + Math.random() * (var90[1] - var2055);
                                            } else {
                                                var var2071: Float;
                                                var2071 = var90[0];
                                                var seed3: Float;
                                                seed3 = null.seed;
                                                var var2079: Float;
                                                var2079 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var2079;
                                                var1979 = var2071 + ((Std.int(var2079) & 1073741823) : Int) % 10007 / 10007.0 * (var90[1] - var2071);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1979 = 0.0;
                        }
                    }
                    var var93: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem8.byId;
                            item11._itemData = dataItem8.byId.get(var25);
                        }
                        var93 = item11._itemData;
                    }
                    var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props3 = var93.props;
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, var1979 * cast(var93.props.tick, Float));
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e3);
                    if (a.isSuccess()) {
                        var dx3: Float;
                        dx3 = this.dx;
                        var var2138: Float;
                        var2138 = this.dx * 0.4;
                        this.dx = var2138;
                        var dir2: Int;
                        dir2 = this.dir;
                        var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                                var byId5: haxe.ds.StringMap<Dynamic>;
                                byId5 = dataItem9.byId;
                                item12._itemData = dataItem9.byId.get(var25);
                            }
                            var95 = item12._itemData;
                        }
                        var var2163: Float;
                        var2163 = dir2;
                        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                        props4 = var95.props;
                        var propsBump: Float;
                        propsBump = cast(var95.props.bump, Float);
                        var random2: Float;
                        random2 = Math.random();
                        e3.bump(var2163 * propsBump * (0.75 + random2 * 0.25), 0.0, null);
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
            var var2189: Float = Math.ffloor(var2180 * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(-1929379840);
            if (get5 != null && var2189 < get5.frames && false) {
            } else {
                if (var2189 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd5.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd5.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var2189;
                    } else {
                        var cdInst3: tool.Cooldown.CdInst;
                        cdInst3 = new tool.Cooldown.CdInst(-1929379840, var2189);
                        cd5.fastCheck.set(-1929379840, cdInst3);
                        cd5.cdList.push(cdInst3);
                    }
                }
            }
            var2184 = false;
        }
        if (!var2184) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var area4: tool.Area;
                area4 = this.area;
                var var2224: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area4.isCircle) {
                            var var2226: Float;
                            if (area4.relativeTo == null) {
                                var2226 = area4.x;
                            } else {
                                var relativeTo86: Entity;
                                relativeTo86 = area4.relativeTo;
                                var cx30: Int;
                                cx30 = relativeTo86.cx;
                                var cx31: Float;
                                cx31 = relativeTo86.cx;
                                var xr16: Float;
                                xr16 = relativeTo86.xr;
                                var var2233: Float;
                                var2233 = (cx31 + relativeTo86.xr) * 24.0;
                                var relativeTo87: Entity;
                                relativeTo87 = area4.relativeTo;
                                var2226 = var2233 + area4.x * area4.relativeTo.dir;
                            }
                            var eCx15: Int;
                            eCx15 = e.cx;
                            var eCx16: Float;
                            eCx16 = e.cx;
                            var eXr8: Float;
                            eXr8 = e.xr;
                            var var2244: Float;
                            var2244 = (eCx16 + e.xr) * 24.0;
                            var eRadius11: Float;
                            eRadius11 = e.radius;
                            var var2246: Float;
                            var2246 = var2244 - e.radius;
                            var widPx22: Float;
                            widPx22 = area4.widPx;
                            var var2289: Bool;
                            if (var2226 >= var2246 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var2258: Float;
                                if (area4.relativeTo == null) {
                                    var2258 = area4.x;
                                } else {
                                    var relativeTo88: Entity;
                                    relativeTo88 = area4.relativeTo;
                                    var cx32: Int;
                                    cx32 = relativeTo88.cx;
                                    var cx33: Float;
                                    cx33 = relativeTo88.cx;
                                    var xr17: Float;
                                    xr17 = relativeTo88.xr;
                                    var var2265: Float;
                                    var2265 = (cx33 + relativeTo88.xr) * 24.0;
                                    var relativeTo89: Entity;
                                    relativeTo89 = area4.relativeTo;
                                    var2258 = var2265 + area4.x * area4.relativeTo.dir;
                                }
                                var eCx17: Int;
                                eCx17 = e.cx;
                                var eCx18: Float;
                                eCx18 = e.cx;
                                var eXr9: Float;
                                eXr9 = e.xr;
                                var var2276: Float;
                                var2276 = (eCx18 + e.xr) * 24.0;
                                var eRadius12: Float;
                                eRadius12 = e.radius;
                                var var2278: Float;
                                var2278 = var2276 + e.radius;
                                var widPx23: Float;
                                widPx23 = area4.widPx;
                                var2289 = var2258 < var2278 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2289 = false;
                            }
                            var var2350: Bool;
                            if (var2289) {
                                var var2291: Float;
                                if (area4.relativeTo == null) {
                                    var2291 = area4.y;
                                } else {
                                    var relativeTo90: Entity;
                                    relativeTo90 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var relativeTo91: Entity;
                                        relativeTo91 = area4.relativeTo;
                                        var cy58: Int;
                                        cy58 = relativeTo91.cy;
                                        var cy59: Float;
                                        cy59 = relativeTo91.cy;
                                        var yr30: Float;
                                        yr30 = relativeTo91.yr;
                                        var var2307: Float;
                                        var2307 = (cy59 + relativeTo91.yr) * 24.0;
                                        var relativeTo92: Entity;
                                        relativeTo92 = area4.relativeTo;
                                        var2291 = var2307 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var relativeTo93: Entity;
                                        relativeTo93 = area4.relativeTo;
                                        var cy60: Int;
                                        cy60 = relativeTo93.cy;
                                        var cy61: Float;
                                        cy61 = relativeTo93.cy;
                                        var yr31: Float;
                                        yr31 = relativeTo93.yr;
                                        var var2320: Float;
                                        var2320 = (cy61 + relativeTo93.yr) * 24.0;
                                        var hei16: Float;
                                        hei16 = relativeTo93.hei;
                                        var2291 = var2320 - relativeTo93.hei * 0.5 + area4.y;
                                    }
                                }
                                var eCy15: Int;
                                eCy15 = e.cy;
                                var eCy16: Float;
                                eCy16 = e.cy;
                                var eYr8: Float;
                                eYr8 = e.yr;
                                var var2331: Float;
                                var2331 = (eCy16 + e.yr) * 24.0;
                                var eHei12: Float;
                                eHei12 = e.hei;
                                var var2335: Float;
                                var2335 = var2331 - e.hei * 0.5;
                                var eHei13: Float;
                                eHei13 = e.hei;
                                var var2339: Float;
                                var2339 = var2335 - e.hei * 0.5;
                                var widPx24: Float;
                                widPx24 = area4.widPx;
                                var2350 = var2291 >= var2339 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2350 = false;
                            }
                            if (var2350) {
                                var var2352: Float;
                                if (area4.relativeTo == null) {
                                    var2352 = area4.y;
                                } else {
                                    var relativeTo94: Entity;
                                    relativeTo94 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var relativeTo95: Entity;
                                        relativeTo95 = area4.relativeTo;
                                        var cy62: Int;
                                        cy62 = relativeTo95.cy;
                                        var cy63: Float;
                                        cy63 = relativeTo95.cy;
                                        var yr32: Float;
                                        yr32 = relativeTo95.yr;
                                        var var2368: Float;
                                        var2368 = (cy63 + relativeTo95.yr) * 24.0;
                                        var relativeTo96: Entity;
                                        relativeTo96 = area4.relativeTo;
                                        var2352 = var2368 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var relativeTo97: Entity;
                                        relativeTo97 = area4.relativeTo;
                                        var cy64: Int;
                                        cy64 = relativeTo97.cy;
                                        var cy65: Float;
                                        cy65 = relativeTo97.cy;
                                        var yr33: Float;
                                        yr33 = relativeTo97.yr;
                                        var var2381: Float;
                                        var2381 = (cy65 + relativeTo97.yr) * 24.0;
                                        var hei17: Float;
                                        hei17 = relativeTo97.hei;
                                        var2352 = var2381 - relativeTo97.hei * 0.5 + area4.y;
                                    }
                                }
                                var eCy17: Int;
                                eCy17 = e.cy;
                                var eCy18: Float;
                                eCy18 = e.cy;
                                var eYr9: Float;
                                eYr9 = e.yr;
                                var var2392: Float;
                                var2392 = (eCy18 + e.yr) * 24.0;
                                var eHei14: Float;
                                eHei14 = e.hei;
                                var var2396: Float;
                                var2396 = var2392 - e.hei * 0.5;
                                var eHei15: Float;
                                eHei15 = e.hei;
                                var var2400: Float;
                                var2400 = var2396 + e.hei * 0.5;
                                var widPx25: Float;
                                widPx25 = area4.widPx;
                                var2224 = var2352 < var2400 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2224 = false;
                            }
                        } else {
                            var var2414: Float;
                            if (area4.relativeTo == null) {
                                var2414 = area4.x;
                            } else {
                                var relativeTo98: Entity;
                                relativeTo98 = area4.relativeTo;
                                var cx34: Int;
                                cx34 = relativeTo98.cx;
                                var cx35: Float;
                                cx35 = relativeTo98.cx;
                                var xr18: Float;
                                xr18 = relativeTo98.xr;
                                var var2421: Float;
                                var2421 = (cx35 + relativeTo98.xr) * 24.0;
                                var relativeTo99: Entity;
                                relativeTo99 = area4.relativeTo;
                                var2414 = var2421 + area4.x * area4.relativeTo.dir;
                            }
                            var eCx19: Int;
                            eCx19 = e.cx;
                            var eCx20: Float;
                            eCx20 = e.cx;
                            var eXr10: Float;
                            eXr10 = e.xr;
                            var var2432: Float;
                            var2432 = (eCx20 + e.xr) * 24.0;
                            var eRadius13: Float;
                            eRadius13 = e.radius;
                            var var2434: Float;
                            var2434 = var2432 - e.radius;
                            var widPx26: Float;
                            widPx26 = area4.widPx;
                            var var2465: Bool;
                            if (var2414 >= var2434 - area4.widPx * 0.5) {
                                var var2440: Float;
                                if (area4.relativeTo == null) {
                                    var2440 = area4.x;
                                } else {
                                    var relativeTo100: Entity;
                                    relativeTo100 = area4.relativeTo;
                                    var cx36: Int;
                                    cx36 = relativeTo100.cx;
                                    var cx37: Float;
                                    cx37 = relativeTo100.cx;
                                    var xr19: Float;
                                    xr19 = relativeTo100.xr;
                                    var var2447: Float;
                                    var2447 = (cx37 + relativeTo100.xr) * 24.0;
                                    var relativeTo101: Entity;
                                    relativeTo101 = area4.relativeTo;
                                    var2440 = var2447 + area4.x * area4.relativeTo.dir;
                                }
                                var eCx21: Int;
                                eCx21 = e.cx;
                                var eCx22: Float;
                                eCx22 = e.cx;
                                var eXr11: Float;
                                eXr11 = e.xr;
                                var var2458: Float;
                                var2458 = (eCx22 + e.xr) * 24.0;
                                var eRadius14: Float;
                                eRadius14 = e.radius;
                                var var2460: Float;
                                var2460 = var2458 + e.radius;
                                var widPx27: Float;
                                widPx27 = area4.widPx;
                                var2465 = var2440 < var2460 + area4.widPx * 0.5;
                            } else {
                                var2465 = false;
                            }
                            var var2520: Bool;
                            if (var2465) {
                                var var2467: Float;
                                if (area4.relativeTo == null) {
                                    var2467 = area4.y;
                                } else {
                                    var relativeTo102: Entity;
                                    relativeTo102 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var relativeTo103: Entity;
                                        relativeTo103 = area4.relativeTo;
                                        var cy66: Int;
                                        cy66 = relativeTo103.cy;
                                        var cy67: Float;
                                        cy67 = relativeTo103.cy;
                                        var yr34: Float;
                                        yr34 = relativeTo103.yr;
                                        var var2483: Float;
                                        var2483 = (cy67 + relativeTo103.yr) * 24.0;
                                        var relativeTo104: Entity;
                                        relativeTo104 = area4.relativeTo;
                                        var2467 = var2483 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var relativeTo105: Entity;
                                        relativeTo105 = area4.relativeTo;
                                        var cy68: Int;
                                        cy68 = relativeTo105.cy;
                                        var cy69: Float;
                                        cy69 = relativeTo105.cy;
                                        var yr35: Float;
                                        yr35 = relativeTo105.yr;
                                        var var2496: Float;
                                        var2496 = (cy69 + relativeTo105.yr) * 24.0;
                                        var hei18: Float;
                                        hei18 = relativeTo105.hei;
                                        var2467 = var2496 - relativeTo105.hei * 0.5 + area4.y;
                                    }
                                }
                                var eCy19: Int;
                                eCy19 = e.cy;
                                var eCy20: Float;
                                eCy20 = e.cy;
                                var eYr10: Float;
                                eYr10 = e.yr;
                                var var2507: Float;
                                var2507 = (eCy20 + e.yr) * 24.0;
                                var eHei16: Float;
                                eHei16 = e.hei;
                                var var2511: Float;
                                var2511 = var2507 - e.hei * 0.5;
                                var eHei17: Float;
                                eHei17 = e.hei;
                                var var2515: Float;
                                var2515 = var2511 - e.hei * 0.5;
                                var heiPx10: Float;
                                heiPx10 = area4.heiPx;
                                var2520 = var2467 >= var2515 - area4.heiPx * 0.5;
                            } else {
                                var2520 = false;
                            }
                            if (var2520) {
                                var var2522: Float;
                                if (area4.relativeTo == null) {
                                    var2522 = area4.y;
                                } else {
                                    var relativeTo106: Entity;
                                    relativeTo106 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var relativeTo107: Entity;
                                        relativeTo107 = area4.relativeTo;
                                        var cy70: Int;
                                        cy70 = relativeTo107.cy;
                                        var cy71: Float;
                                        cy71 = relativeTo107.cy;
                                        var yr36: Float;
                                        yr36 = relativeTo107.yr;
                                        var var2538: Float;
                                        var2538 = (cy71 + relativeTo107.yr) * 24.0;
                                        var relativeTo108: Entity;
                                        relativeTo108 = area4.relativeTo;
                                        var2522 = var2538 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var relativeTo109: Entity;
                                        relativeTo109 = area4.relativeTo;
                                        var cy72: Int;
                                        cy72 = relativeTo109.cy;
                                        var cy73: Float;
                                        cy73 = relativeTo109.cy;
                                        var yr37: Float;
                                        yr37 = relativeTo109.yr;
                                        var var2551: Float;
                                        var2551 = (cy73 + relativeTo109.yr) * 24.0;
                                        var hei19: Float;
                                        hei19 = relativeTo109.hei;
                                        var2522 = var2551 - relativeTo109.hei * 0.5 + area4.y;
                                    }
                                }
                                var eCy21: Int;
                                eCy21 = e.cy;
                                var eCy22: Float;
                                eCy22 = e.cy;
                                var eYr11: Float;
                                eYr11 = e.yr;
                                var var2562: Float;
                                var2562 = (eCy22 + e.yr) * 24.0;
                                var eHei18: Float;
                                eHei18 = e.hei;
                                var var2566: Float;
                                var2566 = var2562 - e.hei * 0.5;
                                var eHei19: Float;
                                eHei19 = e.hei;
                                var var2570: Float;
                                var2570 = var2566 + e.hei * 0.5;
                                var heiPx11: Float;
                                heiPx11 = area4.heiPx;
                                var2224 = var2522 < var2570 + area4.heiPx * 0.5;
                            } else {
                                var2224 = false;
                            }
                        }
                    } else {
                        if (area4.isCircle) {
                            var var2579: Float;
                            if (area4.relativeTo == null) {
                                var2579 = area4.x;
                            } else {
                                var relativeTo110: Entity;
                                relativeTo110 = area4.relativeTo;
                                var cx38: Int;
                                cx38 = relativeTo110.cx;
                                var cx39: Float;
                                cx39 = relativeTo110.cx;
                                var xr20: Float;
                                xr20 = relativeTo110.xr;
                                var var2584: Float;
                                var2584 = cx39 + relativeTo110.xr;
                                var relativeTo111: Entity;
                                relativeTo111 = area4.relativeTo;
                                var2579 = var2584 * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var var2595: Float;
                            if (area4.relativeTo == null) {
                                var2595 = area4.y;
                            } else {
                                var relativeTo112: Entity;
                                relativeTo112 = area4.relativeTo;
                                if (area4.relativeTo.affects[0].length > 0) {
                                    var relativeTo113: Entity;
                                    relativeTo113 = area4.relativeTo;
                                    var cy74: Int;
                                    cy74 = relativeTo113.cy;
                                    var cy75: Float;
                                    cy75 = relativeTo113.cy;
                                    var yr38: Float;
                                    yr38 = relativeTo113.yr;
                                    var var2609: Float;
                                    var2609 = cy75 + relativeTo113.yr;
                                    var relativeTo114: Entity;
                                    relativeTo114 = area4.relativeTo;
                                    var2595 = var2609 * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                } else {
                                    var relativeTo115: Entity;
                                    relativeTo115 = area4.relativeTo;
                                    var cy76: Int;
                                    cy76 = relativeTo115.cy;
                                    var cy77: Float;
                                    cy77 = relativeTo115.cy;
                                    var yr39: Float;
                                    yr39 = relativeTo115.yr;
                                    var var2623: Float;
                                    var2623 = cy77 + relativeTo115.yr;
                                    var hei20: Float;
                                    hei20 = relativeTo115.hei;
                                    var2595 = var2623 * 24.0 - relativeTo115.hei * 0.5 + area4.y;
                                }
                            }
                            var eCx23: Int;
                            eCx23 = e.cx;
                            var eCx24: Float;
                            eCx24 = e.cx;
                            var eXr12: Float;
                            eXr12 = e.xr;
                            var var2637: Float;
                            var2637 = (eCx24 + e.xr) * 24.0;
                            var eCy23: Int;
                            eCy23 = e.cy;
                            var eCy24: Float;
                            eCy24 = e.cy;
                            var eYr12: Float;
                            eYr12 = e.yr;
                            var var2643: Float;
                            var2643 = (eCy24 + e.yr) * 24.0;
                            var eHei20: Float;
                            eHei20 = e.hei;
                            var var2647: Float;
                            var2647 = var2643 - e.hei * 0.5;
                            var widPx28: Float;
                            widPx28 = area4.widPx;
                            var var2661: Float;
                            var2661 = area4.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius15: Float;
                            eRadius15 = e.radius;
                            var var2663: Float;
                            var2663 = var2661 + e.radius;
                            var widPx29: Float;
                            widPx29 = area4.widPx;
                            var var2665: Float;
                            var2665 = area4.widPx / 24.0;
                            var eRadius16: Float;
                            eRadius16 = e.radius;
                            var2224 = (var2579 - var2637) * (var2579 - var2637) + (var2595 - var2647) * (var2595 - var2647) <= var2663 * (var2665 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var2675: Float;
                            if (area4.relativeTo == null) {
                                var2675 = area4.x;
                            } else {
                                var relativeTo116: Entity;
                                relativeTo116 = area4.relativeTo;
                                var cx40: Int;
                                cx40 = relativeTo116.cx;
                                var cx41: Float;
                                cx41 = relativeTo116.cx;
                                var xr21: Float;
                                xr21 = relativeTo116.xr;
                                var var2680: Float;
                                var2680 = cx41 + relativeTo116.xr;
                                var relativeTo117: Entity;
                                relativeTo117 = area4.relativeTo;
                                var2675 = var2680 * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var eCx25: Int;
                            eCx25 = e.cx;
                            var eCx26: Float;
                            eCx26 = e.cx;
                            var eXr13: Float;
                            eXr13 = e.xr;
                            var var2694: Float;
                            var2694 = (eCx26 + e.xr) * 24.0;
                            var widPx30: Float;
                            widPx30 = area4.widPx;
                            var var2698: Float;
                            var2698 = var2675 - area4.widPx * 0.5;
                            var eRadius17: Float;
                            eRadius17 = e.radius;
                            var var2733: Bool;
                            if (var2694 >= var2698 - e.radius * 0.75) {
                                var var2705: Float;
                                if (area4.relativeTo == null) {
                                    var2705 = area4.x;
                                } else {
                                    var relativeTo118: Entity;
                                    relativeTo118 = area4.relativeTo;
                                    var cx42: Int;
                                    cx42 = relativeTo118.cx;
                                    var cx43: Float;
                                    cx43 = relativeTo118.cx;
                                    var xr22: Float;
                                    xr22 = relativeTo118.xr;
                                    var var2710: Float;
                                    var2710 = cx43 + relativeTo118.xr;
                                    var relativeTo119: Entity;
                                    relativeTo119 = area4.relativeTo;
                                    var2705 = var2710 * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                var eCx27: Int;
                                eCx27 = e.cx;
                                var eCx28: Float;
                                eCx28 = e.cx;
                                var eXr14: Float;
                                eXr14 = e.xr;
                                var var2722: Float;
                                var2722 = eCx28 + e.xr;
                                var widPx31: Float;
                                widPx31 = area4.widPx;
                                var var2728: Float;
                                var2728 = var2705 + area4.widPx * 0.5;
                                var eRadius18: Float;
                                eRadius18 = e.radius;
                                var2733 = var2722 * 24.0 < var2728 + e.radius * 0.75;
                            } else {
                                var2733 = false;
                            }
                            var var2791: Bool;
                            if (var2733) {
                                var var2736: Float;
                                if (area4.relativeTo == null) {
                                    var2736 = area4.y;
                                } else {
                                    var relativeTo120: Entity;
                                    relativeTo120 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var relativeTo121: Entity;
                                        relativeTo121 = area4.relativeTo;
                                        var cy78: Int;
                                        cy78 = relativeTo121.cy;
                                        var cy79: Float;
                                        cy79 = relativeTo121.cy;
                                        var yr40: Float;
                                        yr40 = relativeTo121.yr;
                                        var var2750: Float;
                                        var2750 = cy79 + relativeTo121.yr;
                                        var relativeTo122: Entity;
                                        relativeTo122 = area4.relativeTo;
                                        var2736 = var2750 * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var relativeTo123: Entity;
                                        relativeTo123 = area4.relativeTo;
                                        var cy80: Int;
                                        cy80 = relativeTo123.cy;
                                        var cy81: Float;
                                        cy81 = relativeTo123.cy;
                                        var yr41: Float;
                                        yr41 = relativeTo123.yr;
                                        var var2764: Float;
                                        var2764 = cy81 + relativeTo123.yr;
                                        var hei21: Float;
                                        hei21 = relativeTo123.hei;
                                        var2736 = var2764 * 24.0 - relativeTo123.hei * 0.5 + area4.y;
                                    }
                                }
                                var eCy25: Int;
                                eCy25 = e.cy;
                                var eCy26: Float;
                                eCy26 = e.cy;
                                var eYr13: Float;
                                eYr13 = e.yr;
                                var var2778: Float;
                                var2778 = (eCy26 + e.yr) * 24.0;
                                var eHei21: Float;
                                eHei21 = e.hei;
                                var var2782: Float;
                                var2782 = var2778 - e.hei * 0.5;
                                var heiPx12: Float;
                                heiPx12 = area4.heiPx;
                                var var2786: Float;
                                var2786 = var2736 - area4.heiPx * 0.5;
                                var eRadius19: Float;
                                eRadius19 = e.radius;
                                var2791 = var2782 >= var2786 - e.radius * 0.75;
                            } else {
                                var2791 = false;
                            }
                            if (var2791) {
                                var var2794: Float;
                                if (area4.relativeTo == null) {
                                    var2794 = area4.y;
                                } else {
                                    var relativeTo124: Entity;
                                    relativeTo124 = area4.relativeTo;
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var relativeTo125: Entity;
                                        relativeTo125 = area4.relativeTo;
                                        var cy82: Int;
                                        cy82 = relativeTo125.cy;
                                        var cy83: Float;
                                        cy83 = relativeTo125.cy;
                                        var yr42: Float;
                                        yr42 = relativeTo125.yr;
                                        var var2808: Float;
                                        var2808 = cy83 + relativeTo125.yr;
                                        var relativeTo126: Entity;
                                        relativeTo126 = area4.relativeTo;
                                        var2794 = var2808 * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var relativeTo127: Entity;
                                        relativeTo127 = area4.relativeTo;
                                        var cy84: Int;
                                        cy84 = relativeTo127.cy;
                                        var cy85: Float;
                                        cy85 = relativeTo127.cy;
                                        var yr43: Float;
                                        yr43 = relativeTo127.yr;
                                        var var2822: Float;
                                        var2822 = cy85 + relativeTo127.yr;
                                        var hei22: Float;
                                        hei22 = relativeTo127.hei;
                                        var2794 = var2822 * 24.0 - relativeTo127.hei * 0.5 + area4.y;
                                    }
                                }
                                var eCy27: Int;
                                eCy27 = e.cy;
                                var eCy28: Float;
                                eCy28 = e.cy;
                                var eYr14: Float;
                                eYr14 = e.yr;
                                var var2836: Float;
                                var2836 = (eCy28 + e.yr) * 24.0;
                                var eHei22: Float;
                                eHei22 = e.hei;
                                var var2840: Float;
                                var2840 = var2836 - e.hei * 0.5;
                                var heiPx13: Float;
                                heiPx13 = area4.heiPx;
                                var var2844: Float;
                                var2844 = var2794 + area4.heiPx * 0.5;
                                var eRadius20: Float;
                                eRadius20 = e.radius;
                                var2224 = var2840 < var2844 + e.radius * 0.75;
                            } else {
                                var2224 = false;
                            }
                        }
                    }
                } else {
                    var2224 = false;
                }
                if (var2224 && this.owner.isOpponent(e)) {
                    e.block(true);
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var area5: tool.Area;
                area5 = this.area;
                var var2867: Bool;
                if (e2.life > 0 && !e2.destroyed) {
                    if (e2.useRectHitbox) {
                        if (area5.isCircle) {
                            var var2869: Float;
                            if (area5.relativeTo == null) {
                                var2869 = area5.x;
                            } else {
                                var relativeTo128: Entity;
                                relativeTo128 = area5.relativeTo;
                                var cx44: Int;
                                cx44 = relativeTo128.cx;
                                var cx45: Float;
                                cx45 = relativeTo128.cx;
                                var xr23: Float;
                                xr23 = relativeTo128.xr;
                                var var2876: Float;
                                var2876 = (cx45 + relativeTo128.xr) * 24.0;
                                var relativeTo129: Entity;
                                relativeTo129 = area5.relativeTo;
                                var2869 = var2876 + area5.x * area5.relativeTo.dir;
                            }
                            var e2Cx: Int;
                            e2Cx = e2.cx;
                            var e2Cx2: Float;
                            e2Cx2 = e2.cx;
                            var e2Xr: Float;
                            e2Xr = e2.xr;
                            var var2887: Float;
                            var2887 = (e2Cx2 + e2.xr) * 24.0;
                            var e2Radius: Float;
                            e2Radius = e2.radius;
                            var var2889: Float;
                            var2889 = var2887 - e2.radius;
                            var widPx32: Float;
                            widPx32 = area5.widPx;
                            var var2932: Bool;
                            if (var2869 >= var2889 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var2901: Float;
                                if (area5.relativeTo == null) {
                                    var2901 = area5.x;
                                } else {
                                    var relativeTo130: Entity;
                                    relativeTo130 = area5.relativeTo;
                                    var cx46: Int;
                                    cx46 = relativeTo130.cx;
                                    var cx47: Float;
                                    cx47 = relativeTo130.cx;
                                    var xr24: Float;
                                    xr24 = relativeTo130.xr;
                                    var var2908: Float;
                                    var2908 = (cx47 + relativeTo130.xr) * 24.0;
                                    var relativeTo131: Entity;
                                    relativeTo131 = area5.relativeTo;
                                    var2901 = var2908 + area5.x * area5.relativeTo.dir;
                                }
                                var e2Cx3: Int;
                                e2Cx3 = e2.cx;
                                var e2Cx4: Float;
                                e2Cx4 = e2.cx;
                                var e2Xr2: Float;
                                e2Xr2 = e2.xr;
                                var var2919: Float;
                                var2919 = (e2Cx4 + e2.xr) * 24.0;
                                var e2Radius2: Float;
                                e2Radius2 = e2.radius;
                                var var2921: Float;
                                var2921 = var2919 + e2.radius;
                                var widPx33: Float;
                                widPx33 = area5.widPx;
                                var2932 = var2901 < var2921 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2932 = false;
                            }
                            var var2993: Bool;
                            if (var2932) {
                                var var2934: Float;
                                if (area5.relativeTo == null) {
                                    var2934 = area5.y;
                                } else {
                                    var relativeTo132: Entity;
                                    relativeTo132 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var relativeTo133: Entity;
                                        relativeTo133 = area5.relativeTo;
                                        var cy86: Int;
                                        cy86 = relativeTo133.cy;
                                        var cy87: Float;
                                        cy87 = relativeTo133.cy;
                                        var yr44: Float;
                                        yr44 = relativeTo133.yr;
                                        var var2950: Float;
                                        var2950 = (cy87 + relativeTo133.yr) * 24.0;
                                        var relativeTo134: Entity;
                                        relativeTo134 = area5.relativeTo;
                                        var2934 = var2950 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var relativeTo135: Entity;
                                        relativeTo135 = area5.relativeTo;
                                        var cy88: Int;
                                        cy88 = relativeTo135.cy;
                                        var cy89: Float;
                                        cy89 = relativeTo135.cy;
                                        var yr45: Float;
                                        yr45 = relativeTo135.yr;
                                        var var2963: Float;
                                        var2963 = (cy89 + relativeTo135.yr) * 24.0;
                                        var hei23: Float;
                                        hei23 = relativeTo135.hei;
                                        var2934 = var2963 - relativeTo135.hei * 0.5 + area5.y;
                                    }
                                }
                                var e2Cy: Int;
                                e2Cy = e2.cy;
                                var e2Cy2: Float;
                                e2Cy2 = e2.cy;
                                var e2Yr: Float;
                                e2Yr = e2.yr;
                                var var2974: Float;
                                var2974 = (e2Cy2 + e2.yr) * 24.0;
                                var e2Hei: Float;
                                e2Hei = e2.hei;
                                var var2978: Float;
                                var2978 = var2974 - e2.hei * 0.5;
                                var e2Hei2: Float;
                                e2Hei2 = e2.hei;
                                var var2982: Float;
                                var2982 = var2978 - e2.hei * 0.5;
                                var widPx34: Float;
                                widPx34 = area5.widPx;
                                var2993 = var2934 >= var2982 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2993 = false;
                            }
                            if (var2993) {
                                var var2995: Float;
                                if (area5.relativeTo == null) {
                                    var2995 = area5.y;
                                } else {
                                    var relativeTo136: Entity;
                                    relativeTo136 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var relativeTo137: Entity;
                                        relativeTo137 = area5.relativeTo;
                                        var cy90: Int;
                                        cy90 = relativeTo137.cy;
                                        var cy91: Float;
                                        cy91 = relativeTo137.cy;
                                        var yr46: Float;
                                        yr46 = relativeTo137.yr;
                                        var var3011: Float;
                                        var3011 = (cy91 + relativeTo137.yr) * 24.0;
                                        var relativeTo138: Entity;
                                        relativeTo138 = area5.relativeTo;
                                        var2995 = var3011 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var relativeTo139: Entity;
                                        relativeTo139 = area5.relativeTo;
                                        var cy92: Int;
                                        cy92 = relativeTo139.cy;
                                        var cy93: Float;
                                        cy93 = relativeTo139.cy;
                                        var yr47: Float;
                                        yr47 = relativeTo139.yr;
                                        var var3024: Float;
                                        var3024 = (cy93 + relativeTo139.yr) * 24.0;
                                        var hei24: Float;
                                        hei24 = relativeTo139.hei;
                                        var2995 = var3024 - relativeTo139.hei * 0.5 + area5.y;
                                    }
                                }
                                var e2Cy3: Int;
                                e2Cy3 = e2.cy;
                                var e2Cy4: Float;
                                e2Cy4 = e2.cy;
                                var e2Yr2: Float;
                                e2Yr2 = e2.yr;
                                var var3035: Float;
                                var3035 = (e2Cy4 + e2.yr) * 24.0;
                                var e2Hei3: Float;
                                e2Hei3 = e2.hei;
                                var var3039: Float;
                                var3039 = var3035 - e2.hei * 0.5;
                                var e2Hei4: Float;
                                e2Hei4 = e2.hei;
                                var var3043: Float;
                                var3043 = var3039 + e2.hei * 0.5;
                                var widPx35: Float;
                                widPx35 = area5.widPx;
                                var2867 = var2995 < var3043 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var2867 = false;
                            }
                        } else {
                            var var3057: Float;
                            if (area5.relativeTo == null) {
                                var3057 = area5.x;
                            } else {
                                var relativeTo140: Entity;
                                relativeTo140 = area5.relativeTo;
                                var cx48: Int;
                                cx48 = relativeTo140.cx;
                                var cx49: Float;
                                cx49 = relativeTo140.cx;
                                var xr25: Float;
                                xr25 = relativeTo140.xr;
                                var var3064: Float;
                                var3064 = (cx49 + relativeTo140.xr) * 24.0;
                                var relativeTo141: Entity;
                                relativeTo141 = area5.relativeTo;
                                var3057 = var3064 + area5.x * area5.relativeTo.dir;
                            }
                            var e2Cx5: Int;
                            e2Cx5 = e2.cx;
                            var e2Cx6: Float;
                            e2Cx6 = e2.cx;
                            var e2Xr3: Float;
                            e2Xr3 = e2.xr;
                            var var3075: Float;
                            var3075 = (e2Cx6 + e2.xr) * 24.0;
                            var e2Radius3: Float;
                            e2Radius3 = e2.radius;
                            var var3077: Float;
                            var3077 = var3075 - e2.radius;
                            var widPx36: Float;
                            widPx36 = area5.widPx;
                            var var3108: Bool;
                            if (var3057 >= var3077 - area5.widPx * 0.5) {
                                var var3083: Float;
                                if (area5.relativeTo == null) {
                                    var3083 = area5.x;
                                } else {
                                    var relativeTo142: Entity;
                                    relativeTo142 = area5.relativeTo;
                                    var cx50: Int;
                                    cx50 = relativeTo142.cx;
                                    var cx51: Float;
                                    cx51 = relativeTo142.cx;
                                    var xr26: Float;
                                    xr26 = relativeTo142.xr;
                                    var var3090: Float;
                                    var3090 = (cx51 + relativeTo142.xr) * 24.0;
                                    var relativeTo143: Entity;
                                    relativeTo143 = area5.relativeTo;
                                    var3083 = var3090 + area5.x * area5.relativeTo.dir;
                                }
                                var e2Cx7: Int;
                                e2Cx7 = e2.cx;
                                var e2Cx8: Float;
                                e2Cx8 = e2.cx;
                                var e2Xr4: Float;
                                e2Xr4 = e2.xr;
                                var var3101: Float;
                                var3101 = (e2Cx8 + e2.xr) * 24.0;
                                var e2Radius4: Float;
                                e2Radius4 = e2.radius;
                                var var3103: Float;
                                var3103 = var3101 + e2.radius;
                                var widPx37: Float;
                                widPx37 = area5.widPx;
                                var3108 = var3083 < var3103 + area5.widPx * 0.5;
                            } else {
                                var3108 = false;
                            }
                            var var3163: Bool;
                            if (var3108) {
                                var var3110: Float;
                                if (area5.relativeTo == null) {
                                    var3110 = area5.y;
                                } else {
                                    var relativeTo144: Entity;
                                    relativeTo144 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var relativeTo145: Entity;
                                        relativeTo145 = area5.relativeTo;
                                        var cy94: Int;
                                        cy94 = relativeTo145.cy;
                                        var cy95: Float;
                                        cy95 = relativeTo145.cy;
                                        var yr48: Float;
                                        yr48 = relativeTo145.yr;
                                        var var3126: Float;
                                        var3126 = (cy95 + relativeTo145.yr) * 24.0;
                                        var relativeTo146: Entity;
                                        relativeTo146 = area5.relativeTo;
                                        var3110 = var3126 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var relativeTo147: Entity;
                                        relativeTo147 = area5.relativeTo;
                                        var cy96: Int;
                                        cy96 = relativeTo147.cy;
                                        var cy97: Float;
                                        cy97 = relativeTo147.cy;
                                        var yr49: Float;
                                        yr49 = relativeTo147.yr;
                                        var var3139: Float;
                                        var3139 = (cy97 + relativeTo147.yr) * 24.0;
                                        var hei25: Float;
                                        hei25 = relativeTo147.hei;
                                        var3110 = var3139 - relativeTo147.hei * 0.5 + area5.y;
                                    }
                                }
                                var e2Cy5: Int;
                                e2Cy5 = e2.cy;
                                var e2Cy6: Float;
                                e2Cy6 = e2.cy;
                                var e2Yr3: Float;
                                e2Yr3 = e2.yr;
                                var var3150: Float;
                                var3150 = (e2Cy6 + e2.yr) * 24.0;
                                var e2Hei5: Float;
                                e2Hei5 = e2.hei;
                                var var3154: Float;
                                var3154 = var3150 - e2.hei * 0.5;
                                var e2Hei6: Float;
                                e2Hei6 = e2.hei;
                                var var3158: Float;
                                var3158 = var3154 - e2.hei * 0.5;
                                var heiPx14: Float;
                                heiPx14 = area5.heiPx;
                                var3163 = var3110 >= var3158 - area5.heiPx * 0.5;
                            } else {
                                var3163 = false;
                            }
                            if (var3163) {
                                var var3165: Float;
                                if (area5.relativeTo == null) {
                                    var3165 = area5.y;
                                } else {
                                    var relativeTo148: Entity;
                                    relativeTo148 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var relativeTo149: Entity;
                                        relativeTo149 = area5.relativeTo;
                                        var cy98: Int;
                                        cy98 = relativeTo149.cy;
                                        var cy99: Float;
                                        cy99 = relativeTo149.cy;
                                        var yr50: Float;
                                        yr50 = relativeTo149.yr;
                                        var var3181: Float;
                                        var3181 = (cy99 + relativeTo149.yr) * 24.0;
                                        var relativeTo150: Entity;
                                        relativeTo150 = area5.relativeTo;
                                        var3165 = var3181 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var relativeTo151: Entity;
                                        relativeTo151 = area5.relativeTo;
                                        var cy100: Int;
                                        cy100 = relativeTo151.cy;
                                        var cy101: Float;
                                        cy101 = relativeTo151.cy;
                                        var yr51: Float;
                                        yr51 = relativeTo151.yr;
                                        var var3194: Float;
                                        var3194 = (cy101 + relativeTo151.yr) * 24.0;
                                        var hei26: Float;
                                        hei26 = relativeTo151.hei;
                                        var3165 = var3194 - relativeTo151.hei * 0.5 + area5.y;
                                    }
                                }
                                var e2Cy7: Int;
                                e2Cy7 = e2.cy;
                                var e2Cy8: Float;
                                e2Cy8 = e2.cy;
                                var e2Yr4: Float;
                                e2Yr4 = e2.yr;
                                var var3205: Float;
                                var3205 = (e2Cy8 + e2.yr) * 24.0;
                                var e2Hei7: Float;
                                e2Hei7 = e2.hei;
                                var var3209: Float;
                                var3209 = var3205 - e2.hei * 0.5;
                                var e2Hei8: Float;
                                e2Hei8 = e2.hei;
                                var var3213: Float;
                                var3213 = var3209 + e2.hei * 0.5;
                                var heiPx15: Float;
                                heiPx15 = area5.heiPx;
                                var2867 = var3165 < var3213 + area5.heiPx * 0.5;
                            } else {
                                var2867 = false;
                            }
                        }
                    } else {
                        if (area5.isCircle) {
                            var var3222: Float;
                            if (area5.relativeTo == null) {
                                var3222 = area5.x;
                            } else {
                                var relativeTo152: Entity;
                                relativeTo152 = area5.relativeTo;
                                var cx52: Int;
                                cx52 = relativeTo152.cx;
                                var cx53: Float;
                                cx53 = relativeTo152.cx;
                                var xr27: Float;
                                xr27 = relativeTo152.xr;
                                var var3227: Float;
                                var3227 = cx53 + relativeTo152.xr;
                                var relativeTo153: Entity;
                                relativeTo153 = area5.relativeTo;
                                var3222 = var3227 * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var var3238: Float;
                            if (area5.relativeTo == null) {
                                var3238 = area5.y;
                            } else {
                                var relativeTo154: Entity;
                                relativeTo154 = area5.relativeTo;
                                if (area5.relativeTo.affects[0].length > 0) {
                                    var relativeTo155: Entity;
                                    relativeTo155 = area5.relativeTo;
                                    var cy102: Int;
                                    cy102 = relativeTo155.cy;
                                    var cy103: Float;
                                    cy103 = relativeTo155.cy;
                                    var yr52: Float;
                                    yr52 = relativeTo155.yr;
                                    var var3252: Float;
                                    var3252 = cy103 + relativeTo155.yr;
                                    var relativeTo156: Entity;
                                    relativeTo156 = area5.relativeTo;
                                    var3238 = var3252 * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                } else {
                                    var relativeTo157: Entity;
                                    relativeTo157 = area5.relativeTo;
                                    var cy104: Int;
                                    cy104 = relativeTo157.cy;
                                    var cy105: Float;
                                    cy105 = relativeTo157.cy;
                                    var yr53: Float;
                                    yr53 = relativeTo157.yr;
                                    var var3266: Float;
                                    var3266 = cy105 + relativeTo157.yr;
                                    var hei27: Float;
                                    hei27 = relativeTo157.hei;
                                    var3238 = var3266 * 24.0 - relativeTo157.hei * 0.5 + area5.y;
                                }
                            }
                            var e2Cx9: Int;
                            e2Cx9 = e2.cx;
                            var e2Cx10: Float;
                            e2Cx10 = e2.cx;
                            var e2Xr5: Float;
                            e2Xr5 = e2.xr;
                            var var3280: Float;
                            var3280 = (e2Cx10 + e2.xr) * 24.0;
                            var e2Cy9: Int;
                            e2Cy9 = e2.cy;
                            var e2Cy10: Float;
                            e2Cy10 = e2.cy;
                            var e2Yr5: Float;
                            e2Yr5 = e2.yr;
                            var var3286: Float;
                            var3286 = (e2Cy10 + e2.yr) * 24.0;
                            var e2Hei9: Float;
                            e2Hei9 = e2.hei;
                            var var3290: Float;
                            var3290 = var3286 - e2.hei * 0.5;
                            var widPx38: Float;
                            widPx38 = area5.widPx;
                            var var3304: Float;
                            var3304 = area5.widPx / 24.0 * 24.0 * 0.5;
                            var e2Radius5: Float;
                            e2Radius5 = e2.radius;
                            var var3306: Float;
                            var3306 = var3304 + e2.radius;
                            var widPx39: Float;
                            widPx39 = area5.widPx;
                            var var3309: Float;
                            var3309 = area5.widPx / 24.0;
                            var e2Radius6: Float;
                            e2Radius6 = e2.radius;
                            var2867 = (var3222 - var3280) * (var3222 - var3280) + (var3238 - var3290) * (var3238 - var3290) <= var3306 * (var3309 * 24.0 * 0.5 + e2.radius);
                        } else {
                            var var3319: Float;
                            if (area5.relativeTo == null) {
                                var3319 = area5.x;
                            } else {
                                var relativeTo158: Entity;
                                relativeTo158 = area5.relativeTo;
                                var cx54: Int;
                                cx54 = relativeTo158.cx;
                                var cx55: Float;
                                cx55 = relativeTo158.cx;
                                var xr28: Float;
                                xr28 = relativeTo158.xr;
                                var var3324: Float;
                                var3324 = cx55 + relativeTo158.xr;
                                var relativeTo159: Entity;
                                relativeTo159 = area5.relativeTo;
                                var3319 = var3324 * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var e2Cx11: Int;
                            e2Cx11 = e2.cx;
                            var e2Cx12: Float;
                            e2Cx12 = e2.cx;
                            var e2Xr6: Float;
                            e2Xr6 = e2.xr;
                            var var3338: Float;
                            var3338 = (e2Cx12 + e2.xr) * 24.0;
                            var widPx40: Float;
                            widPx40 = area5.widPx;
                            var var3342: Float;
                            var3342 = var3319 - area5.widPx * 0.5;
                            var e2Radius7: Float;
                            e2Radius7 = e2.radius;
                            var var3377: Bool;
                            if (var3338 >= var3342 - e2.radius * 0.75) {
                                var var3349: Float;
                                if (area5.relativeTo == null) {
                                    var3349 = area5.x;
                                } else {
                                    var relativeTo160: Entity;
                                    relativeTo160 = area5.relativeTo;
                                    var cx56: Int;
                                    cx56 = relativeTo160.cx;
                                    var cx57: Float;
                                    cx57 = relativeTo160.cx;
                                    var xr29: Float;
                                    xr29 = relativeTo160.xr;
                                    var var3354: Float;
                                    var3354 = cx57 + relativeTo160.xr;
                                    var relativeTo161: Entity;
                                    relativeTo161 = area5.relativeTo;
                                    var3349 = var3354 * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                var e2Cx13: Int;
                                e2Cx13 = e2.cx;
                                var e2Cx14: Float;
                                e2Cx14 = e2.cx;
                                var e2Xr7: Float;
                                e2Xr7 = e2.xr;
                                var var3366: Float;
                                var3366 = e2Cx14 + e2.xr;
                                var widPx41: Float;
                                widPx41 = area5.widPx;
                                var var3372: Float;
                                var3372 = var3349 + area5.widPx * 0.5;
                                var e2Radius8: Float;
                                e2Radius8 = e2.radius;
                                var3377 = var3366 * 24.0 < var3372 + e2.radius * 0.75;
                            } else {
                                var3377 = false;
                            }
                            var var3435: Bool;
                            if (var3377) {
                                var var3380: Float;
                                if (area5.relativeTo == null) {
                                    var3380 = area5.y;
                                } else {
                                    var relativeTo162: Entity;
                                    relativeTo162 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var relativeTo163: Entity;
                                        relativeTo163 = area5.relativeTo;
                                        var cy106: Int;
                                        cy106 = relativeTo163.cy;
                                        var cy107: Float;
                                        cy107 = relativeTo163.cy;
                                        var yr54: Float;
                                        yr54 = relativeTo163.yr;
                                        var var3394: Float;
                                        var3394 = cy107 + relativeTo163.yr;
                                        var relativeTo164: Entity;
                                        relativeTo164 = area5.relativeTo;
                                        var3380 = var3394 * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var relativeTo165: Entity;
                                        relativeTo165 = area5.relativeTo;
                                        var cy108: Int;
                                        cy108 = relativeTo165.cy;
                                        var cy109: Float;
                                        cy109 = relativeTo165.cy;
                                        var yr55: Float;
                                        yr55 = relativeTo165.yr;
                                        var var3408: Float;
                                        var3408 = cy109 + relativeTo165.yr;
                                        var hei28: Float;
                                        hei28 = relativeTo165.hei;
                                        var3380 = var3408 * 24.0 - relativeTo165.hei * 0.5 + area5.y;
                                    }
                                }
                                var e2Cy11: Int;
                                e2Cy11 = e2.cy;
                                var e2Cy12: Float;
                                e2Cy12 = e2.cy;
                                var e2Yr6: Float;
                                e2Yr6 = e2.yr;
                                var var3422: Float;
                                var3422 = (e2Cy12 + e2.yr) * 24.0;
                                var e2Hei10: Float;
                                e2Hei10 = e2.hei;
                                var var3426: Float;
                                var3426 = var3422 - e2.hei * 0.5;
                                var heiPx16: Float;
                                heiPx16 = area5.heiPx;
                                var var3430: Float;
                                var3430 = var3380 - area5.heiPx * 0.5;
                                var e2Radius9: Float;
                                e2Radius9 = e2.radius;
                                var3435 = var3426 >= var3430 - e2.radius * 0.75;
                            } else {
                                var3435 = false;
                            }
                            if (var3435) {
                                var var3438: Float;
                                if (area5.relativeTo == null) {
                                    var3438 = area5.y;
                                } else {
                                    var relativeTo166: Entity;
                                    relativeTo166 = area5.relativeTo;
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var relativeTo167: Entity;
                                        relativeTo167 = area5.relativeTo;
                                        var cy110: Int;
                                        cy110 = relativeTo167.cy;
                                        var cy111: Float;
                                        cy111 = relativeTo167.cy;
                                        var yr56: Float;
                                        yr56 = relativeTo167.yr;
                                        var var3452: Float;
                                        var3452 = cy111 + relativeTo167.yr;
                                        var relativeTo168: Entity;
                                        relativeTo168 = area5.relativeTo;
                                        var3438 = var3452 * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var relativeTo169: Entity;
                                        relativeTo169 = area5.relativeTo;
                                        var cy112: Int;
                                        cy112 = relativeTo169.cy;
                                        var cy113: Float;
                                        cy113 = relativeTo169.cy;
                                        var yr57: Float;
                                        yr57 = relativeTo169.yr;
                                        var var3466: Float;
                                        var3466 = cy113 + relativeTo169.yr;
                                        var hei29: Float;
                                        hei29 = relativeTo169.hei;
                                        var3438 = var3466 * 24.0 - relativeTo169.hei * 0.5 + area5.y;
                                    }
                                }
                                var e2Cy13: Int;
                                e2Cy13 = e2.cy;
                                var e2Cy14: Float;
                                e2Cy14 = e2.cy;
                                var e2Yr7: Float;
                                e2Yr7 = e2.yr;
                                var var3480: Float;
                                var3480 = (e2Cy14 + e2.yr) * 24.0;
                                var e2Hei11: Float;
                                e2Hei11 = e2.hei;
                                var var3484: Float;
                                var3484 = var3480 - e2.hei * 0.5;
                                var heiPx17: Float;
                                heiPx17 = area5.heiPx;
                                var var3488: Float;
                                var3488 = var3438 + area5.heiPx * 0.5;
                                var e2Radius10: Float;
                                e2Radius10 = e2.radius;
                                var2867 = var3484 < var3488 + e2.radius * 0.75;
                            } else {
                                var2867 = false;
                            }
                        }
                    }
                } else {
                    var2867 = false;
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
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = sharkWItem._itemData;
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
