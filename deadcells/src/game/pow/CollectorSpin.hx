// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;

class CollectorSpin extends Power {
    public static var icons: Array<tool.CPoint> = [new tool.CPoint(24, 4), new tool.CPoint(25, 4), new tool.CPoint(26, 4), new tool.CPoint(24, 5), new tool.CPoint(25, 5), new tool.CPoint(26, 5), new tool.CPoint(27, 5)];
    public static function getCellsNeeded(): Int {
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("CollectorSpin");
        if (pow.CollectorSpin.getTierDamage() >= cast(inf.props.uses, Int)) {
            return (cast(inf.props.uses, Int) : Int) - 1;
        }
        return pow.CollectorSpin.getTierDamage();
    }

    public static function getTierDamage(): Int {
        var ret: Int = 0;
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.cd == null) {
            return ret;
        }
        for (i in 1...cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.uses, Int) + 1) {
            if (pr.Game.ME.hero.cd.fastCheck.exists(-2002780160 | (i & 2097151))) {
                ret = i;
            }
        }
        return ret;
    }

    public static function getTimeLeft(): Float {
        var ret: Float = 0.0;
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.cd == null) {
            return ret;
        }
        var var7: Int = 1;
        var var29: Int = cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.uses, Int) + 1;
        for (i in var7...var29) {
            var var31: pr.Game;
            var31 = pr.Game.ME;
            var hero2: en.Hero;
            hero2 = var31.hero;
            var heroCd: tool.Cooldown;
            heroCd = var31.hero.cd;
            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
            fastCheck2 = heroCd.fastCheck;
            if (heroCd.fastCheck.exists(-2002780160 | (i & 2097151))) {
                var get2: tool.Cooldown.CdInst;
                get2 = pr.Game.ME.hero.cd.fastCheck.get(-2002780160 | (i & 2097151));
                var var5: Float;
                if (get2 == null) {
                    var5 = 0.0;
                } else {
                    var5 = get2.frames;
                }
                ret = var5 / pr.Game.ME.hero.cd.baseFps;
            }
        }
        return ret;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(pow.CollectorSpin);

    public var firstCast: Bool;
    public var fxTick: Int;

    public function new(o: Entity, i: tool.InventItem) {
        this.fxTick = 0;
        this.firstCast = false;
        super(o, i);
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        i.getCountdown = __anon_33856;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = (cast this.owner : en.Hero).getGlowColorsData();
        var var14: Null<Int> = tool.Cooldown.Weapon.WEAPON_GLOW_KEY;
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var20: String;
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1021):
                        var20 = enumParam1021;
                    case Active(enumParam1022):
                        var20 = enumParam1022;
                    case Talisman(enumParam1023):
                        var20 = enumParam1023;
                    case BagItem(enumParam1024):
                        var20 = enumParam1024;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam1025):
                        var20 = enumParam1025;
                    case PreciousLoot(enumParam1026):
                        var20 = enumParam1026;
                    case Meta(enumParam1027):
                        var20 = enumParam1027;
                    case Perk(enumParam1028):
                        var20 = enumParam1028;
                    case Skin(enumParam1029):
                        var20 = enumParam1029;
                    case Head(enumParam1030):
                        var20 = enumParam1030;
                    case Aspect(enumParam1031):
                        var20 = enumParam1031;
                    case BossRushStatueUnlock(enumParam1032):
                        var20 = enumParam1032;
                }
                item3._itemData = dataItem.byId.get(var20);
            }
            var15 = item3._itemData;
        }
        var var25: Int;
        if (var15.props.color == null) {
            var25 = 16777215;
        } else {
            var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var26 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam1033):
                            var20 = enumParam1033;
                        case Active(enumParam1034):
                            var20 = enumParam1034;
                        case Talisman(enumParam1035):
                            var20 = enumParam1035;
                        case BagItem(enumParam1036):
                            var20 = enumParam1036;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1037):
                            var20 = enumParam1037;
                        case PreciousLoot(enumParam1038):
                            var20 = enumParam1038;
                        case Meta(enumParam1039):
                            var20 = enumParam1039;
                        case Perk(enumParam1040):
                            var20 = enumParam1040;
                        case Skin(enumParam1041):
                            var20 = enumParam1041;
                        case Head(enumParam1042):
                            var20 = enumParam1042;
                        case Aspect(enumParam1043):
                            var20 = enumParam1043;
                        case BossRushStatueUnlock(enumParam1044):
                            var20 = enumParam1044;
                    }
                    item4._itemData = dataItem2.byId.get(var20);
                }
                var26 = item4._itemData;
            }
            var25 = cast(var26.props.color, Int);
        }
        colorsData.push({ key: var14, inner: var25 });
        this.owner.setGlowDatas(colorsData, null);
        if (tierDamage == 0) {
            this.firstCast = true;
            super.setDurationS(99999.0);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var145: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var145 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam1045):
                            var20 = enumParam1045;
                        case Active(enumParam1046):
                            var20 = enumParam1046;
                        case Talisman(enumParam1047):
                            var20 = enumParam1047;
                        case BagItem(enumParam1048):
                            var20 = enumParam1048;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1049):
                            var20 = enumParam1049;
                        case PreciousLoot(enumParam1050):
                            var20 = enumParam1050;
                        case Meta(enumParam1051):
                            var20 = enumParam1051;
                        case Perk(enumParam1052):
                            var20 = enumParam1052;
                        case Skin(enumParam1053):
                            var20 = enumParam1053;
                        case Head(enumParam1054):
                            var20 = enumParam1054;
                        case Aspect(enumParam1055):
                            var20 = enumParam1055;
                        case BossRushStatueUnlock(enumParam1056):
                            var20 = enumParam1056;
                    }
                    item5._itemData = dataItem3.byId.get(var20);
                }
                var145 = item5._itemData;
            }
            var propsCastTime: Null<Float> = var145.props.castTime;
            var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var35 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam1057):
                            var20 = enumParam1057;
                        case Active(enumParam1058):
                            var20 = enumParam1058;
                        case Talisman(enumParam1059):
                            var20 = enumParam1059;
                        case BagItem(enumParam1060):
                            var20 = enumParam1060;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1061):
                            var20 = enumParam1061;
                        case PreciousLoot(enumParam1062):
                            var20 = enumParam1062;
                        case Meta(enumParam1063):
                            var20 = enumParam1063;
                        case Perk(enumParam1064):
                            var20 = enumParam1064;
                        case Skin(enumParam1065):
                            var20 = enumParam1065;
                        case Head(enumParam1066):
                            var20 = enumParam1066;
                        case Aspect(enumParam1067):
                            var20 = enumParam1067;
                        case BossRushStatueUnlock(enumParam1068):
                            var20 = enumParam1068;
                    }
                    item6._itemData = dataItem4.byId.get(var20);
                }
                var35 = item6._itemData;
            }
            var var200: Float = Math.ffloor((cast(propsCastTime, Float) + cast(var35.props.duration, Float)) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd.fastCheck.get(-2002780159);
            if (get3 != null && var200 < get3.frames && false) {
            } else {
                if (var200 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var200;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(-2002780159, var200);
                        ownerCd.fastCheck.set(-2002780159, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var var219: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var219 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var kind6: tool.InventItemKind;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam1069):
                            var20 = enumParam1069;
                        case Active(enumParam1070):
                            var20 = enumParam1070;
                        case Talisman(enumParam1071):
                            var20 = enumParam1071;
                        case BagItem(enumParam1072):
                            var20 = enumParam1072;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1073):
                            var20 = enumParam1073;
                        case PreciousLoot(enumParam1074):
                            var20 = enumParam1074;
                        case Meta(enumParam1075):
                            var20 = enumParam1075;
                        case Perk(enumParam1076):
                            var20 = enumParam1076;
                        case Skin(enumParam1077):
                            var20 = enumParam1077;
                        case Head(enumParam1078):
                            var20 = enumParam1078;
                        case Aspect(enumParam1079):
                            var20 = enumParam1079;
                        case BossRushStatueUnlock(enumParam1080):
                            var20 = enumParam1080;
                    }
                    item7._itemData = dataItem5.byId.get(var20);
                }
                var219 = item7._itemData;
            }
            var propsCastTime2: Null<Float> = var219.props.castTime;
            var var245: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var245 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam1081):
                            var20 = enumParam1081;
                        case Active(enumParam1082):
                            var20 = enumParam1082;
                        case Talisman(enumParam1083):
                            var20 = enumParam1083;
                        case BagItem(enumParam1084):
                            var20 = enumParam1084;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1085):
                            var20 = enumParam1085;
                        case PreciousLoot(enumParam1086):
                            var20 = enumParam1086;
                        case Meta(enumParam1087):
                            var20 = enumParam1087;
                        case Perk(enumParam1088):
                            var20 = enumParam1088;
                        case Skin(enumParam1089):
                            var20 = enumParam1089;
                        case Head(enumParam1090):
                            var20 = enumParam1090;
                        case Aspect(enumParam1091):
                            var20 = enumParam1091;
                        case BossRushStatueUnlock(enumParam1092):
                            var20 = enumParam1092;
                    }
                    item8._itemData = dataItem6.byId.get(var20);
                }
                var245 = item8._itemData;
            }
            owner3.setAffectS(62, cast(propsCastTime2, Float) + cast(var245.props.duration, Float) + 1.0);
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var var45: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var45 = null;
            } else {
                var item9: tool.InventItem;
                item9 = this.item;
                if (item9._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem7 = Data.item;
                    var kind8: tool.InventItemKind;
                    kind8 = item9.kind;
                    switch (kind8) {
                        case Weapon(enumParam1093):
                            var20 = enumParam1093;
                        case Active(enumParam1094):
                            var20 = enumParam1094;
                        case Talisman(enumParam1095):
                            var20 = enumParam1095;
                        case BagItem(enumParam1096):
                            var20 = enumParam1096;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1097):
                            var20 = enumParam1097;
                        case PreciousLoot(enumParam1098):
                            var20 = enumParam1098;
                        case Meta(enumParam1099):
                            var20 = enumParam1099;
                        case Perk(enumParam1100):
                            var20 = enumParam1100;
                        case Skin(enumParam1101):
                            var20 = enumParam1101;
                        case Head(enumParam1102):
                            var20 = enumParam1102;
                        case Aspect(enumParam1103):
                            var20 = enumParam1103;
                        case BossRushStatueUnlock(enumParam1104):
                            var20 = enumParam1104;
                    }
                    item9._itemData = dataItem7.byId.get(var20);
                }
                var45 = item9._itemData;
            }
            var propsCastTime3: Null<Float> = var45.props.castTime;
            var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var46 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                if (item10._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem8 = Data.item;
                    var kind9: tool.InventItemKind;
                    kind9 = item10.kind;
                    switch (kind9) {
                        case Weapon(enumParam1105):
                            var20 = enumParam1105;
                        case Active(enumParam1106):
                            var20 = enumParam1106;
                        case Talisman(enumParam1107):
                            var20 = enumParam1107;
                        case BagItem(enumParam1108):
                            var20 = enumParam1108;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1109):
                            var20 = enumParam1109;
                        case PreciousLoot(enumParam1110):
                            var20 = enumParam1110;
                        case Meta(enumParam1111):
                            var20 = enumParam1111;
                        case Perk(enumParam1112):
                            var20 = enumParam1112;
                        case Skin(enumParam1113):
                            var20 = enumParam1113;
                        case Head(enumParam1114):
                            var20 = enumParam1114;
                        case Aspect(enumParam1115):
                            var20 = enumParam1115;
                        case BossRushStatueUnlock(enumParam1116):
                            var20 = enumParam1116;
                    }
                    item10._itemData = dataItem8.byId.get(var20);
                }
                var46 = item10._itemData;
            }
            owner2.setAffectS(13, cast(propsCastTime3, Float) + cast(var46.props.duration, Float) + 1.0);
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var var49: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var49 = null;
            } else {
                var item11: tool.InventItem;
                item11 = this.item;
                if (item11._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem9 = Data.item;
                    var kind10: tool.InventItemKind;
                    kind10 = item11.kind;
                    switch (kind10) {
                        case Weapon(enumParam1117):
                            var20 = enumParam1117;
                        case Active(enumParam1118):
                            var20 = enumParam1118;
                        case Talisman(enumParam1119):
                            var20 = enumParam1119;
                        case BagItem(enumParam1120):
                            var20 = enumParam1120;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1121):
                            var20 = enumParam1121;
                        case PreciousLoot(enumParam1122):
                            var20 = enumParam1122;
                        case Meta(enumParam1123):
                            var20 = enumParam1123;
                        case Perk(enumParam1124):
                            var20 = enumParam1124;
                        case Skin(enumParam1125):
                            var20 = enumParam1125;
                        case Head(enumParam1126):
                            var20 = enumParam1126;
                        case Aspect(enumParam1127):
                            var20 = enumParam1127;
                        case BossRushStatueUnlock(enumParam1128):
                            var20 = enumParam1128;
                    }
                    item11._itemData = dataItem9.byId.get(var20);
                }
                var49 = item11._itemData;
            }
            var propsCastTime4: Null<Float> = var49.props.castTime;
            var var50: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var50 = null;
            } else {
                var item12: tool.InventItem;
                item12 = this.item;
                if (item12._itemData == null) {
                    var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem10 = Data.item;
                    var kind11: tool.InventItemKind;
                    kind11 = item12.kind;
                    switch (kind11) {
                        case Weapon(enumParam1129):
                            var20 = enumParam1129;
                        case Active(enumParam1130):
                            var20 = enumParam1130;
                        case Talisman(enumParam1131):
                            var20 = enumParam1131;
                        case BagItem(enumParam1132):
                            var20 = enumParam1132;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1133):
                            var20 = enumParam1133;
                        case PreciousLoot(enumParam1134):
                            var20 = enumParam1134;
                        case Meta(enumParam1135):
                            var20 = enumParam1135;
                        case Perk(enumParam1136):
                            var20 = enumParam1136;
                        case Skin(enumParam1137):
                            var20 = enumParam1137;
                        case Head(enumParam1138):
                            var20 = enumParam1138;
                        case Aspect(enumParam1139):
                            var20 = enumParam1139;
                        case BossRushStatueUnlock(enumParam1140):
                            var20 = enumParam1140;
                    }
                    item12._itemData = dataItem10.byId.get(var20);
                }
                var50 = item12._itemData;
            }
            var var399: Float = Math.ffloor((cast(propsCastTime4, Float) + cast(var50.props.duration, Float) + 1.0) * cd3.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd2.fastCheck.get(1264582656);
            if (get4 != null && var399 < get4.frames && false) {
            } else {
                if (var399 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd2.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd2.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var399;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(1264582656, var399);
                        cd2.fastCheck.set(1264582656, cdInst2);
                        cd2.cdList.push(cdInst2);
                    }
                }
            }
            var owner4: en.Hero = (cast this.owner : en.Hero);
            var var422: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var422 = null;
            } else {
                var item13: tool.InventItem;
                item13 = this.item;
                if (item13._itemData == null) {
                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem11 = Data.item;
                    var kind12: tool.InventItemKind;
                    kind12 = item13.kind;
                    switch (kind12) {
                        case Weapon(enumParam1141):
                            var20 = enumParam1141;
                        case Active(enumParam1142):
                            var20 = enumParam1142;
                        case Talisman(enumParam1143):
                            var20 = enumParam1143;
                        case BagItem(enumParam1144):
                            var20 = enumParam1144;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1145):
                            var20 = enumParam1145;
                        case PreciousLoot(enumParam1146):
                            var20 = enumParam1146;
                        case Meta(enumParam1147):
                            var20 = enumParam1147;
                        case Perk(enumParam1148):
                            var20 = enumParam1148;
                        case Skin(enumParam1149):
                            var20 = enumParam1149;
                        case Head(enumParam1150):
                            var20 = enumParam1150;
                        case Aspect(enumParam1151):
                            var20 = enumParam1151;
                        case BossRushStatueUnlock(enumParam1152):
                            var20 = enumParam1152;
                    }
                    item13._itemData = dataItem11.byId.get(var20);
                }
                var422 = item13._itemData;
            }
            owner4.lockControlsS(cast(var422.props.castTime, Float));
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_collector_spin_charge2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var var458: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var458 = null;
            } else {
                var item14: tool.InventItem;
                item14 = this.item;
                if (item14._itemData == null) {
                    var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem12 = Data.item;
                    var kind13: tool.InventItemKind;
                    kind13 = item14.kind;
                    switch (kind13) {
                        case Weapon(enumParam1153):
                            var20 = enumParam1153;
                        case Active(enumParam1154):
                            var20 = enumParam1154;
                        case Talisman(enumParam1155):
                            var20 = enumParam1155;
                        case BagItem(enumParam1156):
                            var20 = enumParam1156;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1157):
                            var20 = enumParam1157;
                        case PreciousLoot(enumParam1158):
                            var20 = enumParam1158;
                        case Meta(enumParam1159):
                            var20 = enumParam1159;
                        case Perk(enumParam1160):
                            var20 = enumParam1160;
                        case Skin(enumParam1161):
                            var20 = enumParam1161;
                        case Head(enumParam1162):
                            var20 = enumParam1162;
                        case Aspect(enumParam1163):
                            var20 = enumParam1163;
                        case BossRushStatueUnlock(enumParam1164):
                            var20 = enumParam1164;
                    }
                    item14._itemData = dataItem12.byId.get(var20);
                }
                var458 = item14._itemData;
            }
            var var490: Float = Math.ffloor(cast(var458.props.castTime, Float) * cd5.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(-1967128576);
            if (get5 != null && var490 < get5.frames && false) {
            } else {
                if (var490 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd4.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var490;
                    } else {
                        var cdInst3: tool.Cooldown.CdInst;
                        cdInst3 = new tool.Cooldown.CdInst(-1967128576, var490);
                        cd4.fastCheck.set(-1967128576, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            (cast this.owner : en.Hero).spr.get_anim().play("atkSpinStart", null, null).onEnd(function() {
        if (this.cd.fastCheck.exists(-1967128576)) {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._unsetK(-1967128576);
            var lAudio2: LevelAudio = this.owner._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_spin_release2.wav", hxd.res.Sound) : hxd.res.Sound);
            var var19: (Void -> Bool) = (__anon_33858).bind(this.owner.hasAffect);
            lAudio2.playEvent(loadCache2, cast 1, null, null).holdWhile(var19, true, 0.5, null);
        }
    });
        } else {
            (cast this.owner : en.Hero).substractCells(pow.CollectorSpin.getCellsNeeded(), true);
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var get6: tool.Cooldown.CdInst = ownerCd3.fastCheck.get(-2002780160 | (tierDamage & 2097151));
            if (get6 != null) {
                ownerCd3.cdList.remove(get6);
                get6.frames = 0.0;
                ownerCd3.fastCheck.remove(get6.k);
            }
            var var535: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var535 = null;
            } else {
                var item15: tool.InventItem;
                item15 = this.item;
                if (item15._itemData == null) {
                    var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem13 = Data.item;
                    var kind14: tool.InventItemKind;
                    kind14 = item15.kind;
                    switch (kind14) {
                        case Weapon(enumParam1165):
                            var20 = enumParam1165;
                        case Active(enumParam1166):
                            var20 = enumParam1166;
                        case Talisman(enumParam1167):
                            var20 = enumParam1167;
                        case BagItem(enumParam1168):
                            var20 = enumParam1168;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1169):
                            var20 = enumParam1169;
                        case PreciousLoot(enumParam1170):
                            var20 = enumParam1170;
                        case Meta(enumParam1171):
                            var20 = enumParam1171;
                        case Perk(enumParam1172):
                            var20 = enumParam1172;
                        case Skin(enumParam1173):
                            var20 = enumParam1173;
                        case Head(enumParam1174):
                            var20 = enumParam1174;
                        case Aspect(enumParam1175):
                            var20 = enumParam1175;
                        case BossRushStatueUnlock(enumParam1176):
                            var20 = enumParam1176;
                    }
                    item15._itemData = dataItem13.byId.get(var20);
                }
                var535 = item15._itemData;
            }
            if (tierDamage < cast(var535.props.uses, Int)) {
                tierDamage++;
            }
            var ownerCd4: tool.Cooldown = this.owner.cd;
            var var566: Int = -2002780160 | (tierDamage & 2097151);
            var ownerCd5: tool.Cooldown = this.owner.cd;
            var var570: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var570 = null;
            } else {
                var item16: tool.InventItem;
                item16 = this.item;
                if (item16._itemData == null) {
                    var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem14 = Data.item;
                    var kind15: tool.InventItemKind;
                    kind15 = item16.kind;
                    switch (kind15) {
                        case Weapon(enumParam1177):
                            var20 = enumParam1177;
                        case Active(enumParam1178):
                            var20 = enumParam1178;
                        case Talisman(enumParam1179):
                            var20 = enumParam1179;
                        case BagItem(enumParam1180):
                            var20 = enumParam1180;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1181):
                            var20 = enumParam1181;
                        case PreciousLoot(enumParam1182):
                            var20 = enumParam1182;
                        case Meta(enumParam1183):
                            var20 = enumParam1183;
                        case Perk(enumParam1184):
                            var20 = enumParam1184;
                        case Skin(enumParam1185):
                            var20 = enumParam1185;
                        case Head(enumParam1186):
                            var20 = enumParam1186;
                        case Aspect(enumParam1187):
                            var20 = enumParam1187;
                        case BossRushStatueUnlock(enumParam1188):
                            var20 = enumParam1188;
                    }
                    item16._itemData = dataItem14.byId.get(var20);
                }
                var570 = item16._itemData;
            }
            var var603: Float = Math.ffloor((timeLeft + cast(var570.props.duration, Float)) * ownerCd5.baseFps * 1000.0) / 1000.0;
            var get7: tool.Cooldown.CdInst = ownerCd4.fastCheck.get(var566);
            if (get7 != null && var603 < get7.frames && false) {
            } else {
                if (var603 <= 0.0 && get7 != null) {
                    if (get7 != null) {
                        ownerCd4.cdList.remove(get7);
                        get7.frames = 0.0;
                        ownerCd4.fastCheck.remove(get7.k);
                    }
                } else {
                    if (get7 != null) {
                        get7.frames = var603;
                    } else {
                        var cdInst4: tool.Cooldown.CdInst;
                        cdInst4 = new tool.Cooldown.CdInst(var566, var603);
                        ownerCd4.fastCheck.set(var566, cdInst4);
                        ownerCd4.cdList.push(cdInst4);
                    }
                }
            }
            var owner5: en.Hero = (cast this.owner : en.Hero);
            var var623: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var623 = null;
            } else {
                var item17: tool.InventItem;
                item17 = this.item;
                if (item17._itemData == null) {
                    var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem15 = Data.item;
                    var kind16: tool.InventItemKind;
                    kind16 = item17.kind;
                    switch (kind16) {
                        case Weapon(enumParam1189):
                            var20 = enumParam1189;
                        case Active(enumParam1190):
                            var20 = enumParam1190;
                        case Talisman(enumParam1191):
                            var20 = enumParam1191;
                        case BagItem(enumParam1192):
                            var20 = enumParam1192;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1193):
                            var20 = enumParam1193;
                        case PreciousLoot(enumParam1194):
                            var20 = enumParam1194;
                        case Meta(enumParam1195):
                            var20 = enumParam1195;
                        case Perk(enumParam1196):
                            var20 = enumParam1196;
                        case Skin(enumParam1197):
                            var20 = enumParam1197;
                        case Head(enumParam1198):
                            var20 = enumParam1198;
                        case Aspect(enumParam1199):
                            var20 = enumParam1199;
                        case BossRushStatueUnlock(enumParam1200):
                            var20 = enumParam1200;
                    }
                    item17._itemData = dataItem15.byId.get(var20);
                }
                var623 = item17._itemData;
            }
            owner5.setAffectS(62, timeLeft + cast(var623.props.duration, Float) + 1.0);
            var owner6: en.Hero = (cast this.owner : en.Hero);
            var var658: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var658 = null;
            } else {
                var item18: tool.InventItem;
                item18 = this.item;
                if (item18._itemData == null) {
                    var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem16 = Data.item;
                    var kind17: tool.InventItemKind;
                    kind17 = item18.kind;
                    switch (kind17) {
                        case Weapon(enumParam1201):
                            var20 = enumParam1201;
                        case Active(enumParam1202):
                            var20 = enumParam1202;
                        case Talisman(enumParam1203):
                            var20 = enumParam1203;
                        case BagItem(enumParam1204):
                            var20 = enumParam1204;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1205):
                            var20 = enumParam1205;
                        case PreciousLoot(enumParam1206):
                            var20 = enumParam1206;
                        case Meta(enumParam1207):
                            var20 = enumParam1207;
                        case Perk(enumParam1208):
                            var20 = enumParam1208;
                        case Skin(enumParam1209):
                            var20 = enumParam1209;
                        case Head(enumParam1210):
                            var20 = enumParam1210;
                        case Aspect(enumParam1211):
                            var20 = enumParam1211;
                        case BossRushStatueUnlock(enumParam1212):
                            var20 = enumParam1212;
                    }
                    item18._itemData = dataItem16.byId.get(var20);
                }
                var658 = item18._itemData;
            }
            owner6.setAffectS(13, timeLeft + cast(var658.props.duration, Float) + 1.0);
            var cd6: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd7: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var var697: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var697 = null;
            } else {
                var item19: tool.InventItem;
                item19 = this.item;
                if (item19._itemData == null) {
                    var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem17 = Data.item;
                    var kind18: tool.InventItemKind;
                    kind18 = item19.kind;
                    switch (kind18) {
                        case Weapon(enumParam1213):
                            var20 = enumParam1213;
                        case Active(enumParam1214):
                            var20 = enumParam1214;
                        case Talisman(enumParam1215):
                            var20 = enumParam1215;
                        case BagItem(enumParam1216):
                            var20 = enumParam1216;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1217):
                            var20 = enumParam1217;
                        case PreciousLoot(enumParam1218):
                            var20 = enumParam1218;
                        case Meta(enumParam1219):
                            var20 = enumParam1219;
                        case Perk(enumParam1220):
                            var20 = enumParam1220;
                        case Skin(enumParam1221):
                            var20 = enumParam1221;
                        case Head(enumParam1222):
                            var20 = enumParam1222;
                        case Aspect(enumParam1223):
                            var20 = enumParam1223;
                        case BossRushStatueUnlock(enumParam1224):
                            var20 = enumParam1224;
                    }
                    item19._itemData = dataItem17.byId.get(var20);
                }
                var697 = item19._itemData;
            }
            var var732: Float = Math.ffloor((timeLeft + cast(var697.props.duration, Float) + 1.0) * cd7.baseFps * 1000.0) / 1000.0;
            var get8: tool.Cooldown.CdInst = cd6.fastCheck.get(1264582656);
            if (get8 != null && var732 < get8.frames && false) {
            } else {
                if (var732 <= 0.0 && get8 != null) {
                    if (get8 != null) {
                        cd6.cdList.remove(get8);
                        get8.frames = 0.0;
                        cd6.fastCheck.remove(get8.k);
                    }
                } else {
                    if (get8 != null) {
                        get8.frames = var732;
                    } else {
                        var cdInst5: tool.Cooldown.CdInst;
                        cdInst5 = new tool.Cooldown.CdInst(1264582656, var732);
                        cd6.fastCheck.set(1264582656, cdInst5);
                        cd6.cdList.push(cdInst5);
                    }
                }
            }
            var audioTmp2 = Audio.ME;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/active/absorb2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var var760: pr.Level = (cast this.owner : en.Hero)._level;
            var owner7: en.Hero = (cast this.owner : en.Hero);
            var var766: Float = owner7.cx + owner7.xr;
            var owner8: en.Hero = (cast this.owner : en.Hero);
            var var779: Float = (owner8.cy + owner8.yr) * 24.0 - owner8.hei * 0.5;
            var var781: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var781 = null;
            } else {
                var item20: tool.InventItem;
                item20 = this.item;
                if (item20._itemData == null) {
                    var dataItem18: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem18 = Data.item;
                    var kind19: tool.InventItemKind;
                    kind19 = item20.kind;
                    switch (kind19) {
                        case Weapon(enumParam1225):
                            var20 = enumParam1225;
                        case Active(enumParam1226):
                            var20 = enumParam1226;
                        case Talisman(enumParam1227):
                            var20 = enumParam1227;
                        case BagItem(enumParam1228):
                            var20 = enumParam1228;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1229):
                            var20 = enumParam1229;
                        case PreciousLoot(enumParam1230):
                            var20 = enumParam1230;
                        case Meta(enumParam1231):
                            var20 = enumParam1231;
                        case Perk(enumParam1232):
                            var20 = enumParam1232;
                        case Skin(enumParam1233):
                            var20 = enumParam1233;
                        case Head(enumParam1234):
                            var20 = enumParam1234;
                        case Aspect(enumParam1235):
                            var20 = enumParam1235;
                        case BossRushStatueUnlock(enumParam1236):
                            var20 = enumParam1236;
                    }
                    item20._itemData = dataItem18.byId.get(var20);
                }
                var781 = item20._itemData;
            }
            var propsColor: Null<Int> = var781.props.color;
            var var807: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var807 = null;
            } else {
                var item21: tool.InventItem;
                item21 = this.item;
                if (item21._itemData == null) {
                    var dataItem19: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem19 = Data.item;
                    var kind20: tool.InventItemKind;
                    kind20 = item21.kind;
                    switch (kind20) {
                        case Weapon(enumParam1237):
                            var20 = enumParam1237;
                        case Active(enumParam1238):
                            var20 = enumParam1238;
                        case Talisman(enumParam1239):
                            var20 = enumParam1239;
                        case BagItem(enumParam1240):
                            var20 = enumParam1240;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1241):
                            var20 = enumParam1241;
                        case PreciousLoot(enumParam1242):
                            var20 = enumParam1242;
                        case Meta(enumParam1243):
                            var20 = enumParam1243;
                        case Perk(enumParam1244):
                            var20 = enumParam1244;
                        case Skin(enumParam1245):
                            var20 = enumParam1245;
                        case Head(enumParam1246):
                            var20 = enumParam1246;
                        case Aspect(enumParam1247):
                            var20 = enumParam1247;
                        case BossRushStatueUnlock(enumParam1248):
                            var20 = enumParam1248;
                    }
                    item21._itemData = dataItem19.byId.get(var20);
                }
                var807 = item21._itemData;
            }
            FlashLight.create(var760, var766 * 24.0, var779, cast(propsColor, Int) * (cast(var807.props.uses, Int) : Int), 240.0, cast 2, 0.5, null);
            var anim: AnimManager = (cast this.owner : en.Hero).spr.get_anim();
            var var843: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var843 = null;
            } else {
                var item22: tool.InventItem;
                item22 = this.item;
                if (item22._itemData == null) {
                    var dataItem20: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem20 = Data.item;
                    var kind21: tool.InventItemKind;
                    kind21 = item22.kind;
                    switch (kind21) {
                        case Weapon(enumParam1249):
                            var20 = enumParam1249;
                        case Active(enumParam1250):
                            var20 = enumParam1250;
                        case Talisman(enumParam1251):
                            var20 = enumParam1251;
                        case BagItem(enumParam1252):
                            var20 = enumParam1252;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam1253):
                            var20 = enumParam1253;
                        case PreciousLoot(enumParam1254):
                            var20 = enumParam1254;
                        case Meta(enumParam1255):
                            var20 = enumParam1255;
                        case Perk(enumParam1256):
                            var20 = enumParam1256;
                        case Skin(enumParam1257):
                            var20 = enumParam1257;
                        case Head(enumParam1258):
                            var20 = enumParam1258;
                        case Aspect(enumParam1259):
                            var20 = enumParam1259;
                        case BossRushStatueUnlock(enumParam1260):
                            var20 = enumParam1260;
                    }
                    item22._itemData = dataItem20.byId.get(var20);
                }
                var843 = item22._itemData;
            }
            anim.setStateAnimSpeed("atkSpin", 1.0 + tierDamage / cast(var843.props.uses, Int));
            var point: tool.CPoint = pow.CollectorSpin.icons[tierDamage];
            if (this.get_hudSkill() != null) {
                var hudSkill: Skill;
                hudSkill = this.get_hudSkill();
                var assetsItemIcons: h2d.Tile;
                assetsItemIcons = Assets.itemIcons;
                var pointCx: Int;
                pointCx = point.cx;
                var var80: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var80 = null;
                } else {
                    var item23: tool.InventItem;
                    item23 = this.item;
                    if (item23._itemData == null) {
                        var dataItem21: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem21 = Data.item;
                        var kind22: tool.InventItemKind;
                        kind22 = item23.kind;
                        switch (kind22) {
                            case Weapon(enumParam1261):
                                var20 = enumParam1261;
                            case Active(enumParam1262):
                                var20 = enumParam1262;
                            case Talisman(enumParam1263):
                                var20 = enumParam1263;
                            case BagItem(enumParam1264):
                                var20 = enumParam1264;
                            case __D_Passive:
                                var20 = null;
                            case Consumable(enumParam1265):
                                var20 = enumParam1265;
                            case PreciousLoot(enumParam1266):
                                var20 = enumParam1266;
                            case Meta(enumParam1267):
                                var20 = enumParam1267;
                            case Perk(enumParam1268):
                                var20 = enumParam1268;
                            case Skin(enumParam1269):
                                var20 = enumParam1269;
                            case Head(enumParam1270):
                                var20 = enumParam1270;
                            case Aspect(enumParam1271):
                                var20 = enumParam1271;
                            case BossRushStatueUnlock(enumParam1272):
                                var20 = enumParam1272;
                        }
                        item23._itemData = dataItem21.byId.get(var20);
                    }
                    var80 = item23._itemData;
                }
                var var904: Int;
                var904 = pointCx * var80.icon.size;
                var pointCy: Int;
                pointCy = point.cy;
                var var82: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var82 = null;
                } else {
                    var item24: tool.InventItem;
                    item24 = this.item;
                    if (item24._itemData == null) {
                        var dataItem22: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem22 = Data.item;
                        var kind23: tool.InventItemKind;
                        kind23 = item24.kind;
                        switch (kind23) {
                            case Weapon(enumParam1273):
                                var20 = enumParam1273;
                            case Active(enumParam1274):
                                var20 = enumParam1274;
                            case Talisman(enumParam1275):
                                var20 = enumParam1275;
                            case BagItem(enumParam1276):
                                var20 = enumParam1276;
                            case __D_Passive:
                                var20 = null;
                            case Consumable(enumParam1277):
                                var20 = enumParam1277;
                            case PreciousLoot(enumParam1278):
                                var20 = enumParam1278;
                            case Meta(enumParam1279):
                                var20 = enumParam1279;
                            case Perk(enumParam1280):
                                var20 = enumParam1280;
                            case Skin(enumParam1281):
                                var20 = enumParam1281;
                            case Head(enumParam1282):
                                var20 = enumParam1282;
                            case Aspect(enumParam1283):
                                var20 = enumParam1283;
                            case BossRushStatueUnlock(enumParam1284):
                                var20 = enumParam1284;
                        }
                        item24._itemData = dataItem22.byId.get(var20);
                    }
                    var82 = item24._itemData;
                }
                var var929: Int;
                var929 = pointCy * var82.icon.size;
                var var85: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var85 = null;
                } else {
                    var item25: tool.InventItem;
                    item25 = this.item;
                    if (item25._itemData == null) {
                        var dataItem23: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem23 = Data.item;
                        var kind24: tool.InventItemKind;
                        kind24 = item25.kind;
                        switch (kind24) {
                            case Weapon(enumParam1285):
                                var20 = enumParam1285;
                            case Active(enumParam1286):
                                var20 = enumParam1286;
                            case Talisman(enumParam1287):
                                var20 = enumParam1287;
                            case BagItem(enumParam1288):
                                var20 = enumParam1288;
                            case __D_Passive:
                                var20 = null;
                            case Consumable(enumParam1289):
                                var20 = enumParam1289;
                            case PreciousLoot(enumParam1290):
                                var20 = enumParam1290;
                            case Meta(enumParam1291):
                                var20 = enumParam1291;
                            case Perk(enumParam1292):
                                var20 = enumParam1292;
                            case Skin(enumParam1293):
                                var20 = enumParam1293;
                            case Head(enumParam1294):
                                var20 = enumParam1294;
                            case Aspect(enumParam1295):
                                var20 = enumParam1295;
                            case BossRushStatueUnlock(enumParam1296):
                                var20 = enumParam1296;
                        }
                        item25._itemData = dataItem23.byId.get(var20);
                    }
                    var85 = item25._itemData;
                }
                var iconSize: Int;
                iconSize = var85.icon.size;
                var var86: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var86 = null;
                } else {
                    var item26: tool.InventItem;
                    item26 = this.item;
                    if (item26._itemData == null) {
                        var dataItem24: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem24 = Data.item;
                        var kind25: tool.InventItemKind;
                        kind25 = item26.kind;
                        switch (kind25) {
                            case Weapon(enumParam1297):
                                var20 = enumParam1297;
                            case Active(enumParam1298):
                                var20 = enumParam1298;
                            case Talisman(enumParam1299):
                                var20 = enumParam1299;
                            case BagItem(enumParam1300):
                                var20 = enumParam1300;
                            case __D_Passive:
                                var20 = null;
                            case Consumable(enumParam1301):
                                var20 = enumParam1301;
                            case PreciousLoot(enumParam1302):
                                var20 = enumParam1302;
                            case Meta(enumParam1303):
                                var20 = enumParam1303;
                            case Perk(enumParam1304):
                                var20 = enumParam1304;
                            case Skin(enumParam1305):
                                var20 = enumParam1305;
                            case Head(enumParam1306):
                                var20 = enumParam1306;
                            case Aspect(enumParam1307):
                                var20 = enumParam1307;
                            case BossRushStatueUnlock(enumParam1308):
                                var20 = enumParam1308;
                        }
                        item26._itemData = dataItem24.byId.get(var20);
                    }
                    var86 = item26._itemData;
                }
                hudSkill.setIcon(assetsItemIcons.sub(var904, var929, iconSize, var86.icon.size));
            }
        }
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.dodgeSignal.add(this.destroy, true, null, null);
        heroSignals.healSignal.add(this.destroy, true, null, null);
        heroSignals.healFailedSignal.add(this.destroy, true, null, null);
        heroSignals.throwHomunculusSignal.add(this.destroy, true, null, null);
        heroSignals.weaponButtonPressedSignal.add(this.destroy, true, null, null);
        heroSignals.cleanSignal.add(this.destroy, true, null, null);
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

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "chargingCollectorSpin") {
            var audioTmp3 = this.owner._level.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            var playEvent2: Event = audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/enm_collector_spin_release2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
            playEvent2.holdWhile(function(): Bool {
        var var12: Array<Dynamic>;
        var arg0Owner: en.Hero = (cast this.owner : en.Hero);
        if (arg0Owner.life > 0 && !arg0Owner.destroyed) {
            var12 = this.owner.affects[62];
        } else {
            return false;
        }
        return var12.length > 0;
    }, true, 0.5, (chan) -> chan.set_volume((pow.CollectorSpin.getTimeLeft() > 1.5 ? 1.0 : 0.5)));
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!this.firstCast) {
            return;
        }
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().setIcon(Assets.getItem("CollectorSpin"));
        }
        this.item.getCountdown = () -> null;
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._unsetK(1375731712);
        (cast this.owner : en.Hero).spr.get_anim().setStateAnimSpeed("atkSpin", 1.0);
        var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
        cd2._unsetK(1264582656);
        (cast this.owner : en.Hero).removeAllAffects(62);
        (cast this.owner : en.Hero).removeAllAffects(13);
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var19 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var24: String;
                switch (kind2) {
                    case Weapon(enumParam98):
                        var24 = enumParam98;
                    case Active(enumParam99):
                        var24 = enumParam99;
                    case Talisman(enumParam100):
                        var24 = enumParam100;
                    case BagItem(enumParam101):
                        var24 = enumParam101;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam102):
                        var24 = enumParam102;
                    case PreciousLoot(enumParam103):
                        var24 = enumParam103;
                    case Meta(enumParam104):
                        var24 = enumParam104;
                    case Perk(enumParam105):
                        var24 = enumParam105;
                    case Skin(enumParam106):
                        var24 = enumParam106;
                    case Head(enumParam107):
                        var24 = enumParam107;
                    case Aspect(enumParam108):
                        var24 = enumParam108;
                    case BossRushStatueUnlock(enumParam109):
                        var24 = enumParam109;
                }
                item3._itemData = dataItem.byId.get(var24);
            }
            var19 = item3._itemData;
        }
        var var80: Int = cast(var19.props.uses, Int) + 1;
        for (i in 1...var80) {
            var ownerCd2: tool.Cooldown;
            ownerCd2 = this.owner.cd;
            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
            fastCheck2 = ownerCd2.fastCheck;
            var get4: tool.Cooldown.CdInst;
            get4 = ownerCd2.fastCheck.get(-2002780160 | (i & 2097151));
            if (get4 != null) {
                ownerCd2.cdList.remove(get4);
                get4.frames = 0.0;
                ownerCd2.fastCheck.remove(get4.k);
            }
        }
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
    }

    public override function fixedUpdate(): Void {
        if (pr.Game.ME.hasCinematic() && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
        super.fixedUpdate();
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        if (!this.cd.fastCheck.exists(-1967128576) && timeLeft > 0.0) {
            var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            var var21: String;
            if (this.item == null) {
                var15 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam2552):
                            var21 = enumParam2552;
                        case Active(enumParam2553):
                            var21 = enumParam2553;
                        case Talisman(enumParam2554):
                            var21 = enumParam2554;
                        case BagItem(enumParam2555):
                            var21 = enumParam2555;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam2556):
                            var21 = enumParam2556;
                        case PreciousLoot(enumParam2557):
                            var21 = enumParam2557;
                        case Meta(enumParam2558):
                            var21 = enumParam2558;
                        case Perk(enumParam2559):
                            var21 = enumParam2559;
                        case Skin(enumParam2560):
                            var21 = enumParam2560;
                        case Head(enumParam2561):
                            var21 = enumParam2561;
                        case Aspect(enumParam2562):
                            var21 = enumParam2562;
                        case BossRushStatueUnlock(enumParam2563):
                            var21 = enumParam2563;
                    }
                    item3._itemData = dataItem.byId.get(var21);
                }
                var15 = item3._itemData;
            }
            var var137: Float = cast(var15.props.width, Float) * 24.0;
            var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var26 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam2564):
                            var21 = enumParam2564;
                        case Active(enumParam2565):
                            var21 = enumParam2565;
                        case Talisman(enumParam2566):
                            var21 = enumParam2566;
                        case BagItem(enumParam2567):
                            var21 = enumParam2567;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam2568):
                            var21 = enumParam2568;
                        case PreciousLoot(enumParam2569):
                            var21 = enumParam2569;
                        case Meta(enumParam2570):
                            var21 = enumParam2570;
                        case Perk(enumParam2571):
                            var21 = enumParam2571;
                        case Skin(enumParam2572):
                            var21 = enumParam2572;
                        case Head(enumParam2573):
                            var21 = enumParam2573;
                        case Aspect(enumParam2574):
                            var21 = enumParam2574;
                        case BossRushStatueUnlock(enumParam2575):
                            var21 = enumParam2575;
                    }
                    item4._itemData = dataItem2.byId.get(var21);
                }
                var26 = item4._itemData;
            }
            var hitArea: tool.Area = new tool.Area(var137, cast(var26.props.height, Float) * 24.0);
            hitArea.setRelativePos(this.owner, 0.0, 0.0);
            var owner3: Entity = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner3._team == null) {
                e = null;
            } else {
                var var169: tool.Team;
                var169 = owner3._team;
                e = var169.opponentsIterator.reset(var169);
            }
            var atk: tool.atk.AttackData;
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var175: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (hitArea.isCircle) {
                            var var178: Float;
                            if (hitArea.relativeTo == null) {
                                var178 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo2: Entity;
                                hitAreaRelativeTo2 = hitArea.relativeTo;
                                var cx2: Int;
                                cx2 = hitAreaRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = hitAreaRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = hitAreaRelativeTo2.xr;
                                var var185: Float;
                                var185 = (cx3 + hitAreaRelativeTo2.xr) * 24.0;
                                var hitAreaRelativeTo: Entity;
                                hitAreaRelativeTo = hitArea.relativeTo;
                                var178 = var185 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx: Int;
                            e1Cx = e1.cx;
                            var e1Cx2: Float;
                            e1Cx2 = e1.cx;
                            var e1Xr: Float;
                            e1Xr = e1.xr;
                            var var194: Float;
                            var194 = (e1Cx2 + e1.xr) * 24.0;
                            var e1Radius: Float;
                            e1Radius = e1.radius;
                            var var196: Float;
                            var196 = var194 - e1.radius;
                            var hitAreaWidPx: Float;
                            hitAreaWidPx = hitArea.widPx;
                            var var40: Bool;
                            if (var178 >= var196 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var207: Float;
                                if (hitArea.relativeTo == null) {
                                    var207 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo3: Entity;
                                    hitAreaRelativeTo3 = hitArea.relativeTo;
                                    var cx4: Int;
                                    cx4 = hitAreaRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = hitAreaRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = hitAreaRelativeTo3.xr;
                                    var var214: Float;
                                    var214 = (cx5 + hitAreaRelativeTo3.xr) * 24.0;
                                    var hitAreaRelativeTo4: Entity;
                                    hitAreaRelativeTo4 = hitArea.relativeTo;
                                    var207 = var214 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx3: Int;
                                e1Cx3 = e1.cx;
                                var e1Cx4: Float;
                                e1Cx4 = e1.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e1.xr;
                                var var225: Float;
                                var225 = (e1Cx4 + e1.xr) * 24.0;
                                var e1Radius2: Float;
                                e1Radius2 = e1.radius;
                                var var227: Float;
                                var227 = var225 + e1.radius;
                                var hitAreaWidPx2: Float;
                                hitAreaWidPx2 = hitArea.widPx;
                                var40 = var207 < var227 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var40 = false;
                            }
                            var var44: Bool;
                            if (var40) {
                                var var238: Float;
                                if (hitArea.relativeTo == null) {
                                    var238 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo5: Entity;
                                    hitAreaRelativeTo5 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo6: Entity;
                                        hitAreaRelativeTo6 = hitArea.relativeTo;
                                        var cy2: Int;
                                        cy2 = hitAreaRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = hitAreaRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = hitAreaRelativeTo6.yr;
                                        var var252: Float;
                                        var252 = (cy3 + hitAreaRelativeTo6.yr) * 24.0;
                                        var hitAreaRelativeTo7: Entity;
                                        hitAreaRelativeTo7 = hitArea.relativeTo;
                                        var238 = var252 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo8: Entity;
                                        hitAreaRelativeTo8 = hitArea.relativeTo;
                                        var cy4: Int;
                                        cy4 = hitAreaRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = hitAreaRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = hitAreaRelativeTo8.yr;
                                        var var265: Float;
                                        var265 = (cy5 + hitAreaRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = hitAreaRelativeTo8.hei;
                                        var238 = var265 - hitAreaRelativeTo8.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var var276: Float;
                                var276 = (e1Cy2 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var280: Float;
                                var280 = var276 - e1.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e1.hei;
                                var var284: Float;
                                var284 = var280 - e1.hei * 0.5;
                                var hitAreaWidPx3: Float;
                                hitAreaWidPx3 = hitArea.widPx;
                                var44 = var238 >= var284 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var44 = false;
                            }
                            if (var44) {
                                var var296: Float;
                                if (hitArea.relativeTo == null) {
                                    var296 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo9: Entity;
                                    hitAreaRelativeTo9 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo10: Entity;
                                        hitAreaRelativeTo10 = hitArea.relativeTo;
                                        var cy6: Int;
                                        cy6 = hitAreaRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = hitAreaRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = hitAreaRelativeTo10.yr;
                                        var var312: Float;
                                        var312 = (cy7 + hitAreaRelativeTo10.yr) * 24.0;
                                        var hitAreaRelativeTo11: Entity;
                                        hitAreaRelativeTo11 = hitArea.relativeTo;
                                        var296 = var312 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo12: Entity;
                                        hitAreaRelativeTo12 = hitArea.relativeTo;
                                        var cy8: Int;
                                        cy8 = hitAreaRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = hitAreaRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = hitAreaRelativeTo12.yr;
                                        var var325: Float;
                                        var325 = (cy9 + hitAreaRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = hitAreaRelativeTo12.hei;
                                        var296 = var325 - hitAreaRelativeTo12.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy3: Int;
                                e1Cy3 = e1.cy;
                                var e1Cy4: Float;
                                e1Cy4 = e1.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e1.yr;
                                var var336: Float;
                                var336 = (e1Cy4 + e1.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e1.hei;
                                var var340: Float;
                                var340 = var336 - e1.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e1.hei;
                                var var344: Float;
                                var344 = var340 + e1.hei * 0.5;
                                var hitAreaWidPx4: Float;
                                hitAreaWidPx4 = hitArea.widPx;
                                var175 = var296 < var344 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var175 = false;
                            }
                        } else {
                            var var358: Float;
                            if (hitArea.relativeTo == null) {
                                var358 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo13: Entity;
                                hitAreaRelativeTo13 = hitArea.relativeTo;
                                var cx6: Int;
                                cx6 = hitAreaRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = hitAreaRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = hitAreaRelativeTo13.xr;
                                var var365: Float;
                                var365 = (cx7 + hitAreaRelativeTo13.xr) * 24.0;
                                var hitAreaRelativeTo14: Entity;
                                hitAreaRelativeTo14 = hitArea.relativeTo;
                                var358 = var365 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var376: Float;
                            var376 = (e1Cx6 + e1.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e1.radius;
                            var var378: Float;
                            var378 = var376 - e1.radius;
                            var hitAreaWidPx5: Float;
                            hitAreaWidPx5 = hitArea.widPx;
                            var var409: Bool;
                            if (var358 >= var378 - hitArea.widPx * 0.5) {
                                var var384: Float;
                                if (hitArea.relativeTo == null) {
                                    var384 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo15: Entity;
                                    hitAreaRelativeTo15 = hitArea.relativeTo;
                                    var cx8: Int;
                                    cx8 = hitAreaRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = hitAreaRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = hitAreaRelativeTo15.xr;
                                    var var391: Float;
                                    var391 = (cx9 + hitAreaRelativeTo15.xr) * 24.0;
                                    var hitAreaRelativeTo16: Entity;
                                    hitAreaRelativeTo16 = hitArea.relativeTo;
                                    var384 = var391 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e1.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e1.xr;
                                var var402: Float;
                                var402 = (e1Cx8 + e1.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e1.radius;
                                var var404: Float;
                                var404 = var402 + e1.radius;
                                var hitAreaWidPx6: Float;
                                hitAreaWidPx6 = hitArea.widPx;
                                var409 = var384 < var404 + hitArea.widPx * 0.5;
                            } else {
                                var409 = false;
                            }
                            var var464: Bool;
                            if (var409) {
                                var var411: Float;
                                if (hitArea.relativeTo == null) {
                                    var411 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo17: Entity;
                                    hitAreaRelativeTo17 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo18: Entity;
                                        hitAreaRelativeTo18 = hitArea.relativeTo;
                                        var cy10: Int;
                                        cy10 = hitAreaRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = hitAreaRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = hitAreaRelativeTo18.yr;
                                        var var427: Float;
                                        var427 = (cy11 + hitAreaRelativeTo18.yr) * 24.0;
                                        var hitAreaRelativeTo19: Entity;
                                        hitAreaRelativeTo19 = hitArea.relativeTo;
                                        var411 = var427 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo20: Entity;
                                        hitAreaRelativeTo20 = hitArea.relativeTo;
                                        var cy12: Int;
                                        cy12 = hitAreaRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = hitAreaRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = hitAreaRelativeTo20.yr;
                                        var var440: Float;
                                        var440 = (cy13 + hitAreaRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = hitAreaRelativeTo20.hei;
                                        var411 = var440 - hitAreaRelativeTo20.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e1.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e1.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e1.yr;
                                var var451: Float;
                                var451 = (e1Cy6 + e1.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e1.hei;
                                var var455: Float;
                                var455 = var451 - e1.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e1.hei;
                                var var459: Float;
                                var459 = var455 - e1.hei * 0.5;
                                var hitAreaHeiPx: Float;
                                hitAreaHeiPx = hitArea.heiPx;
                                var464 = var411 >= var459 - hitArea.heiPx * 0.5;
                            } else {
                                var464 = false;
                            }
                            if (var464) {
                                var var466: Float;
                                if (hitArea.relativeTo == null) {
                                    var466 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo21: Entity;
                                    hitAreaRelativeTo21 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo22: Entity;
                                        hitAreaRelativeTo22 = hitArea.relativeTo;
                                        var cy14: Int;
                                        cy14 = hitAreaRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = hitAreaRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = hitAreaRelativeTo22.yr;
                                        var var482: Float;
                                        var482 = (cy15 + hitAreaRelativeTo22.yr) * 24.0;
                                        var hitAreaRelativeTo23: Entity;
                                        hitAreaRelativeTo23 = hitArea.relativeTo;
                                        var466 = var482 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo24: Entity;
                                        hitAreaRelativeTo24 = hitArea.relativeTo;
                                        var cy16: Int;
                                        cy16 = hitAreaRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = hitAreaRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = hitAreaRelativeTo24.yr;
                                        var var495: Float;
                                        var495 = (cy17 + hitAreaRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = hitAreaRelativeTo24.hei;
                                        var466 = var495 - hitAreaRelativeTo24.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e1.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e1.yr;
                                var var506: Float;
                                var506 = (e1Cy8 + e1.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e1.hei;
                                var var510: Float;
                                var510 = var506 - e1.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e1.hei;
                                var var514: Float;
                                var514 = var510 + e1.hei * 0.5;
                                var hitAreaHeiPx2: Float;
                                hitAreaHeiPx2 = hitArea.heiPx;
                                var175 = var466 < var514 + hitArea.heiPx * 0.5;
                            } else {
                                var175 = false;
                            }
                        }
                    } else {
                        if (hitArea.isCircle) {
                            var var524: Float;
                            if (hitArea.relativeTo == null) {
                                var524 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo25: Entity;
                                hitAreaRelativeTo25 = hitArea.relativeTo;
                                var cx10: Int;
                                cx10 = hitAreaRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = hitAreaRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = hitAreaRelativeTo25.xr;
                                var var529: Float;
                                var529 = cx11 + hitAreaRelativeTo25.xr;
                                var hitAreaRelativeTo26: Entity;
                                hitAreaRelativeTo26 = hitArea.relativeTo;
                                var524 = var529 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var var540: Float;
                            if (hitArea.relativeTo == null) {
                                var540 = hitArea.y;
                            } else {
                                var hitAreaRelativeTo27: Entity;
                                hitAreaRelativeTo27 = hitArea.relativeTo;
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var hitAreaRelativeTo28: Entity;
                                    hitAreaRelativeTo28 = hitArea.relativeTo;
                                    var cy18: Int;
                                    cy18 = hitAreaRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = hitAreaRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = hitAreaRelativeTo28.yr;
                                    var var554: Float;
                                    var554 = cy19 + hitAreaRelativeTo28.yr;
                                    var hitAreaRelativeTo29: Entity;
                                    hitAreaRelativeTo29 = hitArea.relativeTo;
                                    var540 = var554 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var hitAreaRelativeTo30: Entity;
                                    hitAreaRelativeTo30 = hitArea.relativeTo;
                                    var cy20: Int;
                                    cy20 = hitAreaRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = hitAreaRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = hitAreaRelativeTo30.yr;
                                    var var568: Float;
                                    var568 = cy21 + hitAreaRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = hitAreaRelativeTo30.hei;
                                    var540 = var568 * 24.0 - hitAreaRelativeTo30.hei * 0.5 + hitArea.y;
                                }
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e1.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e1.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e1.xr;
                            var var582: Float;
                            var582 = (e1Cx10 + e1.xr) * 24.0;
                            var e1Cy9: Int;
                            e1Cy9 = e1.cy;
                            var e1Cy10: Float;
                            e1Cy10 = e1.cy;
                            var e1Yr5: Float;
                            e1Yr5 = e1.yr;
                            var var588: Float;
                            var588 = (e1Cy10 + e1.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e1.hei;
                            var var592: Float;
                            var592 = var588 - e1.hei * 0.5;
                            var hitAreaWidPx7: Float;
                            hitAreaWidPx7 = hitArea.widPx;
                            var var605: Float;
                            var605 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float;
                            e1Radius5 = e1.radius;
                            var var607: Float;
                            var607 = var605 + e1.radius;
                            var hitAreaWidPx8: Float;
                            hitAreaWidPx8 = hitArea.widPx;
                            var var609: Float;
                            var609 = hitArea.widPx / 24.0;
                            var e1Radius6: Float;
                            e1Radius6 = e1.radius;
                            var175 = (var524 - var582) * (var524 - var582) + (var540 - var592) * (var540 - var592) <= var607 * (var609 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var620: Float;
                            if (hitArea.relativeTo == null) {
                                var620 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo31: Entity;
                                hitAreaRelativeTo31 = hitArea.relativeTo;
                                var cx12: Int;
                                cx12 = hitAreaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = hitAreaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = hitAreaRelativeTo31.xr;
                                var var625: Float;
                                var625 = cx13 + hitAreaRelativeTo31.xr;
                                var hitAreaRelativeTo32: Entity;
                                hitAreaRelativeTo32 = hitArea.relativeTo;
                                var620 = var625 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx11: Int;
                            e1Cx11 = e1.cx;
                            var e1Cx12: Float;
                            e1Cx12 = e1.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e1.xr;
                            var var639: Float;
                            var639 = (e1Cx12 + e1.xr) * 24.0;
                            var hitAreaWidPx9: Float;
                            hitAreaWidPx9 = hitArea.widPx;
                            var var643: Float;
                            var643 = var620 - hitArea.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e1.radius;
                            var var678: Bool;
                            if (var639 >= var643 - e1.radius * 0.75) {
                                var var650: Float;
                                if (hitArea.relativeTo == null) {
                                    var650 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo33: Entity;
                                    hitAreaRelativeTo33 = hitArea.relativeTo;
                                    var cx14: Int;
                                    cx14 = hitAreaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = hitAreaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = hitAreaRelativeTo33.xr;
                                    var var655: Float;
                                    var655 = cx15 + hitAreaRelativeTo33.xr;
                                    var hitAreaRelativeTo34: Entity;
                                    hitAreaRelativeTo34 = hitArea.relativeTo;
                                    var650 = var655 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx13: Int;
                                e1Cx13 = e1.cx;
                                var e1Cx14: Float;
                                e1Cx14 = e1.cx;
                                var e1Xr7: Float;
                                e1Xr7 = e1.xr;
                                var var667: Float;
                                var667 = e1Cx14 + e1.xr;
                                var hitAreaWidPx10: Float;
                                hitAreaWidPx10 = hitArea.widPx;
                                var var673: Float;
                                var673 = var650 + hitArea.widPx * 0.5;
                                var e1Radius8: Float;
                                e1Radius8 = e1.radius;
                                var678 = var667 * 24.0 < var673 + e1.radius * 0.75;
                            } else {
                                var678 = false;
                            }
                            var var736: Bool;
                            if (var678) {
                                var var681: Float;
                                if (hitArea.relativeTo == null) {
                                    var681 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo35: Entity;
                                    hitAreaRelativeTo35 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo36: Entity;
                                        hitAreaRelativeTo36 = hitArea.relativeTo;
                                        var cy22: Int;
                                        cy22 = hitAreaRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = hitAreaRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = hitAreaRelativeTo36.yr;
                                        var var695: Float;
                                        var695 = cy23 + hitAreaRelativeTo36.yr;
                                        var hitAreaRelativeTo37: Entity;
                                        hitAreaRelativeTo37 = hitArea.relativeTo;
                                        var681 = var695 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo38: Entity;
                                        hitAreaRelativeTo38 = hitArea.relativeTo;
                                        var cy24: Int;
                                        cy24 = hitAreaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = hitAreaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = hitAreaRelativeTo38.yr;
                                        var var709: Float;
                                        var709 = cy25 + hitAreaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = hitAreaRelativeTo38.hei;
                                        var681 = var709 * 24.0 - hitAreaRelativeTo38.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e1.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e1.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e1.yr;
                                var var723: Float;
                                var723 = (e1Cy12 + e1.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e1.hei;
                                var var727: Float;
                                var727 = var723 - e1.hei * 0.5;
                                var hitAreaHeiPx3: Float;
                                hitAreaHeiPx3 = hitArea.heiPx;
                                var var731: Float;
                                var731 = var681 - hitArea.heiPx * 0.5;
                                var e1Radius9: Float;
                                e1Radius9 = e1.radius;
                                var736 = var727 >= var731 - e1.radius * 0.75;
                            } else {
                                var736 = false;
                            }
                            if (var736) {
                                var var739: Float;
                                if (hitArea.relativeTo == null) {
                                    var739 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo39: Entity;
                                    hitAreaRelativeTo39 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo40: Entity;
                                        hitAreaRelativeTo40 = hitArea.relativeTo;
                                        var cy26: Int;
                                        cy26 = hitAreaRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = hitAreaRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = hitAreaRelativeTo40.yr;
                                        var var753: Float;
                                        var753 = cy27 + hitAreaRelativeTo40.yr;
                                        var hitAreaRelativeTo41: Entity;
                                        hitAreaRelativeTo41 = hitArea.relativeTo;
                                        var739 = var753 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo42: Entity;
                                        hitAreaRelativeTo42 = hitArea.relativeTo;
                                        var cy28: Int;
                                        cy28 = hitAreaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = hitAreaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = hitAreaRelativeTo42.yr;
                                        var var767: Float;
                                        var767 = cy29 + hitAreaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = hitAreaRelativeTo42.hei;
                                        var739 = var767 * 24.0 - hitAreaRelativeTo42.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy13: Int;
                                e1Cy13 = e1.cy;
                                var e1Cy14: Float;
                                e1Cy14 = e1.cy;
                                var e1Yr7: Float;
                                e1Yr7 = e1.yr;
                                var var781: Float;
                                var781 = (e1Cy14 + e1.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e1.hei;
                                var var785: Float;
                                var785 = var781 - e1.hei * 0.5;
                                var hitAreaHeiPx4: Float;
                                hitAreaHeiPx4 = hitArea.heiPx;
                                var var789: Float;
                                var789 = var739 + hitArea.heiPx * 0.5;
                                var e1Radius10: Float;
                                e1Radius10 = e1.radius;
                                var175 = var785 < var789 + e1.radius * 0.75;
                            } else {
                                var175 = false;
                            }
                        }
                    }
                } else {
                    var175 = false;
                }
                var var828: Bool;
                if (var175) {
                    var e1Cd2: tool.Cooldown;
                    e1Cd2 = e1.cd;
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var48 = null;
                    } else {
                        var item5: tool.InventItem;
                        item5 = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam2576):
                                    var21 = enumParam2576;
                                case Active(enumParam2577):
                                    var21 = enumParam2577;
                                case Talisman(enumParam2578):
                                    var21 = enumParam2578;
                                case BagItem(enumParam2579):
                                    var21 = enumParam2579;
                                case __D_Passive:
                                    var21 = null;
                                case Consumable(enumParam2580):
                                    var21 = enumParam2580;
                                case PreciousLoot(enumParam2581):
                                    var21 = enumParam2581;
                                case Meta(enumParam2582):
                                    var21 = enumParam2582;
                                case Perk(enumParam2583):
                                    var21 = enumParam2583;
                                case Skin(enumParam2584):
                                    var21 = enumParam2584;
                                case Head(enumParam2585):
                                    var21 = enumParam2585;
                                case Aspect(enumParam2586):
                                    var21 = enumParam2586;
                                case BossRushStatueUnlock(enumParam2587):
                                    var21 = enumParam2587;
                            }
                            var byId2: haxe.ds.StringMap<Dynamic>;
                            byId2 = dataItem3.byId;
                            item5._itemData = dataItem3.byId.get(var21);
                        }
                        var48 = item5._itemData;
                    }
                    var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props2 = var48.props;
                    var propsTick: Float;
                    propsTick = cast(var48.props.tick, Float);
                    var baseFps2: Float;
                    baseFps2 = e1Cd.baseFps;
                    var var824: Float;
                    var824 = propsTick * e1Cd.baseFps;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                    fastCheck2 = e1Cd2.fastCheck;
                    if (e1Cd2.fastCheck.exists(-1790967808)) {
                        var828 = true;
                    } else {
                        var var831: Float;
                        var831 = Math.ffloor(var824 * 1000.0);
                        var var833: Float;
                        var833 = var831 / 1000.0;
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                        fastCheck3 = e1Cd2.fastCheck;
                        var get2: Dynamic;
                        get2 = e1Cd2.fastCheck.get(-1790967808);
                        var var49: tool.Cooldown.CdInst;
                        var49 = get2;
                        if (var49 != null && var833 < var49.frames && false) {
                        } else {
                            if (var833 <= 0.0 && var49 != null) {
                                if (var49 != null) {
                                    var cdList2: Array<tool.Cooldown.CdInst>;
                                    cdList2 = cast e1Cd2.cdList;
                                    e1Cd2.cdList.remove(var49);
                                    var49.frames = 0.0;
                                    e1Cd2.fastCheck.remove(var49.k);
                                }
                            } else {
                                if (var49 != null) {
                                    var49.frames = var833;
                                } else {
                                    var cdInst: tool.Cooldown.CdInst;
                                    cdInst = new tool.Cooldown.CdInst(-1790967808, var833);
                                    var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                                    fastCheck4 = e1Cd2.fastCheck;
                                    e1Cd2.fastCheck.set(-1790967808, cdInst);
                                    e1Cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var828 = false;
                    }
                } else {
                    var828 = false;
                }
                var var883: Bool;
                if (var828) {
                    var owner4: Entity;
                    owner4 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var var56: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var56 = false;
                    } else {
                        var var55: LevelMap;
                        if (owner4._level == null) {
                            var55 = null;
                        } else {
                            var55 = owner4._level.map;
                        }
                        var e1Cx15: Int;
                        e1Cx15 = e1.cx;
                        var e1Cy15: Int;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < var55.wid && e1Cy15 >= 0 && e1Cy15 < var55.hei) {
                            var wid2: Int;
                            wid2 = var55.wid;
                            var56 = var55.collisions[e1Cx15 + e1Cy15 * var55.wid] & 1 != 0;
                        } else {
                            var56 = true;
                        }
                    }
                    if (var56) {
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var var873: Int;
                        var873 = e1.cx - 1;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        var883 = owner4.sightCheckCase(var873, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        var cx16: Int;
                        cx16 = owner4.cx;
                        var cx17: Float;
                        cx17 = owner4.cx;
                        var xr9: Float;
                        xr9 = owner4.xr;
                        var var892: Int;
                        var892 = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner4.cy;
                        var cy31: Float;
                        cy31 = owner4.cy;
                        var yr16: Float;
                        yr16 = owner4.yr;
                        var var898: Float;
                        var898 = (cy31 + owner4.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner4.hei;
                        var var905: Int;
                        var905 = Std.int((var898 - owner4.hei * 0.5) / 24.0);
                        var e1Cx17: Int;
                        e1Cx17 = e1.cx;
                        var e1Cx18: Float;
                        e1Cx18 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var var914: Int;
                        var914 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        var e1Cy17: Int;
                        e1Cy17 = e1.cy;
                        var e1Cy18: Float;
                        e1Cy18 = e1.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e1.yr;
                        var var920: Float;
                        var920 = (e1Cy18 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var var927: Int;
                        var927 = Std.int((var920 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var928: Int;
                            var928 = var892;
                            var var66: Int;
                            var66 = var905;
                            var var67: Int;
                            var67 = var914;
                            var var68: Int;
                            var68 = var927;
                            var var930: LevelMap;
                            if (owner4._level == null) {
                                var930 = null;
                            } else {
                                var930 = owner4._level.map;
                            }
                            var var59: LevelMap;
                            var var968: Array<Int>;
                            var var969: Int;
                            var var971: Int;
                            var var973: Int;
                            var var74: Bool;
                            if (var892 >= 0 && var892 < var930.wid && var905 >= 0 && var905 < var930.hei) {
                                var var949: Bool;
                                if (var892 >= 0 && var892 < var930.wid && var905 >= 0 && var905 < var930.hei) {
                                    var wid3: Int;
                                    wid3 = var930.wid;
                                    var949 = var930.collisions[var892 + var905 * var930.wid] & 1 != 0;
                                } else {
                                    var949 = true;
                                }
                                if (var949) {
                                    var wid5: Int;
                                    wid5 = var930.wid;
                                    if (var930.collisions[var892 + var905 * var930.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var59 = null;
                                            } else {
                                                var59 = owner4._level.map;
                                            }
                                            if (var892 >= 0 && var892 < var59.wid && var905 >= 0 && var905 < var59.hei) {
                                                var968 = var59.collisions;
                                                var969 = var59.wid;
                                                var971 = var892 + var905 * var969;
                                                var973 = var968[var971];
                                                if (var973 & 8 != 0) {
                                                    if (var892 < 0 || var892 >= var59.wid || var905 + 1 < 0 || var905 + 1 >= var59.hei || var59.collisions[var892 + (var905 + 1) * var59.wid] & 1 != 0) {
                                                        var74 = var892 >= 0 && var892 < var59.wid && var905 - 1 >= 0 && var905 - 1 < var59.hei && var59.collisions[var892 + (var905 - 1) * var59.wid] & 512 != 0;
                                                    } else {
                                                        var74 = true;
                                                    }
                                                } else {
                                                    var74 = false;
                                                }
                                            } else {
                                                var74 = false;
                                            }
                                        } else {
                                            var74 = false;
                                        }
                                    } else {
                                        var74 = true;
                                    }
                                } else {
                                    var74 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner4._level == null) {
                                        var59 = null;
                                    } else {
                                        var59 = owner4._level.map;
                                    }
                                    if (var892 >= 0 && var892 < var59.wid && var905 >= 0 && var905 < var59.hei) {
                                        var968 = var59.collisions;
                                        var969 = var59.wid;
                                        var971 = var892 + var905 * var969;
                                        var973 = var968[var971];
                                        if (var973 & 8 != 0) {
                                            if (var892 < 0 || var892 >= var59.wid || var905 + 1 < 0 || var905 + 1 >= var59.hei || var59.collisions[var892 + (var905 + 1) * var59.wid] & 1 != 0) {
                                                var74 = var892 >= 0 && var892 < var59.wid && var905 - 1 >= 0 && var905 - 1 < var59.hei && var59.collisions[var892 + (var905 - 1) * var59.wid] & 512 != 0;
                                            } else {
                                                var74 = true;
                                            }
                                        } else {
                                            var74 = false;
                                        }
                                    } else {
                                        var74 = false;
                                    }
                                } else {
                                    var74 = false;
                                }
                            }
                            var var76: Bool;
                            if (!var74) {
                                var var1016: LevelMap;
                                if (owner4._level == null) {
                                    var1016 = null;
                                } else {
                                    var1016 = owner4._level.map;
                                }
                                var var1018: Int;
                                var1018 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var1016.wid;
                                var var1021: Int;
                                var1021 = var892 + var905 * var1016.wid;
                                if (var1021 >= var1016.fastSpots.length) {
                                    var76 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var1016.fastSpots;
                                    var var77: SpotFlags;
                                    var77 = var1016.fastSpots[var1021];
                                    if (var77 != null) {
                                        var var1029: Int;
                                        if (var1018 > 31) {
                                            var1029 = var77.high;
                                        } else {
                                            var1029 = var77.low;
                                        }
                                        var76 = var1029 & 1 << var1018 != 0;
                                    } else {
                                        var76 = false;
                                    }
                                }
                            } else {
                                var76 = true;
                            }
                            var var1145: Bool;
                            if (var76) {
                                var var1035: LevelMap;
                                if (owner4._level == null) {
                                    var1035 = null;
                                } else {
                                    var1035 = owner4._level.map;
                                }
                                var var72: LevelMap;
                                var var1076: Array<Int>;
                                var var1077: Int;
                                var var1079: Int;
                                var var1081: Int;
                                var var78: Bool;
                                if (var914 >= 0 && var914 < var1035.wid && var927 >= 0 && var927 < var1035.hei) {
                                    var var1057: Bool;
                                    if (var914 >= 0 && var914 < var1035.wid && var927 >= 0 && var927 < var1035.hei) {
                                        var wid7: Int;
                                        wid7 = var1035.wid;
                                        var1057 = var1035.collisions[var914 + var927 * var1035.wid] & 1 != 0;
                                    } else {
                                        var1057 = true;
                                    }
                                    if (var1057) {
                                        var wid8: Int;
                                        wid8 = var1035.wid;
                                        if (var1035.collisions[var914 + var927 * var1035.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var72 = null;
                                                } else {
                                                    var72 = owner4._level.map;
                                                }
                                                if (var914 >= 0 && var914 < var72.wid && var927 >= 0 && var927 < var72.hei) {
                                                    var1076 = var72.collisions;
                                                    var1077 = var72.wid;
                                                    var1079 = var914 + var927 * var1077;
                                                    var1081 = var1076[var1079];
                                                    if (var1081 & 8 != 0) {
                                                        if (var914 < 0 || var914 >= var72.wid || var927 + 1 < 0 || var927 + 1 >= var72.hei || var72.collisions[var914 + (var927 + 1) * var72.wid] & 1 != 0) {
                                                            var78 = var914 >= 0 && var914 < var72.wid && var927 - 1 >= 0 && var927 - 1 < var72.hei && var72.collisions[var914 + (var927 - 1) * var72.wid] & 512 != 0;
                                                        } else {
                                                            var78 = true;
                                                        }
                                                    } else {
                                                        var78 = false;
                                                    }
                                                } else {
                                                    var78 = false;
                                                }
                                            } else {
                                                var78 = false;
                                            }
                                        } else {
                                            var78 = true;
                                        }
                                    } else {
                                        var78 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var72 = null;
                                        } else {
                                            var72 = owner4._level.map;
                                        }
                                        if (var914 >= 0 && var914 < var72.wid && var927 >= 0 && var927 < var72.hei) {
                                            var1076 = var72.collisions;
                                            var1077 = var72.wid;
                                            var1079 = var914 + var927 * var1077;
                                            var1081 = var1076[var1079];
                                            if (var1081 & 8 != 0) {
                                                if (var914 < 0 || var914 >= var72.wid || var927 + 1 < 0 || var927 + 1 >= var72.hei || var72.collisions[var914 + (var927 + 1) * var72.wid] & 1 != 0) {
                                                    var78 = var914 >= 0 && var914 < var72.wid && var927 - 1 >= 0 && var927 - 1 < var72.hei && var72.collisions[var914 + (var927 - 1) * var72.wid] & 512 != 0;
                                                } else {
                                                    var78 = true;
                                                }
                                            } else {
                                                var78 = false;
                                            }
                                        } else {
                                            var78 = false;
                                        }
                                    } else {
                                        var78 = false;
                                    }
                                }
                                var var79: Bool;
                                if (!var78) {
                                    var var1126: LevelMap;
                                    if (owner4._level == null) {
                                        var1126 = null;
                                    } else {
                                        var1126 = owner4._level.map;
                                    }
                                    var var1128: Int;
                                    var1128 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var1126.wid;
                                    var var1131: Int;
                                    var1131 = var914 + var927 * var1126.wid;
                                    if (var1131 >= var1126.fastSpots.length) {
                                        var79 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1126.fastSpots;
                                        var var1136: SpotFlags;
                                        var1136 = var1126.fastSpots[var1131];
                                        if (var1136 != null) {
                                            var var1140: Int;
                                            if (var1128 > 31) {
                                                var1140 = var1136.high;
                                            } else {
                                                var1140 = var1136.low;
                                            }
                                            var79 = var1140 & 1 << var1128 != 0;
                                        } else {
                                            var79 = false;
                                        }
                                    }
                                } else {
                                    var79 = true;
                                }
                                var1145 = !var79;
                            } else {
                                var1145 = true;
                            }
                            if (var1145) {
                                var883 = false;
                            } else {
                                var var1148: Int;
                                var1148 = var927 - var905;
                                var var1149: Int;
                                var1149 = var914 - var892;
                                var var1151: Int;
                                var1151 = (var1148 < 0 ? -var1148 : var1148);
                                var var1153: Int;
                                var1153 = (var1149 < 0 ? -var1149 : var1149);
                                var var1154: Bool;
                                var1154 = var1151 > var1153;
                                if (var1151 > var1153) {
                                    var928 = var905;
                                    var66 = var892;
                                    var67 = var927;
                                    var68 = var914;
                                }
                                if (var67 < var928) {
                                    var var1155: Int;
                                    var1155 = var928;
                                    var928 = var67;
                                    var67 = var1155;
                                    var var1156: Int;
                                    var1156 = var66;
                                    var66 = var68;
                                    var68 = var1156;
                                }
                                var var1157: Int;
                                var1157 = var67 - var928;
                                var var1158: Int;
                                var1158 = var68 - var66;
                                var var1160: Int;
                                var1160 = Math.floor((var68 - var66 < 0 ? -var1158 : var1158));
                                var var1164: Int;
                                var1164 = Math.floor(var1157 / 2.0);
                                var var83: Int;
                                var83 = var66;
                                var var84: Int;
                                var84 = (var66 < var68 ? 1 : -1);
                                var var1165: Bool;
                                var1165 = true;
                                if (var1154) {
                                    var var86: Int;
                                    var86 = var67 + 1;
                                    for (var1166 in var928...var86) {
                                        var var1168: LevelMap;
                                        if (owner4._level == null) {
                                            var1168 = null;
                                        } else {
                                            var1168 = owner4._level.map;
                                        }
                                        var var1201: LevelMap;
                                        var var1207: Array<Int>;
                                        var var1208: Int;
                                        var var1210: Int;
                                        var var1212: Int;
                                        var var92: Bool;
                                        if (var83 >= 0 && var83 < var1168.wid && var1166 >= 0 && var1166 < var1168.hei) {
                                            var var1187: Bool;
                                            if (var83 >= 0 && var83 < var1168.wid && var1166 >= 0 && var1166 < var1168.hei) {
                                                var wid4: Int;
                                                wid4 = var1168.wid;
                                                var1187 = var1168.collisions[var83 + var1166 * var1168.wid] & 1 != 0;
                                            } else {
                                                var1187 = true;
                                            }
                                            if (var1187) {
                                                var wid10: Int;
                                                wid10 = var1168.wid;
                                                if (var1168.collisions[var83 + var1166 * var1168.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner4._level == null) {
                                                            var1201 = null;
                                                        } else {
                                                            var1201 = owner4._level.map;
                                                        }
                                                        if (var83 >= 0 && var83 < var1201.wid && var1166 >= 0 && var1166 < var1201.hei) {
                                                            var1207 = var1201.collisions;
                                                            var1208 = var1201.wid;
                                                            var1210 = var83 + var1166 * var1208;
                                                            var1212 = var1207[var1210];
                                                            if (var1212 & 8 != 0) {
                                                                if (var83 < 0 || var83 >= var1201.wid || var1166 + 1 < 0 || var1166 + 1 >= var1201.hei || var1201.collisions[var83 + (var1166 + 1) * var1201.wid] & 1 != 0) {
                                                                    var92 = var83 >= 0 && var83 < var1201.wid && var1166 - 1 >= 0 && var1166 - 1 < var1201.hei && var1201.collisions[var83 + (var1166 - 1) * var1201.wid] & 512 != 0;
                                                                } else {
                                                                    var92 = true;
                                                                }
                                                            } else {
                                                                var92 = false;
                                                            }
                                                        } else {
                                                            var92 = false;
                                                        }
                                                    } else {
                                                        var92 = false;
                                                    }
                                                } else {
                                                    var92 = true;
                                                }
                                            } else {
                                                var92 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var1201 = null;
                                                } else {
                                                    var1201 = owner4._level.map;
                                                }
                                                if (var83 >= 0 && var83 < var1201.wid && var1166 >= 0 && var1166 < var1201.hei) {
                                                    var1207 = var1201.collisions;
                                                    var1208 = var1201.wid;
                                                    var1210 = var83 + var1166 * var1208;
                                                    var1212 = var1207[var1210];
                                                    if (var1212 & 8 != 0) {
                                                        if (var83 < 0 || var83 >= var1201.wid || var1166 + 1 < 0 || var1166 + 1 >= var1201.hei || var1201.collisions[var83 + (var1166 + 1) * var1201.wid] & 1 != 0) {
                                                            var92 = var83 >= 0 && var83 < var1201.wid && var1166 - 1 >= 0 && var1166 - 1 < var1201.hei && var1201.collisions[var83 + (var1166 - 1) * var1201.wid] & 512 != 0;
                                                        } else {
                                                            var92 = true;
                                                        }
                                                    } else {
                                                        var92 = false;
                                                    }
                                                } else {
                                                    var92 = false;
                                                }
                                            } else {
                                                var92 = false;
                                            }
                                        }
                                        var var94: Bool;
                                        if (!var92) {
                                            var var1255: LevelMap;
                                            if (owner4._level == null) {
                                                var1255 = null;
                                            } else {
                                                var1255 = owner4._level.map;
                                            }
                                            var var1257: Int;
                                            var1257 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var1255.wid;
                                            var var1260: Int;
                                            var1260 = var83 + var1166 * var1255.wid;
                                            if (var1260 >= var1255.fastSpots.length) {
                                                var94 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1255.fastSpots;
                                                var var1265: SpotFlags;
                                                var1265 = var1255.fastSpots[var1260];
                                                if (var1265 != null) {
                                                    var var1269: Int;
                                                    if (var1257 > 31) {
                                                        var1269 = var1265.high;
                                                    } else {
                                                        var1269 = var1265.low;
                                                    }
                                                    var94 = var1269 & 1 << var1257 != 0;
                                                } else {
                                                    var94 = false;
                                                }
                                            }
                                        } else {
                                            var94 = true;
                                        }
                                        if (!var94) {
                                            var1165 = false;
                                            break;
                                        }
                                        var var1275: Int;
                                        var1275 = var1164 - var1160;
                                        var1164 = var1275;
                                        if (var1275 < 0) {
                                            var83 += var84;
                                            var1164 += var1157;
                                        }
                                    }
                                } else {
                                    var var1281: Int;
                                    var1281 = var67 + 1;
                                    for (var1282 in var928...var1281) {
                                        var var1284: LevelMap;
                                        if (owner4._level == null) {
                                            var1284 = null;
                                        } else {
                                            var1284 = owner4._level.map;
                                        }
                                        var var1320: LevelMap;
                                        var var1326: Array<Int>;
                                        var var1327: Int;
                                        var var1329: Int;
                                        var var1331: Int;
                                        var var1375: Bool;
                                        if (var1282 >= 0 && var1282 < var1284.wid && var83 >= 0 && var83 < var1284.hei) {
                                            var var1306: Bool;
                                            if (var1282 >= 0 && var1282 < var1284.wid && var83 >= 0 && var83 < var1284.hei) {
                                                var wid12: Int;
                                                wid12 = var1284.wid;
                                                var1306 = var1284.collisions[var1282 + var83 * var1284.wid] & 1 != 0;
                                            } else {
                                                var1306 = true;
                                            }
                                            if (var1306) {
                                                var wid13: Int;
                                                wid13 = var1284.wid;
                                                if (var1284.collisions[var1282 + var83 * var1284.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner4._level == null) {
                                                            var1320 = null;
                                                        } else {
                                                            var1320 = owner4._level.map;
                                                        }
                                                        if (var1282 >= 0 && var1282 < var1320.wid && var83 >= 0 && var83 < var1320.hei) {
                                                            var1326 = var1320.collisions;
                                                            var1327 = var1320.wid;
                                                            var1329 = var1282 + var83 * var1327;
                                                            var1331 = var1326[var1329];
                                                            if (var1331 & 8 != 0) {
                                                                if (var1282 < 0 || var1282 >= var1320.wid || var83 + 1 < 0 || var83 + 1 >= var1320.hei || var1320.collisions[var1282 + (var83 + 1) * var1320.wid] & 1 != 0) {
                                                                    var1375 = var1282 >= 0 && var1282 < var1320.wid && var83 - 1 >= 0 && var83 - 1 < var1320.hei && var1320.collisions[var1282 + (var83 - 1) * var1320.wid] & 512 != 0;
                                                                } else {
                                                                    var1375 = true;
                                                                }
                                                            } else {
                                                                var1375 = false;
                                                            }
                                                        } else {
                                                            var1375 = false;
                                                        }
                                                    } else {
                                                        var1375 = false;
                                                    }
                                                } else {
                                                    var1375 = true;
                                                }
                                            } else {
                                                var1375 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var1320 = null;
                                                } else {
                                                    var1320 = owner4._level.map;
                                                }
                                                if (var1282 >= 0 && var1282 < var1320.wid && var83 >= 0 && var83 < var1320.hei) {
                                                    var1326 = var1320.collisions;
                                                    var1327 = var1320.wid;
                                                    var1329 = var1282 + var83 * var1327;
                                                    var1331 = var1326[var1329];
                                                    if (var1331 & 8 != 0) {
                                                        if (var1282 < 0 || var1282 >= var1320.wid || var83 + 1 < 0 || var83 + 1 >= var1320.hei || var1320.collisions[var1282 + (var83 + 1) * var1320.wid] & 1 != 0) {
                                                            var1375 = var1282 >= 0 && var1282 < var1320.wid && var83 - 1 >= 0 && var83 - 1 < var1320.hei && var1320.collisions[var1282 + (var83 - 1) * var1320.wid] & 512 != 0;
                                                        } else {
                                                            var1375 = true;
                                                        }
                                                    } else {
                                                        var1375 = false;
                                                    }
                                                } else {
                                                    var1375 = false;
                                                }
                                            } else {
                                                var1375 = false;
                                            }
                                        }
                                        var var1385: Bool;
                                        if (!var1375) {
                                            var var1377: LevelMap;
                                            if (owner4._level == null) {
                                                var1377 = null;
                                            } else {
                                                var1377 = owner4._level.map;
                                            }
                                            var var1379: Int;
                                            var1379 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var1377.wid;
                                            var var1382: Int;
                                            var1382 = var1282 + var83 * var1377.wid;
                                            if (var1382 >= var1377.fastSpots.length) {
                                                var1385 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1377.fastSpots;
                                                var var1388: SpotFlags;
                                                var1388 = var1377.fastSpots[var1382];
                                                if (var1388 != null) {
                                                    var var1392: Int;
                                                    if (var1379 > 31) {
                                                        var1392 = var1388.high;
                                                    } else {
                                                        var1392 = var1388.low;
                                                    }
                                                    var1385 = var1392 & 1 << var1379 != 0;
                                                } else {
                                                    var1385 = false;
                                                }
                                            }
                                        } else {
                                            var1385 = true;
                                        }
                                        if (!var1385) {
                                            var1165 = false;
                                            break;
                                        }
                                        var var1398: Int;
                                        var1398 = var1164 - var1160;
                                        var1164 = var1398;
                                        if (var1398 < 0) {
                                            var83 += var84;
                                            var1164 += var1157;
                                        }
                                    }
                                }
                                var883 = var1165;
                            }
                        } else {
                            var var1402: Int;
                            var1402 = var892;
                            var var1403: Int;
                            var1403 = var905;
                            var var1404: Int;
                            var1404 = var914;
                            var var1405: Int;
                            var1405 = var927;
                            var var95: ((Int, Int) -> Bool);
                            if (false) {
                                var95 = owner4.isPositionEmptyWithoutOneWay;
                            } else {
                                var95 = owner4.isPositionEmpty;
                            }
                            if (var95(var892, var905) && var95(var914, var927)) {
                                var var1409: Int;
                                var1409 = var927 - var905;
                                var var1410: Int;
                                var1410 = var914 - var892;
                                var var1412: Int;
                                var1412 = (var1409 < 0 ? -var1409 : var1409);
                                var var1414: Int;
                                var1414 = (var1410 < 0 ? -var1410 : var1410);
                                var var1415: Bool;
                                var1415 = var1412 > var1414;
                                if (var1412 > var1414) {
                                    var1402 = var905;
                                    var1403 = var892;
                                    var1404 = var927;
                                    var1405 = var914;
                                }
                                if (var1404 < var1402) {
                                    var var1416: Int;
                                    var1416 = var1402;
                                    var1402 = var1404;
                                    var1404 = var1416;
                                    var var1417: Int;
                                    var1417 = var1403;
                                    var1403 = var1405;
                                    var1405 = var1417;
                                }
                                var var1418: Int;
                                var1418 = var1404 - var1402;
                                var var1419: Int;
                                var1419 = var1405 - var1403;
                                var var1423: Int;
                                var1423 = Math.floor((var1405 - var1403 < 0 ? -var1419 : var1419));
                                var var1427: Int;
                                var1427 = Math.floor(var1418 / 2.0);
                                var var1428: Int;
                                var1428 = var1403;
                                var var1429: Int;
                                var1429 = (var1403 < var1405 ? 1 : -1);
                                var var1430: Bool;
                                var1430 = true;
                                if (var1415) {
                                    var var1433: Int;
                                    var1433 = var1404 + 1;
                                    for (var1434 in var1402...var1433) {
                                        var var1435: Bool;
                                        var1435 = var95(var1428, var1434);
                                        if (!var1435) {
                                            var1430 = false;
                                            break;
                                        }
                                        var var1437: Int;
                                        var1437 = var1427 - var1423;
                                        var1427 = var1437;
                                        if (var1437 < 0) {
                                            var1428 += var1429;
                                            var1427 += var1418;
                                        }
                                    }
                                } else {
                                    var var1443: Int;
                                    var1443 = var1404 + 1;
                                    for (var1444 in var1402...var1443) {
                                        var var1445: Bool;
                                        var1445 = var95(var1444, var1428);
                                        if (!var1445) {
                                            var1430 = false;
                                            break;
                                        }
                                        var var1447: Int;
                                        var1447 = var1427 - var1423;
                                        var1427 = var1447;
                                        if (var1447 < 0) {
                                            var1428 += var1429;
                                            var1427 += var1418;
                                        }
                                    }
                                }
                                var883 = var1430;
                            } else {
                                var883 = false;
                            }
                        }
                    }
                } else {
                    var883 = false;
                }
                if (var883) {
                    var owner5: Entity;
                    owner5 = this.owner;
                    var item6: tool.InventItem;
                    item6 = this.item;
                    var var1454: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var1454 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam2588):
                                    var21 = enumParam2588;
                                case Active(enumParam2589):
                                    var21 = enumParam2589;
                                case Talisman(enumParam2590):
                                    var21 = enumParam2590;
                                case BagItem(enumParam2591):
                                    var21 = enumParam2591;
                                case __D_Passive:
                                    var21 = null;
                                case Consumable(enumParam2592):
                                    var21 = enumParam2592;
                                case PreciousLoot(enumParam2593):
                                    var21 = enumParam2593;
                                case Meta(enumParam2594):
                                    var21 = enumParam2594;
                                case Perk(enumParam2595):
                                    var21 = enumParam2595;
                                case Skin(enumParam2596):
                                    var21 = enumParam2596;
                                case Head(enumParam2597):
                                    var21 = enumParam2597;
                                case Aspect(enumParam2598):
                                    var21 = enumParam2598;
                                case BossRushStatueUnlock(enumParam2599):
                                    var21 = enumParam2599;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(var21);
                        }
                        var1454 = item7._itemData;
                    }
                    var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props3 = var1454.props;
                    var propsDps: Dynamic;
                    propsDps = var1454.props.dps;
                    var var1481: Float;
                    if (propsDps == null) {
                        var1481 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1481 = cast(propsDps, Float);
                            case TBool:
                                var1481 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var100):
                                if (var100 != hl.types.ArrayBase) {
                                    if (var100 != String) {
                                        var1481 = 0.0;
                                    } else {
                                        var var1601: String;
                                        if (propsDps == null) {
                                            var1601 = null;
                                        } else {
                                            var1601 = Std.string(propsDps);
                                        }
                                        var21 = var1601.substr(1, 999);
                                        var1481 = cast(Std.parseInt("0x" + var21), Int);
                                    }
                                } else {
                                    var var103: Array<Float>;
                                    var103 = propsDps;
                                    if (var103.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1500: Float;
                                            var1500 = var103[0];
                                            var var1509: Float;
                                            if (null == null) {
                                                var1509 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = null.seed;
                                                var var1514: Float;
                                                var1514 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1514;
                                                var1509 = 0.9 + ((Std.int(var1514) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var1527: Float;
                                            var1527 = var1500 * var1509;
                                            var typeof3: Type.ValueType;
                                            typeof3 = Type.typeof(var103[0]);
                                            var var105: Type.ValueType;
                                            var105 = Type.ValueType.TInt;
                                            var var1540: Float;
                                            if (typeof3 == var105) {
                                                var1540 = Std.int((var1527 > 0.0 ? var1527 + 0.5 : (var1527 < 0.0 ? var1527 - 0.5 : 0.0)));
                                            } else {
                                                var1540 = var1527;
                                            }
                                            var1481 = var1540;
                                        } else {
                                            var1481 = var103[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1481 = (var103[0] + var103[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var1558: Float;
                                                var1558 = var103[0];
                                                var1481 = var1558 + Math.random() * (var103[1] - var1558);
                                            } else {
                                                var var1574: Float;
                                                var1574 = var103[0];
                                                var seed3: Float;
                                                seed3 = null.seed;
                                                var var1582: Float;
                                                var1582 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1582;
                                                var1481 = var1574 + ((Std.int(var1582) & 1073741823) : Int) % 10007 / 10007.0 * (var103[1] - var1574);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1481 = 0.0;
                        }
                    }
                    var var106: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var106 = null;
                    } else {
                        var item8: tool.InventItem;
                        item8 = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind6: tool.InventItemKind;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam2600):
                                    var21 = enumParam2600;
                                case Active(enumParam2601):
                                    var21 = enumParam2601;
                                case Talisman(enumParam2602):
                                    var21 = enumParam2602;
                                case BagItem(enumParam2603):
                                    var21 = enumParam2603;
                                case __D_Passive:
                                    var21 = null;
                                case Consumable(enumParam2604):
                                    var21 = enumParam2604;
                                case PreciousLoot(enumParam2605):
                                    var21 = enumParam2605;
                                case Meta(enumParam2606):
                                    var21 = enumParam2606;
                                case Perk(enumParam2607):
                                    var21 = enumParam2607;
                                case Skin(enumParam2608):
                                    var21 = enumParam2608;
                                case Head(enumParam2609):
                                    var21 = enumParam2609;
                                case Aspect(enumParam2610):
                                    var21 = enumParam2610;
                                case BossRushStatueUnlock(enumParam2611):
                                    var21 = enumParam2611;
                            }
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(var21);
                        }
                        var106 = item8._itemData;
                    }
                    var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props4 = var106.props;
                    atk = tool.atk.AttackUtils.createFromHeroItem(owner5, item6, var1481 * cast(var106.props.tick, Float));
                    atk.dmgMultiplier *= tierDamage;
                    atk.dmgMultiplier += tierDamage;
                    atk.addTag(7);
                    atk.breachBonus = 1.0;
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.isSuccess()) {
                        var owner2: Entity;
                        owner2 = this.owner;
                        e1.bump(this.owner.dir * 0.03, 0.0, null);
                    }
                }
            }
            var var1665: Bool;
            if (this.owner._level != null) {
                var var109: Null<Int>;
                var109 = 5;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                if (null != null) {
                    var1665 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var1665 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var109 != null) {
                            var1665 = infosFlagsProps.gameplayFlags & 1 << cast(var109, Int) != 0;
                        } else {
                            if (null != null) {
                                var1665 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var1665 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                var1665 = false;
            }
            if (var1665) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var var1702: Bool;
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var var1705: Float;
                                if (hitArea.relativeTo == null) {
                                    var1705 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo43: Entity;
                                    hitAreaRelativeTo43 = hitArea.relativeTo;
                                    var cx18: Int;
                                    cx18 = hitAreaRelativeTo43.cx;
                                    var cx19: Float;
                                    cx19 = hitAreaRelativeTo43.cx;
                                    var xr10: Float;
                                    xr10 = hitAreaRelativeTo43.xr;
                                    var var1712: Float;
                                    var1712 = (cx19 + hitAreaRelativeTo43.xr) * 24.0;
                                    var hitAreaRelativeTo44: Entity;
                                    hitAreaRelativeTo44 = hitArea.relativeTo;
                                    var1705 = var1712 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var entityCx: Int;
                                entityCx = entity.cx;
                                var entityCx2: Float;
                                entityCx2 = entity.cx;
                                var entityXr: Float;
                                entityXr = entity.xr;
                                var var1723: Float;
                                var1723 = (entityCx2 + entity.xr) * 24.0;
                                var entityRadius: Float;
                                entityRadius = entity.radius;
                                var var1725: Float;
                                var1725 = var1723 - entity.radius;
                                var hitAreaWidPx11: Float;
                                hitAreaWidPx11 = hitArea.widPx;
                                var var1768: Bool;
                                if (var1705 >= var1725 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var1737: Float;
                                    if (hitArea.relativeTo == null) {
                                        var1737 = hitArea.x;
                                    } else {
                                        var hitAreaRelativeTo45: Entity;
                                        hitAreaRelativeTo45 = hitArea.relativeTo;
                                        var cx20: Int;
                                        cx20 = hitAreaRelativeTo45.cx;
                                        var cx21: Float;
                                        cx21 = hitAreaRelativeTo45.cx;
                                        var xr11: Float;
                                        xr11 = hitAreaRelativeTo45.xr;
                                        var var1744: Float;
                                        var1744 = (cx21 + hitAreaRelativeTo45.xr) * 24.0;
                                        var hitAreaRelativeTo46: Entity;
                                        hitAreaRelativeTo46 = hitArea.relativeTo;
                                        var1737 = var1744 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var entityCx3: Int;
                                    entityCx3 = entity.cx;
                                    var entityCx4: Float;
                                    entityCx4 = entity.cx;
                                    var entityXr2: Float;
                                    entityXr2 = entity.xr;
                                    var var1755: Float;
                                    var1755 = (entityCx4 + entity.xr) * 24.0;
                                    var entityRadius2: Float;
                                    entityRadius2 = entity.radius;
                                    var var1757: Float;
                                    var1757 = var1755 + entity.radius;
                                    var hitAreaWidPx12: Float;
                                    hitAreaWidPx12 = hitArea.widPx;
                                    var1768 = var1737 < var1757 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1768 = false;
                                }
                                var var1828: Bool;
                                if (var1768) {
                                    var var1770: Float;
                                    if (hitArea.relativeTo == null) {
                                        var1770 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo47: Entity;
                                        hitAreaRelativeTo47 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo48: Entity;
                                            hitAreaRelativeTo48 = hitArea.relativeTo;
                                            var cy32: Int;
                                            cy32 = hitAreaRelativeTo48.cy;
                                            var cy33: Float;
                                            cy33 = hitAreaRelativeTo48.cy;
                                            var yr17: Float;
                                            yr17 = hitAreaRelativeTo48.yr;
                                            var var1785: Float;
                                            var1785 = (cy33 + hitAreaRelativeTo48.yr) * 24.0;
                                            var hitAreaRelativeTo49: Entity;
                                            hitAreaRelativeTo49 = hitArea.relativeTo;
                                            var1770 = var1785 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo50: Entity;
                                            hitAreaRelativeTo50 = hitArea.relativeTo;
                                            var cy34: Int;
                                            cy34 = hitAreaRelativeTo50.cy;
                                            var cy35: Float;
                                            cy35 = hitAreaRelativeTo50.cy;
                                            var yr18: Float;
                                            yr18 = hitAreaRelativeTo50.yr;
                                            var var1798: Float;
                                            var1798 = (cy35 + hitAreaRelativeTo50.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = hitAreaRelativeTo50.hei;
                                            var1770 = var1798 - hitAreaRelativeTo50.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy: Int;
                                    entityCy = entity.cy;
                                    var entityCy2: Float;
                                    entityCy2 = entity.cy;
                                    var entityYr: Float;
                                    entityYr = entity.yr;
                                    var var1809: Float;
                                    var1809 = (entityCy2 + entity.yr) * 24.0;
                                    var entityHei: Float;
                                    entityHei = entity.hei;
                                    var var1813: Float;
                                    var1813 = var1809 - entity.hei * 0.5;
                                    var entityHei2: Float;
                                    entityHei2 = entity.hei;
                                    var var1817: Float;
                                    var1817 = var1813 - entity.hei * 0.5;
                                    var hitAreaWidPx13: Float;
                                    hitAreaWidPx13 = hitArea.widPx;
                                    var1828 = var1770 >= var1817 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1828 = false;
                                }
                                if (var1828) {
                                    var var1830: Float;
                                    if (hitArea.relativeTo == null) {
                                        var1830 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo51: Entity;
                                        hitAreaRelativeTo51 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo52: Entity;
                                            hitAreaRelativeTo52 = hitArea.relativeTo;
                                            var cy36: Int;
                                            cy36 = hitAreaRelativeTo52.cy;
                                            var cy37: Float;
                                            cy37 = hitAreaRelativeTo52.cy;
                                            var yr19: Float;
                                            yr19 = hitAreaRelativeTo52.yr;
                                            var var1846: Float;
                                            var1846 = (cy37 + hitAreaRelativeTo52.yr) * 24.0;
                                            var hitAreaRelativeTo53: Entity;
                                            hitAreaRelativeTo53 = hitArea.relativeTo;
                                            var1830 = var1846 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo54: Entity;
                                            hitAreaRelativeTo54 = hitArea.relativeTo;
                                            var cy38: Int;
                                            cy38 = hitAreaRelativeTo54.cy;
                                            var cy39: Float;
                                            cy39 = hitAreaRelativeTo54.cy;
                                            var yr20: Float;
                                            yr20 = hitAreaRelativeTo54.yr;
                                            var var1859: Float;
                                            var1859 = (cy39 + hitAreaRelativeTo54.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = hitAreaRelativeTo54.hei;
                                            var1830 = var1859 - hitAreaRelativeTo54.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy3: Int;
                                    entityCy3 = entity.cy;
                                    var entityCy4: Float;
                                    entityCy4 = entity.cy;
                                    var entityYr2: Float;
                                    entityYr2 = entity.yr;
                                    var var1870: Float;
                                    var1870 = (entityCy4 + entity.yr) * 24.0;
                                    var entityHei3: Float;
                                    entityHei3 = entity.hei;
                                    var var1874: Float;
                                    var1874 = var1870 - entity.hei * 0.5;
                                    var entityHei4: Float;
                                    entityHei4 = entity.hei;
                                    var var1878: Float;
                                    var1878 = var1874 + entity.hei * 0.5;
                                    var hitAreaWidPx14: Float;
                                    hitAreaWidPx14 = hitArea.widPx;
                                    var1702 = var1830 < var1878 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1702 = false;
                                }
                            } else {
                                var var1892: Float;
                                if (hitArea.relativeTo == null) {
                                    var1892 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo55: Entity;
                                    hitAreaRelativeTo55 = hitArea.relativeTo;
                                    var cx22: Int;
                                    cx22 = hitAreaRelativeTo55.cx;
                                    var cx23: Float;
                                    cx23 = hitAreaRelativeTo55.cx;
                                    var xr12: Float;
                                    xr12 = hitAreaRelativeTo55.xr;
                                    var var1899: Float;
                                    var1899 = (cx23 + hitAreaRelativeTo55.xr) * 24.0;
                                    var hitAreaRelativeTo56: Entity;
                                    hitAreaRelativeTo56 = hitArea.relativeTo;
                                    var1892 = var1899 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var entityCx5: Int;
                                entityCx5 = entity.cx;
                                var entityCx6: Float;
                                entityCx6 = entity.cx;
                                var entityXr3: Float;
                                entityXr3 = entity.xr;
                                var var1910: Float;
                                var1910 = (entityCx6 + entity.xr) * 24.0;
                                var entityRadius3: Float;
                                entityRadius3 = entity.radius;
                                var var1912: Float;
                                var1912 = var1910 - entity.radius;
                                var hitAreaWidPx15: Float;
                                hitAreaWidPx15 = hitArea.widPx;
                                var var1943: Bool;
                                if (var1892 >= var1912 - hitArea.widPx * 0.5) {
                                    var var1918: Float;
                                    if (hitArea.relativeTo == null) {
                                        var1918 = hitArea.x;
                                    } else {
                                        var hitAreaRelativeTo57: Entity;
                                        hitAreaRelativeTo57 = hitArea.relativeTo;
                                        var cx24: Int;
                                        cx24 = hitAreaRelativeTo57.cx;
                                        var cx25: Float;
                                        cx25 = hitAreaRelativeTo57.cx;
                                        var xr13: Float;
                                        xr13 = hitAreaRelativeTo57.xr;
                                        var var1925: Float;
                                        var1925 = (cx25 + hitAreaRelativeTo57.xr) * 24.0;
                                        var hitAreaRelativeTo58: Entity;
                                        hitAreaRelativeTo58 = hitArea.relativeTo;
                                        var1918 = var1925 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var entityCx7: Int;
                                    entityCx7 = entity.cx;
                                    var entityCx8: Float;
                                    entityCx8 = entity.cx;
                                    var entityXr4: Float;
                                    entityXr4 = entity.xr;
                                    var var1936: Float;
                                    var1936 = (entityCx8 + entity.xr) * 24.0;
                                    var entityRadius4: Float;
                                    entityRadius4 = entity.radius;
                                    var var1938: Float;
                                    var1938 = var1936 + entity.radius;
                                    var hitAreaWidPx16: Float;
                                    hitAreaWidPx16 = hitArea.widPx;
                                    var1943 = var1918 < var1938 + hitArea.widPx * 0.5;
                                } else {
                                    var1943 = false;
                                }
                                var var1998: Bool;
                                if (var1943) {
                                    var var1945: Float;
                                    if (hitArea.relativeTo == null) {
                                        var1945 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo59: Entity;
                                        hitAreaRelativeTo59 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo60: Entity;
                                            hitAreaRelativeTo60 = hitArea.relativeTo;
                                            var cy40: Int;
                                            cy40 = hitAreaRelativeTo60.cy;
                                            var cy41: Float;
                                            cy41 = hitAreaRelativeTo60.cy;
                                            var yr21: Float;
                                            yr21 = hitAreaRelativeTo60.yr;
                                            var var1961: Float;
                                            var1961 = (cy41 + hitAreaRelativeTo60.yr) * 24.0;
                                            var hitAreaRelativeTo61: Entity;
                                            hitAreaRelativeTo61 = hitArea.relativeTo;
                                            var1945 = var1961 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo62: Entity;
                                            hitAreaRelativeTo62 = hitArea.relativeTo;
                                            var cy42: Int;
                                            cy42 = hitAreaRelativeTo62.cy;
                                            var cy43: Float;
                                            cy43 = hitAreaRelativeTo62.cy;
                                            var yr22: Float;
                                            yr22 = hitAreaRelativeTo62.yr;
                                            var var1974: Float;
                                            var1974 = (cy43 + hitAreaRelativeTo62.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = hitAreaRelativeTo62.hei;
                                            var1945 = var1974 - hitAreaRelativeTo62.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy5: Int;
                                    entityCy5 = entity.cy;
                                    var entityCy6: Float;
                                    entityCy6 = entity.cy;
                                    var entityYr3: Float;
                                    entityYr3 = entity.yr;
                                    var var1985: Float;
                                    var1985 = (entityCy6 + entity.yr) * 24.0;
                                    var entityHei5: Float;
                                    entityHei5 = entity.hei;
                                    var var1989: Float;
                                    var1989 = var1985 - entity.hei * 0.5;
                                    var entityHei6: Float;
                                    entityHei6 = entity.hei;
                                    var var1993: Float;
                                    var1993 = var1989 - entity.hei * 0.5;
                                    var hitAreaHeiPx5: Float;
                                    hitAreaHeiPx5 = hitArea.heiPx;
                                    var1998 = var1945 >= var1993 - hitArea.heiPx * 0.5;
                                } else {
                                    var1998 = false;
                                }
                                if (var1998) {
                                    var var2000: Float;
                                    if (hitArea.relativeTo == null) {
                                        var2000 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo63: Entity;
                                        hitAreaRelativeTo63 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo64: Entity;
                                            hitAreaRelativeTo64 = hitArea.relativeTo;
                                            var cy44: Int;
                                            cy44 = hitAreaRelativeTo64.cy;
                                            var cy45: Float;
                                            cy45 = hitAreaRelativeTo64.cy;
                                            var yr23: Float;
                                            yr23 = hitAreaRelativeTo64.yr;
                                            var var2016: Float;
                                            var2016 = (cy45 + hitAreaRelativeTo64.yr) * 24.0;
                                            var hitAreaRelativeTo65: Entity;
                                            hitAreaRelativeTo65 = hitArea.relativeTo;
                                            var2000 = var2016 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo66: Entity;
                                            hitAreaRelativeTo66 = hitArea.relativeTo;
                                            var cy46: Int;
                                            cy46 = hitAreaRelativeTo66.cy;
                                            var cy47: Float;
                                            cy47 = hitAreaRelativeTo66.cy;
                                            var yr24: Float;
                                            yr24 = hitAreaRelativeTo66.yr;
                                            var var2029: Float;
                                            var2029 = (cy47 + hitAreaRelativeTo66.yr) * 24.0;
                                            var hei13: Float;
                                            hei13 = hitAreaRelativeTo66.hei;
                                            var2000 = var2029 - hitAreaRelativeTo66.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy7: Int;
                                    entityCy7 = entity.cy;
                                    var entityCy8: Float;
                                    entityCy8 = entity.cy;
                                    var entityYr4: Float;
                                    entityYr4 = entity.yr;
                                    var var2040: Float;
                                    var2040 = (entityCy8 + entity.yr) * 24.0;
                                    var entityHei7: Float;
                                    entityHei7 = entity.hei;
                                    var var2044: Float;
                                    var2044 = var2040 - entity.hei * 0.5;
                                    var entityHei8: Float;
                                    entityHei8 = entity.hei;
                                    var var2048: Float;
                                    var2048 = var2044 + entity.hei * 0.5;
                                    var hitAreaHeiPx6: Float;
                                    hitAreaHeiPx6 = hitArea.heiPx;
                                    var1702 = var2000 < var2048 + hitArea.heiPx * 0.5;
                                } else {
                                    var1702 = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var var2058: Float;
                                if (hitArea.relativeTo == null) {
                                    var2058 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo67: Entity;
                                    hitAreaRelativeTo67 = hitArea.relativeTo;
                                    var cx26: Int;
                                    cx26 = hitAreaRelativeTo67.cx;
                                    var cx27: Float;
                                    cx27 = hitAreaRelativeTo67.cx;
                                    var xr14: Float;
                                    xr14 = hitAreaRelativeTo67.xr;
                                    var var2063: Float;
                                    var2063 = cx27 + hitAreaRelativeTo67.xr;
                                    var hitAreaRelativeTo68: Entity;
                                    hitAreaRelativeTo68 = hitArea.relativeTo;
                                    var2058 = var2063 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var var2074: Float;
                                if (hitArea.relativeTo == null) {
                                    var2074 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo69: Entity;
                                    hitAreaRelativeTo69 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo70: Entity;
                                        hitAreaRelativeTo70 = hitArea.relativeTo;
                                        var cy48: Int;
                                        cy48 = hitAreaRelativeTo70.cy;
                                        var cy49: Float;
                                        cy49 = hitAreaRelativeTo70.cy;
                                        var yr25: Float;
                                        yr25 = hitAreaRelativeTo70.yr;
                                        var var2088: Float;
                                        var2088 = cy49 + hitAreaRelativeTo70.yr;
                                        var hitAreaRelativeTo71: Entity;
                                        hitAreaRelativeTo71 = hitArea.relativeTo;
                                        var2074 = var2088 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo72: Entity;
                                        hitAreaRelativeTo72 = hitArea.relativeTo;
                                        var cy50: Int;
                                        cy50 = hitAreaRelativeTo72.cy;
                                        var cy51: Float;
                                        cy51 = hitAreaRelativeTo72.cy;
                                        var yr26: Float;
                                        yr26 = hitAreaRelativeTo72.yr;
                                        var var2102: Float;
                                        var2102 = cy51 + hitAreaRelativeTo72.yr;
                                        var hei14: Float;
                                        hei14 = hitAreaRelativeTo72.hei;
                                        var2074 = var2102 * 24.0 - hitAreaRelativeTo72.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var entityCx9: Int;
                                entityCx9 = entity.cx;
                                var entityCx10: Float;
                                entityCx10 = entity.cx;
                                var entityXr5: Float;
                                entityXr5 = entity.xr;
                                var var2116: Float;
                                var2116 = (entityCx10 + entity.xr) * 24.0;
                                var entityCy9: Int;
                                entityCy9 = entity.cy;
                                var entityCy10: Float;
                                entityCy10 = entity.cy;
                                var entityYr5: Float;
                                entityYr5 = entity.yr;
                                var var2122: Float;
                                var2122 = (entityCy10 + entity.yr) * 24.0;
                                var entityHei9: Float;
                                entityHei9 = entity.hei;
                                var var2126: Float;
                                var2126 = var2122 - entity.hei * 0.5;
                                var hitAreaWidPx17: Float;
                                hitAreaWidPx17 = hitArea.widPx;
                                var var2140: Float;
                                var2140 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                var entityRadius5: Float;
                                entityRadius5 = entity.radius;
                                var var2142: Float;
                                var2142 = var2140 + entity.radius;
                                var hitAreaWidPx18: Float;
                                hitAreaWidPx18 = hitArea.widPx;
                                var var2145: Float;
                                var2145 = hitArea.widPx / 24.0;
                                var entityRadius6: Float;
                                entityRadius6 = entity.radius;
                                var1702 = (var2058 - var2116) * (var2058 - var2116) + (var2074 - var2126) * (var2074 - var2126) <= var2142 * (var2145 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var var2156: Float;
                                if (hitArea.relativeTo == null) {
                                    var2156 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo73: Entity;
                                    hitAreaRelativeTo73 = hitArea.relativeTo;
                                    var cx28: Int;
                                    cx28 = hitAreaRelativeTo73.cx;
                                    var cx29: Float;
                                    cx29 = hitAreaRelativeTo73.cx;
                                    var xr15: Float;
                                    xr15 = hitAreaRelativeTo73.xr;
                                    var var2161: Float;
                                    var2161 = cx29 + hitAreaRelativeTo73.xr;
                                    var hitAreaRelativeTo74: Entity;
                                    hitAreaRelativeTo74 = hitArea.relativeTo;
                                    var2156 = var2161 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var entityCx11: Int;
                                entityCx11 = entity.cx;
                                var entityCx12: Float;
                                entityCx12 = entity.cx;
                                var entityXr6: Float;
                                entityXr6 = entity.xr;
                                var var2175: Float;
                                var2175 = (entityCx12 + entity.xr) * 24.0;
                                var hitAreaWidPx19: Float;
                                hitAreaWidPx19 = hitArea.widPx;
                                var var2179: Float;
                                var2179 = var2156 - hitArea.widPx * 0.5;
                                var entityRadius7: Float;
                                entityRadius7 = entity.radius;
                                var var2214: Bool;
                                if (var2175 >= var2179 - entity.radius * 0.75) {
                                    var var2186: Float;
                                    if (hitArea.relativeTo == null) {
                                        var2186 = hitArea.x;
                                    } else {
                                        var hitAreaRelativeTo75: Entity;
                                        hitAreaRelativeTo75 = hitArea.relativeTo;
                                        var cx30: Int;
                                        cx30 = hitAreaRelativeTo75.cx;
                                        var cx31: Float;
                                        cx31 = hitAreaRelativeTo75.cx;
                                        var xr16: Float;
                                        xr16 = hitAreaRelativeTo75.xr;
                                        var var2191: Float;
                                        var2191 = cx31 + hitAreaRelativeTo75.xr;
                                        var hitAreaRelativeTo76: Entity;
                                        hitAreaRelativeTo76 = hitArea.relativeTo;
                                        var2186 = var2191 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var entityCx13: Int;
                                    entityCx13 = entity.cx;
                                    var entityCx14: Float;
                                    entityCx14 = entity.cx;
                                    var entityXr7: Float;
                                    entityXr7 = entity.xr;
                                    var var2203: Float;
                                    var2203 = entityCx14 + entity.xr;
                                    var hitAreaWidPx20: Float;
                                    hitAreaWidPx20 = hitArea.widPx;
                                    var var2209: Float;
                                    var2209 = var2186 + hitArea.widPx * 0.5;
                                    var entityRadius8: Float;
                                    entityRadius8 = entity.radius;
                                    var2214 = var2203 * 24.0 < var2209 + entity.radius * 0.75;
                                } else {
                                    var2214 = false;
                                }
                                var var2272: Bool;
                                if (var2214) {
                                    var var2217: Float;
                                    if (hitArea.relativeTo == null) {
                                        var2217 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo77: Entity;
                                        hitAreaRelativeTo77 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo78: Entity;
                                            hitAreaRelativeTo78 = hitArea.relativeTo;
                                            var cy52: Int;
                                            cy52 = hitAreaRelativeTo78.cy;
                                            var cy53: Float;
                                            cy53 = hitAreaRelativeTo78.cy;
                                            var yr27: Float;
                                            yr27 = hitAreaRelativeTo78.yr;
                                            var var2231: Float;
                                            var2231 = cy53 + hitAreaRelativeTo78.yr;
                                            var hitAreaRelativeTo79: Entity;
                                            hitAreaRelativeTo79 = hitArea.relativeTo;
                                            var2217 = var2231 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo80: Entity;
                                            hitAreaRelativeTo80 = hitArea.relativeTo;
                                            var cy54: Int;
                                            cy54 = hitAreaRelativeTo80.cy;
                                            var cy55: Float;
                                            cy55 = hitAreaRelativeTo80.cy;
                                            var yr28: Float;
                                            yr28 = hitAreaRelativeTo80.yr;
                                            var var2245: Float;
                                            var2245 = cy55 + hitAreaRelativeTo80.yr;
                                            var hei15: Float;
                                            hei15 = hitAreaRelativeTo80.hei;
                                            var2217 = var2245 * 24.0 - hitAreaRelativeTo80.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy11: Int;
                                    entityCy11 = entity.cy;
                                    var entityCy12: Float;
                                    entityCy12 = entity.cy;
                                    var entityYr6: Float;
                                    entityYr6 = entity.yr;
                                    var var2259: Float;
                                    var2259 = (entityCy12 + entity.yr) * 24.0;
                                    var entityHei10: Float;
                                    entityHei10 = entity.hei;
                                    var var2263: Float;
                                    var2263 = var2259 - entity.hei * 0.5;
                                    var hitAreaHeiPx7: Float;
                                    hitAreaHeiPx7 = hitArea.heiPx;
                                    var var2267: Float;
                                    var2267 = var2217 - hitArea.heiPx * 0.5;
                                    var entityRadius9: Float;
                                    entityRadius9 = entity.radius;
                                    var2272 = var2263 >= var2267 - entity.radius * 0.75;
                                } else {
                                    var2272 = false;
                                }
                                if (var2272) {
                                    var var2275: Float;
                                    if (hitArea.relativeTo == null) {
                                        var2275 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo81: Entity;
                                        hitAreaRelativeTo81 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo82: Entity;
                                            hitAreaRelativeTo82 = hitArea.relativeTo;
                                            var cy56: Int;
                                            cy56 = hitAreaRelativeTo82.cy;
                                            var cy57: Float;
                                            cy57 = hitAreaRelativeTo82.cy;
                                            var yr29: Float;
                                            yr29 = hitAreaRelativeTo82.yr;
                                            var var2289: Float;
                                            var2289 = cy57 + hitAreaRelativeTo82.yr;
                                            var hitAreaRelativeTo83: Entity;
                                            hitAreaRelativeTo83 = hitArea.relativeTo;
                                            var2275 = var2289 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo84: Entity;
                                            hitAreaRelativeTo84 = hitArea.relativeTo;
                                            var cy58: Int;
                                            cy58 = hitAreaRelativeTo84.cy;
                                            var cy59: Float;
                                            cy59 = hitAreaRelativeTo84.cy;
                                            var yr30: Float;
                                            yr30 = hitAreaRelativeTo84.yr;
                                            var var2303: Float;
                                            var2303 = cy59 + hitAreaRelativeTo84.yr;
                                            var hei16: Float;
                                            hei16 = hitAreaRelativeTo84.hei;
                                            var2275 = var2303 * 24.0 - hitAreaRelativeTo84.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy13: Int;
                                    entityCy13 = entity.cy;
                                    var entityCy14: Float;
                                    entityCy14 = entity.cy;
                                    var entityYr7: Float;
                                    entityYr7 = entity.yr;
                                    var var2317: Float;
                                    var2317 = (entityCy14 + entity.yr) * 24.0;
                                    var entityHei11: Float;
                                    entityHei11 = entity.hei;
                                    var var2321: Float;
                                    var2321 = var2317 - entity.hei * 0.5;
                                    var hitAreaHeiPx8: Float;
                                    hitAreaHeiPx8 = hitArea.heiPx;
                                    var var2325: Float;
                                    var2325 = var2275 + hitArea.heiPx * 0.5;
                                    var entityRadius10: Float;
                                    entityRadius10 = entity.radius;
                                    var1702 = var2321 < var2325 + entity.radius * 0.75;
                                } else {
                                    var1702 = false;
                                }
                            }
                        }
                    } else {
                        var1702 = false;
                    }
                    if (var1702 && this.owner.cy >= entity.cy) {
                        var owner6: Entity;
                        owner6 = this.owner;
                        var item9: tool.InventItem;
                        item9 = this.item;
                        var var2338: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var2338 = null;
                        } else {
                            var item10: tool.InventItem;
                            item10 = this.item;
                            if (item10._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem6 = Data.item;
                                var kind7: tool.InventItemKind;
                                kind7 = item10.kind;
                                switch (kind7) {
                                    case Weapon(enumParam2612):
                                        var21 = enumParam2612;
                                    case Active(enumParam2613):
                                        var21 = enumParam2613;
                                    case Talisman(enumParam2614):
                                        var21 = enumParam2614;
                                    case BagItem(enumParam2615):
                                        var21 = enumParam2615;
                                    case __D_Passive:
                                        var21 = null;
                                    case Consumable(enumParam2616):
                                        var21 = enumParam2616;
                                    case PreciousLoot(enumParam2617):
                                        var21 = enumParam2617;
                                    case Meta(enumParam2618):
                                        var21 = enumParam2618;
                                    case Perk(enumParam2619):
                                        var21 = enumParam2619;
                                    case Skin(enumParam2620):
                                        var21 = enumParam2620;
                                    case Head(enumParam2621):
                                        var21 = enumParam2621;
                                    case Aspect(enumParam2622):
                                        var21 = enumParam2622;
                                    case BossRushStatueUnlock(enumParam2623):
                                        var21 = enumParam2623;
                                }
                                var byId5: haxe.ds.StringMap<Dynamic>;
                                byId5 = dataItem6.byId;
                                item10._itemData = dataItem6.byId.get(var21);
                            }
                            var2338 = item10._itemData;
                        }
                        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                        props5 = var2338.props;
                        var propsDps2: Dynamic;
                        propsDps2 = var2338.props.dps;
                        var var2366: Float;
                        if (propsDps2 == null) {
                            var2366 = 0.0;
                        } else {
                            var typeof4: Type.ValueType;
                            typeof4 = Type.typeof(propsDps2);
                            switch (typeof4) {
                                case TInt, TFloat:
                                    var2366 = cast(propsDps2, Float);
                                case TBool:
                                    var2366 = (cast(propsDps2, Bool) == true ? 1.0 : 0.0);
                                case TClass(var2374):
                                    if (var2374 != hl.types.ArrayBase) {
                                        if (var2374 != String) {
                                            var2366 = 0.0;
                                        } else {
                                            var var2495: String;
                                            if (propsDps2 == null) {
                                                var2495 = null;
                                            } else {
                                                var2495 = Std.string(propsDps2);
                                            }
                                            var21 = var2495.substr(1, 999);
                                            var2366 = cast(Std.parseInt("0x" + var21), Int);
                                        }
                                    } else {
                                        var var2378: Array<Float>;
                                        var2378 = propsDps2;
                                        if (var2378.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var var2391: Float;
                                                var2391 = var2378[0];
                                                var var2400: Float;
                                                if (null == null) {
                                                    var2400 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var seed4: Float;
                                                    seed4 = null.seed;
                                                    var var2405: Float;
                                                    var2405 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var2405;
                                                    var2400 = 0.9 + ((Std.int(var2405) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var var2418: Float;
                                                var2418 = var2391 * var2400;
                                                var typeof5: Type.ValueType;
                                                typeof5 = Type.typeof(var2378[0]);
                                                var var2427: Type.ValueType;
                                                var2427 = Type.ValueType.TInt;
                                                var var2434: Float;
                                                if (typeof5 == var2427) {
                                                    var2434 = Std.int((var2418 > 0.0 ? var2418 + 0.5 : (var2418 < 0.0 ? var2418 - 0.5 : 0.0)));
                                                } else {
                                                    var2434 = var2418;
                                                }
                                                var2366 = var2434;
                                            } else {
                                                var2366 = var2378[0];
                                            }
                                        } else {
                                            if (false) {
                                                var2366 = (var2378[0] + var2378[1]) * 0.5;
                                            } else {
                                                if (null == null) {
                                                    var var2452: Float;
                                                    var2452 = var2378[0];
                                                    var2366 = var2452 + Math.random() * (var2378[1] - var2452);
                                                } else {
                                                    var var2468: Float;
                                                    var2468 = var2378[0];
                                                    var seed5: Float;
                                                    seed5 = null.seed;
                                                    var var2476: Float;
                                                    var2476 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var2476;
                                                    var2366 = var2468 + ((Std.int(var2476) & 1073741823) : Int) % 10007 / 10007.0 * (var2378[1] - var2468);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var2366 = 0.0;
                            }
                        }
                        var var2504: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                        if (this.item == null) {
                            var2504 = null;
                        } else {
                            var item11: tool.InventItem;
                            item11 = this.item;
                            if (item11._itemData == null) {
                                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem7 = Data.item;
                                var kind8: tool.InventItemKind;
                                kind8 = item11.kind;
                                switch (kind8) {
                                    case Weapon(enumParam2624):
                                        var21 = enumParam2624;
                                    case Active(enumParam2625):
                                        var21 = enumParam2625;
                                    case Talisman(enumParam2626):
                                        var21 = enumParam2626;
                                    case BagItem(enumParam2627):
                                        var21 = enumParam2627;
                                    case __D_Passive:
                                        var21 = null;
                                    case Consumable(enumParam2628):
                                        var21 = enumParam2628;
                                    case PreciousLoot(enumParam2629):
                                        var21 = enumParam2629;
                                    case Meta(enumParam2630):
                                        var21 = enumParam2630;
                                    case Perk(enumParam2631):
                                        var21 = enumParam2631;
                                    case Skin(enumParam2632):
                                        var21 = enumParam2632;
                                    case Head(enumParam2633):
                                        var21 = enumParam2633;
                                    case Aspect(enumParam2634):
                                        var21 = enumParam2634;
                                    case BossRushStatueUnlock(enumParam2635):
                                        var21 = enumParam2635;
                                }
                                var byId6: haxe.ds.StringMap<Dynamic>;
                                byId6 = dataItem7.byId;
                                item11._itemData = dataItem7.byId.get(var21);
                            }
                            var2504 = item11._itemData;
                        }
                        var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                        props6 = var2504.props;
                        atk = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, var2366 * cast(var2504.props.tick, Float));
                        atk.dmgMultiplier *= tierDamage;
                        atk.dmgMultiplier += tierDamage;
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(-1967128576) && timeLeft <= 0.0 && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        var tick: Float = 0.02 / tierDamage;
        var var18: String;
        if (timeLeft <= 2.0) {
            tick = 0.1;
            var anim: AnimManager = (cast this.owner : en.Hero).spr.get_anim();
            var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var13 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam235):
                            var18 = enumParam235;
                        case Active(enumParam236):
                            var18 = enumParam236;
                        case Talisman(enumParam237):
                            var18 = enumParam237;
                        case BagItem(enumParam238):
                            var18 = enumParam238;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam239):
                            var18 = enumParam239;
                        case PreciousLoot(enumParam240):
                            var18 = enumParam240;
                        case Meta(enumParam241):
                            var18 = enumParam241;
                        case Perk(enumParam242):
                            var18 = enumParam242;
                        case Skin(enumParam243):
                            var18 = enumParam243;
                        case Head(enumParam244):
                            var18 = enumParam244;
                        case Aspect(enumParam245):
                            var18 = enumParam245;
                        case BossRushStatueUnlock(enumParam246):
                            var18 = enumParam246;
                    }
                    item3._itemData = dataItem.byId.get(var18);
                }
                var13 = item3._itemData;
            }
            anim.setStateAnimSpeed("atkSpin", (1.0 + tierDamage / cast(var13.props.uses, Int)) * 0.75);
            var cd2: tool.Cooldown = this.cd;
            var var78: Float = (timeLeft <= 1.0 ? 0.2 : 0.4) * this.cd.baseFps;
            var var28: Bool;
            if (cd2.fastCheck.exists(-1788870656)) {
                var28 = true;
            } else {
                var var83: Float;
                var83 = Math.ffloor(var78 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(-1788870656);
                if (get2 != null && var83 < get2.frames && false) {
                } else {
                    if (var83 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var83;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(-1788870656, var83);
                            cd2.fastCheck.set(-1788870656, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var28 = false;
            }
            if (!var28) {
                var owner3: en.Hero;
                owner3 = (cast this.owner : en.Hero);
                var owner2: en.Hero;
                owner2 = (cast this.owner : en.Hero);
                FlashLight.create((cast this.owner : en.Hero)._level, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 16733440, 240.0, cast 2, 0.1, null);
            }
        }
        var cdFx: Bool = this.owner.cd.fastCheck.exists(1375731712);
        var charging: Bool = this.cd.fastCheck.exists(-1967128576);
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var135: Float = tick * this.owner.cd.baseFps;
        var var43: Bool;
        if (ownerCd.fastCheck.exists(1375731712)) {
            var43 = true;
        } else {
            var var142: Float = Math.ffloor(var135 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1375731712);
            if (get3 != null && var142 < get3.frames && false) {
            } else {
                if (var142 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var142;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(1375731712, var142);
                        ownerCd.fastCheck.set(1375731712, cdInst2);
                        ownerCd.cdList.push(cdInst2);
                    }
                }
            }
            var43 = false;
        }
        if (!var43 && !this.cd.fastCheck.exists(-1967128576)) {
            var var168: Int = this.fxTick + (tierDamage - 1);
            this.fxTick = var168;
            var var170: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var170 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam247):
                            var18 = enumParam247;
                        case Active(enumParam248):
                            var18 = enumParam248;
                        case Talisman(enumParam249):
                            var18 = enumParam249;
                        case BagItem(enumParam250):
                            var18 = enumParam250;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam251):
                            var18 = enumParam251;
                        case PreciousLoot(enumParam252):
                            var18 = enumParam252;
                        case Meta(enumParam253):
                            var18 = enumParam253;
                        case Perk(enumParam254):
                            var18 = enumParam254;
                        case Skin(enumParam255):
                            var18 = enumParam255;
                        case Head(enumParam256):
                            var18 = enumParam256;
                        case Aspect(enumParam257):
                            var18 = enumParam257;
                        case BossRushStatueUnlock(enumParam258):
                            var18 = enumParam258;
                    }
                    item4._itemData = dataItem2.byId.get(var18);
                }
                var170 = item4._itemData;
            }
            var isBlueFx: Bool = var168 >= (cast(var170.props.uses, Int) : Int) - 1;
            if (isBlueFx) {
                this.fxTick = 0;
            }
            var fx2: Fx = this.owner._level.fx;
            var owner4: Entity = this.owner;
            var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var48 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam259):
                            var18 = enumParam259;
                        case Active(enumParam260):
                            var18 = enumParam260;
                        case Talisman(enumParam261):
                            var18 = enumParam261;
                        case BagItem(enumParam262):
                            var18 = enumParam262;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam263):
                            var18 = enumParam263;
                        case PreciousLoot(enumParam264):
                            var18 = enumParam264;
                        case Meta(enumParam265):
                            var18 = enumParam265;
                        case Perk(enumParam266):
                            var18 = enumParam266;
                        case Skin(enumParam267):
                            var18 = enumParam267;
                        case Head(enumParam268):
                            var18 = enumParam268;
                        case Aspect(enumParam269):
                            var18 = enumParam269;
                        case BossRushStatueUnlock(enumParam270):
                            var18 = enumParam270;
                    }
                    item5._itemData = dataItem3.byId.get(var18);
                }
                var48 = item5._itemData;
            }
            fx2.spinner(owner4, cast(var48.props.width, Float) / 2.0 * 24.0, isBlueFx);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.dodgeSignal.remove(this.destroy);
        heroSignals.healSignal.remove(this.destroy);
        heroSignals.healFailedSignal.remove(this.destroy);
        heroSignals.throwHomunculusSignal.remove(this.destroy);
        heroSignals.weaponButtonPressedSignal.remove(this.destroy);
        heroSignals.cleanSignal.remove(this.destroy);
    }

    public override function getCLID(): Int {
        return pow.CollectorSpin.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.firstCast ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var fxTick2: Int = this.fxTick;
        if (fxTick2 >= 0 && fxTick2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = fxTick2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), fxTick2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("firstCast");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fxTick");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.CollectorSpin.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.firstCast = false;
        this.fxTick = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.firstCast = __ctx.input.get(__ctx.inPos++) != 0;
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fxTick = v;
    }

    public static function __anon_33856(): { var i: Int; @:optional var max: Null<Int>; } {
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        var var2: Int;
        if (timeLeft >= 0.0) {
            var2 = Std.int(timeLeft);
        } else {
            var var8: Int = Std.int(timeLeft);
            var2 = (timeLeft == var8 ? var8 : var8 - 1);
        }
        return { i: var2, max: null };
    }

    public static function __anon_33858(f: ((Int) -> Bool)): Bool {
        return f(62);
    }
}
