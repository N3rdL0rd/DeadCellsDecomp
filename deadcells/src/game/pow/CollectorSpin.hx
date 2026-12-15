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
        var var28: pr.Game;
        var hero2: en.Hero;
        var heroCd: tool.Cooldown;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var ret: Int = 0;
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.cd == null) {
            return ret;
        }
        var var5: Int = 1;
        var var26: Int = cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.uses, Int) + 1;
        for (i in var5...var26) {
            var28 = pr.Game.ME;
            hero2 = var28.hero;
            heroCd = var28.hero.cd;
            fastCheck2 = heroCd.fastCheck;
            if (heroCd.fastCheck.exists(-2002780160 | (i & 2097151))) {
                ret = i;
            }
        }
        return ret;
    }

    public static function getTimeLeft(): Float {
        var var31: pr.Game;
        var hero2: en.Hero;
        var heroCd: tool.Cooldown;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var var5: Float;
        var ret: Float = 0.0;
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.cd == null) {
            return ret;
        }
        var var7: Int = 1;
        var var29: Int = cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.uses, Int) + 1;
        for (i in var7...var29) {
            var31 = pr.Game.ME;
            hero2 = var31.hero;
            heroCd = var31.hero.cd;
            fastCheck2 = heroCd.fastCheck;
            if (heroCd.fastCheck.exists(-2002780160 | (i & 2097151))) {
                get2 = pr.Game.ME.hero.cd.fastCheck.get(-2002780160 | (i & 2097151));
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
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String;
        var var25: Int;
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var145: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        var var219: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var245: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var45: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var49: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var50: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var cdInst2: tool.Cooldown.CdInst;
        var var422: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item13: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var458: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item14: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var cdInst3: tool.Cooldown.CdInst;
        var var535: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item15: tool.InventItem;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var var570: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item16: tool.InventItem;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var cdInst4: tool.Cooldown.CdInst;
        var var623: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item17: tool.InventItem;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var var658: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item18: tool.InventItem;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind17: tool.InventItemKind;
        var var697: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item19: tool.InventItem;
        var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind18: tool.InventItemKind;
        var cdInst5: tool.Cooldown.CdInst;
        var var781: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item20: tool.InventItem;
        var dataItem18: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind19: tool.InventItemKind;
        var var807: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item21: tool.InventItem;
        var dataItem19: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind20: tool.InventItemKind;
        var var843: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item22: tool.InventItem;
        var dataItem20: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind21: tool.InventItemKind;
        var hudSkill: Skill;
        var assetsItemIcons: h2d.Tile;
        var pointCx: Int;
        var var80: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item23: tool.InventItem;
        var dataItem21: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind22: tool.InventItemKind;
        var var904: Int;
        var pointCy: Int;
        var var82: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item24: tool.InventItem;
        var dataItem22: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind23: tool.InventItemKind;
        var var929: Int;
        var var85: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item25: tool.InventItem;
        var dataItem23: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind24: tool.InventItemKind;
        var iconSize: Int;
        var var86: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item26: tool.InventItem;
        var dataItem24: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind25: tool.InventItemKind;
        this.fxTick = 0;
        this.firstCast = false;
        super(o, i);
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        i.getCountdown = __anon_33856;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = (cast this.owner : en.Hero).getGlowColorsData();
        var var14: Null<Int> = tool.Cooldown.Weapon.WEAPON_GLOW_KEY;
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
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
        if (var15.props.color == null) {
            var25 = 16777215;
        } else {
            if (this.item == null) {
                var26 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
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
            if (this.item == null) {
                var145 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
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
            if (this.item == null) {
                var35 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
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
                        cdInst = new tool.Cooldown.CdInst(-2002780159, var200);
                        ownerCd.fastCheck.set(-2002780159, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var owner3: en.Hero = (cast this.owner : en.Hero);
            if (this.item == null) {
                var219 = null;
            } else {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem5 = Data.item;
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
            if (this.item == null) {
                var245 = null;
            } else {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem6 = Data.item;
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
            if (this.item == null) {
                var45 = null;
            } else {
                item9 = this.item;
                if (item9._itemData == null) {
                    dataItem7 = Data.item;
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
            if (this.item == null) {
                var46 = null;
            } else {
                item10 = this.item;
                if (item10._itemData == null) {
                    dataItem8 = Data.item;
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
            if (this.item == null) {
                var49 = null;
            } else {
                item11 = this.item;
                if (item11._itemData == null) {
                    dataItem9 = Data.item;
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
            if (this.item == null) {
                var50 = null;
            } else {
                item12 = this.item;
                if (item12._itemData == null) {
                    dataItem10 = Data.item;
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
                        cdInst2 = new tool.Cooldown.CdInst(1264582656, var399);
                        cd2.fastCheck.set(1264582656, cdInst2);
                        cd2.cdList.push(cdInst2);
                    }
                }
            }
            var owner4: en.Hero = (cast this.owner : en.Hero);
            if (this.item == null) {
                var422 = null;
            } else {
                item13 = this.item;
                if (item13._itemData == null) {
                    dataItem11 = Data.item;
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
            if (this.item == null) {
                var458 = null;
            } else {
                item14 = this.item;
                if (item14._itemData == null) {
                    dataItem12 = Data.item;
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
                        cdInst3 = new tool.Cooldown.CdInst(-1967128576, var490);
                        cd4.fastCheck.set(-1967128576, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            (cast this.owner : en.Hero).spr.get_anim().play("atkSpinStart", null, null).onEnd(function() {
        if (this.cd.fastCheck.exists(-1967128576)) {
            var arg0Cd: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1967128576);
            if (get2 != null) {
                arg0Cd.cdList.remove(get2);
                get2.frames = 0.0;
                arg0Cd.fastCheck.remove(get2.k);
            }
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
            if (this.item == null) {
                var535 = null;
            } else {
                item15 = this.item;
                if (item15._itemData == null) {
                    dataItem13 = Data.item;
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
            if (this.item == null) {
                var570 = null;
            } else {
                item16 = this.item;
                if (item16._itemData == null) {
                    dataItem14 = Data.item;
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
                        cdInst4 = new tool.Cooldown.CdInst(var566, var603);
                        ownerCd4.fastCheck.set(var566, cdInst4);
                        ownerCd4.cdList.push(cdInst4);
                    }
                }
            }
            var owner5: en.Hero = (cast this.owner : en.Hero);
            if (this.item == null) {
                var623 = null;
            } else {
                item17 = this.item;
                if (item17._itemData == null) {
                    dataItem15 = Data.item;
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
            if (this.item == null) {
                var658 = null;
            } else {
                item18 = this.item;
                if (item18._itemData == null) {
                    dataItem16 = Data.item;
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
            if (this.item == null) {
                var697 = null;
            } else {
                item19 = this.item;
                if (item19._itemData == null) {
                    dataItem17 = Data.item;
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
            if (this.item == null) {
                var781 = null;
            } else {
                item20 = this.item;
                if (item20._itemData == null) {
                    dataItem18 = Data.item;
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
            if (this.item == null) {
                var807 = null;
            } else {
                item21 = this.item;
                if (item21._itemData == null) {
                    dataItem19 = Data.item;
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
            if (this.item == null) {
                var843 = null;
            } else {
                item22 = this.item;
                if (item22._itemData == null) {
                    dataItem20 = Data.item;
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
                hudSkill = this.get_hudSkill();
                assetsItemIcons = Assets.itemIcons;
                pointCx = point.cx;
                if (this.item == null) {
                    var80 = null;
                } else {
                    item23 = this.item;
                    if (item23._itemData == null) {
                        dataItem21 = Data.item;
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
                var904 = pointCx * var80.icon.size;
                pointCy = point.cy;
                if (this.item == null) {
                    var82 = null;
                } else {
                    item24 = this.item;
                    if (item24._itemData == null) {
                        dataItem22 = Data.item;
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
                var929 = pointCy * var82.icon.size;
                if (this.item == null) {
                    var85 = null;
                } else {
                    item25 = this.item;
                    if (item25._itemData == null) {
                        dataItem23 = Data.item;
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
                iconSize = var85.icon.size;
                if (this.item == null) {
                    var86 = null;
                } else {
                    item26 = this.item;
                    if (item26._itemData == null) {
                        dataItem24 = Data.item;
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
        var owner2: en.Hero;
        var inventory2: tool.Inventory;
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            owner2 = (cast this.owner : en.Hero);
            inventory2 = owner2.inventory;
            if (owner2.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var23: ((hxd.snd.Channel) -> Void);
        super.onCooldownEnd(k, idx);
        if (k == "chargingCollectorSpin") {
            var audioTmp3 = this.owner._level.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            var playEvent2: Event = audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/enm_collector_spin_release2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
            var var18: (Void -> Bool) = function(): Bool {
        var var12: Array<Dynamic>;
        var arg0Owner: en.Hero = (cast this.owner : en.Hero);
        if (arg0Owner.life > 0 && !arg0Owner.destroyed) {
            var12 = this.owner.affects[62];
        } else {
            return false;
        }
        return var12.length > 0;
    };
            if (((chan) -> chan.set_volume((pow.CollectorSpin.getTimeLeft() > 1.5 ? 1.0 : 0.5))) == null) {
                var23 = null;
            } else {
                var23 = (chan) -> chan.set_volume((pow.CollectorSpin.getTimeLeft() > 1.5 ? 1.0 : 0.5));
            }
            playEvent2.holdWhile(var18, true, 0.5, var23);
        }
    }

    public override function onEnd(): Void {
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var24: String;
        var ownerCd2: tool.Cooldown;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get4: tool.Cooldown.CdInst;
        super.onEnd();
        if (!this.firstCast) {
            return;
        }
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().setIcon(Assets.getItem("CollectorSpin"));
        }
        this.item.getCountdown = () -> null;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1375731712);
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        (cast this.owner : en.Hero).spr.get_anim().setStateAnimSpeed("atkSpin", 1.0);
        var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1264582656);
        if (get3 != null) {
            cd2.cdList.remove(get3);
            get3.frames = 0.0;
            cd2.fastCheck.remove(get3.k);
        }
        (cast this.owner : en.Hero).removeAllAffects(62);
        (cast this.owner : en.Hero).removeAllAffects(13);
        if (this.item == null) {
            var19 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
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
            ownerCd2 = this.owner.cd;
            fastCheck2 = ownerCd2.fastCheck;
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
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String;
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var e: tool.Team.TeamIterator;
        var var169: tool.Team;
        var e1: Entity;
        var var178: Float;
        var hitAreaRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var185: Float;
        var hitAreaRelativeTo: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var194: Float;
        var e1Radius: Float;
        var var196: Float;
        var hitAreaWidPx: Float;
        var var207: Float;
        var hitAreaRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var214: Float;
        var hitAreaRelativeTo4: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var225: Float;
        var e1Radius2: Float;
        var var227: Float;
        var hitAreaWidPx2: Float;
        var var40: Bool;
        var var238: Float;
        var hitAreaRelativeTo5: Entity;
        var hitAreaRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var252: Float;
        var hitAreaRelativeTo7: Entity;
        var hitAreaRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var265: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var276: Float;
        var e1Hei: Float;
        var var280: Float;
        var e1Hei2: Float;
        var var284: Float;
        var hitAreaWidPx3: Float;
        var var44: Bool;
        var var296: Float;
        var hitAreaRelativeTo9: Entity;
        var hitAreaRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var312: Float;
        var hitAreaRelativeTo11: Entity;
        var hitAreaRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var325: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var336: Float;
        var e1Hei3: Float;
        var var340: Float;
        var e1Hei4: Float;
        var var344: Float;
        var hitAreaWidPx4: Float;
        var var175: Bool;
        var var358: Float;
        var hitAreaRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var365: Float;
        var hitAreaRelativeTo14: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var376: Float;
        var e1Radius3: Float;
        var var378: Float;
        var hitAreaWidPx5: Float;
        var var384: Float;
        var hitAreaRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var391: Float;
        var hitAreaRelativeTo16: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var402: Float;
        var e1Radius4: Float;
        var var404: Float;
        var hitAreaWidPx6: Float;
        var var409: Bool;
        var var411: Float;
        var hitAreaRelativeTo17: Entity;
        var hitAreaRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var427: Float;
        var hitAreaRelativeTo19: Entity;
        var hitAreaRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var440: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var451: Float;
        var e1Hei5: Float;
        var var455: Float;
        var e1Hei6: Float;
        var var459: Float;
        var hitAreaHeiPx: Float;
        var var464: Bool;
        var var466: Float;
        var hitAreaRelativeTo21: Entity;
        var hitAreaRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var482: Float;
        var hitAreaRelativeTo23: Entity;
        var hitAreaRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var495: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var506: Float;
        var e1Hei7: Float;
        var var510: Float;
        var e1Hei8: Float;
        var var514: Float;
        var hitAreaHeiPx2: Float;
        var var524: Float;
        var hitAreaRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var529: Float;
        var hitAreaRelativeTo26: Entity;
        var var540: Float;
        var hitAreaRelativeTo27: Entity;
        var hitAreaRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var554: Float;
        var hitAreaRelativeTo29: Entity;
        var hitAreaRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var568: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var582: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var588: Float;
        var e1Hei9: Float;
        var var592: Float;
        var hitAreaWidPx7: Float;
        var var605: Float;
        var e1Radius5: Float;
        var var607: Float;
        var hitAreaWidPx8: Float;
        var var609: Float;
        var e1Radius6: Float;
        var var620: Float;
        var hitAreaRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var625: Float;
        var hitAreaRelativeTo32: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var639: Float;
        var hitAreaWidPx9: Float;
        var var643: Float;
        var e1Radius7: Float;
        var var650: Float;
        var hitAreaRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var655: Float;
        var hitAreaRelativeTo34: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var667: Float;
        var hitAreaWidPx10: Float;
        var var673: Float;
        var e1Radius8: Float;
        var var678: Bool;
        var var681: Float;
        var hitAreaRelativeTo35: Entity;
        var hitAreaRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var695: Float;
        var hitAreaRelativeTo37: Entity;
        var hitAreaRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var709: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var723: Float;
        var e1Hei10: Float;
        var var727: Float;
        var hitAreaHeiPx3: Float;
        var var731: Float;
        var e1Radius9: Float;
        var var736: Bool;
        var var739: Float;
        var hitAreaRelativeTo39: Entity;
        var hitAreaRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var753: Float;
        var hitAreaRelativeTo41: Entity;
        var hitAreaRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var767: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var781: Float;
        var e1Hei11: Float;
        var var785: Float;
        var hitAreaHeiPx4: Float;
        var var789: Float;
        var e1Radius10: Float;
        var e1Cd2: tool.Cooldown;
        var e1Cd: tool.Cooldown;
        var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsTick: Float;
        var baseFps2: Float;
        var var824: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var828: Bool;
        var var831: Float;
        var var833: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: Dynamic;
        var var49: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var owner4: Entity;
        var is2: Bool;
        var var56: Bool;
        var var55: LevelMap;
        var e1Cx15: Int;
        var e1Cy15: Int;
        var wid2: Int;
        var e1Cx16: Int;
        var var873: Int;
        var e1Cy16: Int;
        var var883: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var892: Int;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var898: Float;
        var hei9: Float;
        var var905: Int;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr8: Float;
        var var914: Int;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr8: Float;
        var var920: Float;
        var e1Hei12: Float;
        var var927: Int;
        var var928: Int;
        var var66: Int;
        var var67: Int;
        var var68: Int;
        var var930: LevelMap;
        var wid3: Int;
        var var949: Bool;
        var wid5: Int;
        var var59: LevelMap;
        var var968: Array<Int>;
        var var969: Int;
        var var971: Int;
        var var973: Int;
        var var74: Bool;
        var var1016: LevelMap;
        var var1018: Int;
        var wid6: Int;
        var var1021: Int;
        var var76: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var77: SpotFlags;
        var var1029: Int;
        var var1035: LevelMap;
        var wid7: Int;
        var var1057: Bool;
        var wid8: Int;
        var var72: LevelMap;
        var var1076: Array<Int>;
        var var1077: Int;
        var var1079: Int;
        var var1081: Int;
        var var78: Bool;
        var var1126: LevelMap;
        var var1128: Int;
        var wid9: Int;
        var var1131: Int;
        var var79: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1136: SpotFlags;
        var var1140: Int;
        var var1145: Bool;
        var var1148: Int;
        var var1149: Int;
        var var1151: Int;
        var var1153: Int;
        var var1154: Bool;
        var var1155: Int;
        var var1156: Int;
        var var1157: Int;
        var var1158: Int;
        var var1160: Int;
        var var1164: Int;
        var var83: Int;
        var var84: Int;
        var var1165: Bool;
        var var86: Int;
        var var1168: LevelMap;
        var wid4: Int;
        var var1187: Bool;
        var wid10: Int;
        var var1201: LevelMap;
        var var1207: Array<Int>;
        var var1208: Int;
        var var1210: Int;
        var var1212: Int;
        var var92: Bool;
        var var1255: LevelMap;
        var var1257: Int;
        var wid11: Int;
        var var1260: Int;
        var var94: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1265: SpotFlags;
        var var1269: Int;
        var var1275: Int;
        var var1281: Int;
        var var1284: LevelMap;
        var wid12: Int;
        var var1306: Bool;
        var wid13: Int;
        var var1320: LevelMap;
        var var1326: Array<Int>;
        var var1327: Int;
        var var1329: Int;
        var var1331: Int;
        var var1375: Bool;
        var var1377: LevelMap;
        var var1379: Int;
        var wid14: Int;
        var var1382: Int;
        var var1385: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1388: SpotFlags;
        var var1392: Int;
        var var1398: Int;
        var var1402: Int;
        var var1403: Int;
        var var1404: Int;
        var var1405: Int;
        var var95: ((Int, Int) -> Bool);
        var var1409: Int;
        var var1410: Int;
        var var1412: Int;
        var var1414: Int;
        var var1415: Bool;
        var var1416: Int;
        var var1417: Int;
        var var1418: Int;
        var var1419: Int;
        var var1423: Int;
        var var1427: Int;
        var var1428: Int;
        var var1429: Int;
        var var1430: Bool;
        var var1433: Int;
        var var1435: Bool;
        var var1437: Int;
        var var1443: Int;
        var var1445: Bool;
        var var1447: Int;
        var owner5: Entity;
        var item6: tool.InventItem;
        var var1454: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps: Dynamic;
        var var1481: Float;
        var typeof2: Type.ValueType;
        var var1601: String;
        var var103: Array<Float>;
        var var1500: Float;
        var var1509: Float;
        var seed2: Float;
        var var1514: Float;
        var var1527: Float;
        var typeof3: Type.ValueType;
        var var105: Type.ValueType;
        var var1540: Float;
        var var1558: Float;
        var var1574: Float;
        var seed3: Float;
        var var1582: Float;
        var var106: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var atk: tool.atk.AttackData;
        var owner2: Entity;
        var var109: Null<Int>;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var1665: Bool;
        var var1705: Float;
        var hitAreaRelativeTo43: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var1712: Float;
        var hitAreaRelativeTo44: Entity;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var1723: Float;
        var entityRadius: Float;
        var var1725: Float;
        var hitAreaWidPx11: Float;
        var var1737: Float;
        var hitAreaRelativeTo45: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var1744: Float;
        var hitAreaRelativeTo46: Entity;
        var entityCx3: Int;
        var entityCx4: Float;
        var entityXr2: Float;
        var var1755: Float;
        var entityRadius2: Float;
        var var1757: Float;
        var hitAreaWidPx12: Float;
        var var1768: Bool;
        var var1770: Float;
        var hitAreaRelativeTo47: Entity;
        var hitAreaRelativeTo48: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1785: Float;
        var hitAreaRelativeTo49: Entity;
        var hitAreaRelativeTo50: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var1798: Float;
        var hei10: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var1809: Float;
        var entityHei: Float;
        var var1813: Float;
        var entityHei2: Float;
        var var1817: Float;
        var hitAreaWidPx13: Float;
        var var1828: Bool;
        var var1830: Float;
        var hitAreaRelativeTo51: Entity;
        var hitAreaRelativeTo52: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var1846: Float;
        var hitAreaRelativeTo53: Entity;
        var hitAreaRelativeTo54: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1859: Float;
        var hei11: Float;
        var entityCy3: Int;
        var entityCy4: Float;
        var entityYr2: Float;
        var var1870: Float;
        var entityHei3: Float;
        var var1874: Float;
        var entityHei4: Float;
        var var1878: Float;
        var hitAreaWidPx14: Float;
        var var1702: Bool;
        var var1892: Float;
        var hitAreaRelativeTo55: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var1899: Float;
        var hitAreaRelativeTo56: Entity;
        var entityCx5: Int;
        var entityCx6: Float;
        var entityXr3: Float;
        var var1910: Float;
        var entityRadius3: Float;
        var var1912: Float;
        var hitAreaWidPx15: Float;
        var var1918: Float;
        var hitAreaRelativeTo57: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1925: Float;
        var hitAreaRelativeTo58: Entity;
        var entityCx7: Int;
        var entityCx8: Float;
        var entityXr4: Float;
        var var1936: Float;
        var entityRadius4: Float;
        var var1938: Float;
        var hitAreaWidPx16: Float;
        var var1943: Bool;
        var var1945: Float;
        var hitAreaRelativeTo59: Entity;
        var hitAreaRelativeTo60: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1961: Float;
        var hitAreaRelativeTo61: Entity;
        var hitAreaRelativeTo62: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1974: Float;
        var hei12: Float;
        var entityCy5: Int;
        var entityCy6: Float;
        var entityYr3: Float;
        var var1985: Float;
        var entityHei5: Float;
        var var1989: Float;
        var entityHei6: Float;
        var var1993: Float;
        var hitAreaHeiPx5: Float;
        var var1998: Bool;
        var var2000: Float;
        var hitAreaRelativeTo63: Entity;
        var hitAreaRelativeTo64: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var2016: Float;
        var hitAreaRelativeTo65: Entity;
        var hitAreaRelativeTo66: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var2029: Float;
        var hei13: Float;
        var entityCy7: Int;
        var entityCy8: Float;
        var entityYr4: Float;
        var var2040: Float;
        var entityHei7: Float;
        var var2044: Float;
        var entityHei8: Float;
        var var2048: Float;
        var hitAreaHeiPx6: Float;
        var var2058: Float;
        var hitAreaRelativeTo67: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var2063: Float;
        var hitAreaRelativeTo68: Entity;
        var var2074: Float;
        var hitAreaRelativeTo69: Entity;
        var hitAreaRelativeTo70: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var2088: Float;
        var hitAreaRelativeTo71: Entity;
        var hitAreaRelativeTo72: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var2102: Float;
        var hei14: Float;
        var entityCx9: Int;
        var entityCx10: Float;
        var entityXr5: Float;
        var var2116: Float;
        var entityCy9: Int;
        var entityCy10: Float;
        var entityYr5: Float;
        var var2122: Float;
        var entityHei9: Float;
        var var2126: Float;
        var hitAreaWidPx17: Float;
        var var2140: Float;
        var entityRadius5: Float;
        var var2142: Float;
        var hitAreaWidPx18: Float;
        var var2145: Float;
        var entityRadius6: Float;
        var var2156: Float;
        var hitAreaRelativeTo73: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var2161: Float;
        var hitAreaRelativeTo74: Entity;
        var entityCx11: Int;
        var entityCx12: Float;
        var entityXr6: Float;
        var var2175: Float;
        var hitAreaWidPx19: Float;
        var var2179: Float;
        var entityRadius7: Float;
        var var2186: Float;
        var hitAreaRelativeTo75: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var2191: Float;
        var hitAreaRelativeTo76: Entity;
        var entityCx13: Int;
        var entityCx14: Float;
        var entityXr7: Float;
        var var2203: Float;
        var hitAreaWidPx20: Float;
        var var2209: Float;
        var entityRadius8: Float;
        var var2214: Bool;
        var var2217: Float;
        var hitAreaRelativeTo77: Entity;
        var hitAreaRelativeTo78: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var2231: Float;
        var hitAreaRelativeTo79: Entity;
        var hitAreaRelativeTo80: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var2245: Float;
        var hei15: Float;
        var entityCy11: Int;
        var entityCy12: Float;
        var entityYr6: Float;
        var var2259: Float;
        var entityHei10: Float;
        var var2263: Float;
        var hitAreaHeiPx7: Float;
        var var2267: Float;
        var entityRadius9: Float;
        var var2272: Bool;
        var var2275: Float;
        var hitAreaRelativeTo81: Entity;
        var hitAreaRelativeTo82: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var2289: Float;
        var hitAreaRelativeTo83: Entity;
        var hitAreaRelativeTo84: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var2303: Float;
        var hei16: Float;
        var entityCy13: Int;
        var entityCy14: Float;
        var entityYr7: Float;
        var var2317: Float;
        var entityHei11: Float;
        var var2321: Float;
        var hitAreaHeiPx8: Float;
        var var2325: Float;
        var entityRadius10: Float;
        var owner6: Entity;
        var item9: tool.InventItem;
        var var2338: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps2: Dynamic;
        var var2366: Float;
        var typeof4: Type.ValueType;
        var var2495: String;
        var var2378: Array<Float>;
        var var2391: Float;
        var var2400: Float;
        var seed4: Float;
        var var2405: Float;
        var var2418: Float;
        var typeof5: Type.ValueType;
        var var2427: Type.ValueType;
        var var2434: Float;
        var var2452: Float;
        var var2468: Float;
        var seed5: Float;
        var var2476: Float;
        var var2504: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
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
            if (this.item == null) {
                var15 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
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
            if (this.item == null) {
                var26 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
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
            if (owner3._team == null) {
                e = null;
            } else {
                var169 = owner3._team;
                e = var169.opponentsIterator.reset(var169);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (hitArea.isCircle) {
                            if (hitArea.relativeTo == null) {
                                var178 = hitArea.x;
                            } else {
                                hitAreaRelativeTo2 = hitArea.relativeTo;
                                cx2 = hitAreaRelativeTo2.cx;
                                cx3 = hitAreaRelativeTo2.cx;
                                xr2 = hitAreaRelativeTo2.xr;
                                var185 = (cx3 + hitAreaRelativeTo2.xr) * 24.0;
                                hitAreaRelativeTo = hitArea.relativeTo;
                                var178 = var185 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var194 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var196 = var194 - e1.radius;
                            hitAreaWidPx = hitArea.widPx;
                            if (var178 >= var196 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (hitArea.relativeTo == null) {
                                    var207 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo3 = hitArea.relativeTo;
                                    cx4 = hitAreaRelativeTo3.cx;
                                    cx5 = hitAreaRelativeTo3.cx;
                                    xr3 = hitAreaRelativeTo3.xr;
                                    var214 = (cx5 + hitAreaRelativeTo3.xr) * 24.0;
                                    hitAreaRelativeTo4 = hitArea.relativeTo;
                                    var207 = var214 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var225 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var227 = var225 + e1.radius;
                                hitAreaWidPx2 = hitArea.widPx;
                                var40 = var207 < var227 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var40 = false;
                            }
                            if (var40) {
                                if (hitArea.relativeTo == null) {
                                    var238 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo5 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo6 = hitArea.relativeTo;
                                        cy2 = hitAreaRelativeTo6.cy;
                                        cy3 = hitAreaRelativeTo6.cy;
                                        yr2 = hitAreaRelativeTo6.yr;
                                        var252 = (cy3 + hitAreaRelativeTo6.yr) * 24.0;
                                        hitAreaRelativeTo7 = hitArea.relativeTo;
                                        var238 = var252 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo8 = hitArea.relativeTo;
                                        cy4 = hitAreaRelativeTo8.cy;
                                        cy5 = hitAreaRelativeTo8.cy;
                                        yr3 = hitAreaRelativeTo8.yr;
                                        var265 = (cy5 + hitAreaRelativeTo8.yr) * 24.0;
                                        hei2 = hitAreaRelativeTo8.hei;
                                        var238 = var265 - hitAreaRelativeTo8.hei * 0.5 + hitArea.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var276 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var280 = var276 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var284 = var280 - e1.hei * 0.5;
                                hitAreaWidPx3 = hitArea.widPx;
                                var44 = var238 >= var284 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var44 = false;
                            }
                            if (var44) {
                                if (hitArea.relativeTo == null) {
                                    var296 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo9 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo10 = hitArea.relativeTo;
                                        cy6 = hitAreaRelativeTo10.cy;
                                        cy7 = hitAreaRelativeTo10.cy;
                                        yr4 = hitAreaRelativeTo10.yr;
                                        var312 = (cy7 + hitAreaRelativeTo10.yr) * 24.0;
                                        hitAreaRelativeTo11 = hitArea.relativeTo;
                                        var296 = var312 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo12 = hitArea.relativeTo;
                                        cy8 = hitAreaRelativeTo12.cy;
                                        cy9 = hitAreaRelativeTo12.cy;
                                        yr5 = hitAreaRelativeTo12.yr;
                                        var325 = (cy9 + hitAreaRelativeTo12.yr) * 24.0;
                                        hei3 = hitAreaRelativeTo12.hei;
                                        var296 = var325 - hitAreaRelativeTo12.hei * 0.5 + hitArea.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var336 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var340 = var336 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var344 = var340 + e1.hei * 0.5;
                                hitAreaWidPx4 = hitArea.widPx;
                                var175 = var296 < var344 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var175 = false;
                            }
                        } else {
                            if (hitArea.relativeTo == null) {
                                var358 = hitArea.x;
                            } else {
                                hitAreaRelativeTo13 = hitArea.relativeTo;
                                cx6 = hitAreaRelativeTo13.cx;
                                cx7 = hitAreaRelativeTo13.cx;
                                xr4 = hitAreaRelativeTo13.xr;
                                var365 = (cx7 + hitAreaRelativeTo13.xr) * 24.0;
                                hitAreaRelativeTo14 = hitArea.relativeTo;
                                var358 = var365 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var376 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var378 = var376 - e1.radius;
                            hitAreaWidPx5 = hitArea.widPx;
                            if (var358 >= var378 - hitArea.widPx * 0.5) {
                                if (hitArea.relativeTo == null) {
                                    var384 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo15 = hitArea.relativeTo;
                                    cx8 = hitAreaRelativeTo15.cx;
                                    cx9 = hitAreaRelativeTo15.cx;
                                    xr5 = hitAreaRelativeTo15.xr;
                                    var391 = (cx9 + hitAreaRelativeTo15.xr) * 24.0;
                                    hitAreaRelativeTo16 = hitArea.relativeTo;
                                    var384 = var391 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var402 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var404 = var402 + e1.radius;
                                hitAreaWidPx6 = hitArea.widPx;
                                var409 = var384 < var404 + hitArea.widPx * 0.5;
                            } else {
                                var409 = false;
                            }
                            if (var409) {
                                if (hitArea.relativeTo == null) {
                                    var411 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo17 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo18 = hitArea.relativeTo;
                                        cy10 = hitAreaRelativeTo18.cy;
                                        cy11 = hitAreaRelativeTo18.cy;
                                        yr6 = hitAreaRelativeTo18.yr;
                                        var427 = (cy11 + hitAreaRelativeTo18.yr) * 24.0;
                                        hitAreaRelativeTo19 = hitArea.relativeTo;
                                        var411 = var427 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo20 = hitArea.relativeTo;
                                        cy12 = hitAreaRelativeTo20.cy;
                                        cy13 = hitAreaRelativeTo20.cy;
                                        yr7 = hitAreaRelativeTo20.yr;
                                        var440 = (cy13 + hitAreaRelativeTo20.yr) * 24.0;
                                        hei4 = hitAreaRelativeTo20.hei;
                                        var411 = var440 - hitAreaRelativeTo20.hei * 0.5 + hitArea.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var451 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var455 = var451 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var459 = var455 - e1.hei * 0.5;
                                hitAreaHeiPx = hitArea.heiPx;
                                var464 = var411 >= var459 - hitArea.heiPx * 0.5;
                            } else {
                                var464 = false;
                            }
                            if (var464) {
                                if (hitArea.relativeTo == null) {
                                    var466 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo21 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo22 = hitArea.relativeTo;
                                        cy14 = hitAreaRelativeTo22.cy;
                                        cy15 = hitAreaRelativeTo22.cy;
                                        yr8 = hitAreaRelativeTo22.yr;
                                        var482 = (cy15 + hitAreaRelativeTo22.yr) * 24.0;
                                        hitAreaRelativeTo23 = hitArea.relativeTo;
                                        var466 = var482 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo24 = hitArea.relativeTo;
                                        cy16 = hitAreaRelativeTo24.cy;
                                        cy17 = hitAreaRelativeTo24.cy;
                                        yr9 = hitAreaRelativeTo24.yr;
                                        var495 = (cy17 + hitAreaRelativeTo24.yr) * 24.0;
                                        hei5 = hitAreaRelativeTo24.hei;
                                        var466 = var495 - hitAreaRelativeTo24.hei * 0.5 + hitArea.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var506 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var510 = var506 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var514 = var510 + e1.hei * 0.5;
                                hitAreaHeiPx2 = hitArea.heiPx;
                                var175 = var466 < var514 + hitArea.heiPx * 0.5;
                            } else {
                                var175 = false;
                            }
                        }
                    } else {
                        if (hitArea.isCircle) {
                            if (hitArea.relativeTo == null) {
                                var524 = hitArea.x;
                            } else {
                                hitAreaRelativeTo25 = hitArea.relativeTo;
                                cx10 = hitAreaRelativeTo25.cx;
                                cx11 = hitAreaRelativeTo25.cx;
                                xr6 = hitAreaRelativeTo25.xr;
                                var529 = cx11 + hitAreaRelativeTo25.xr;
                                hitAreaRelativeTo26 = hitArea.relativeTo;
                                var524 = var529 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            if (hitArea.relativeTo == null) {
                                var540 = hitArea.y;
                            } else {
                                hitAreaRelativeTo27 = hitArea.relativeTo;
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    hitAreaRelativeTo28 = hitArea.relativeTo;
                                    cy18 = hitAreaRelativeTo28.cy;
                                    cy19 = hitAreaRelativeTo28.cy;
                                    yr10 = hitAreaRelativeTo28.yr;
                                    var554 = cy19 + hitAreaRelativeTo28.yr;
                                    hitAreaRelativeTo29 = hitArea.relativeTo;
                                    var540 = var554 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    hitAreaRelativeTo30 = hitArea.relativeTo;
                                    cy20 = hitAreaRelativeTo30.cy;
                                    cy21 = hitAreaRelativeTo30.cy;
                                    yr11 = hitAreaRelativeTo30.yr;
                                    var568 = cy21 + hitAreaRelativeTo30.yr;
                                    hei6 = hitAreaRelativeTo30.hei;
                                    var540 = var568 * 24.0 - hitAreaRelativeTo30.hei * 0.5 + hitArea.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var582 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var588 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var592 = var588 - e1.hei * 0.5;
                            hitAreaWidPx7 = hitArea.widPx;
                            var605 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var607 = var605 + e1.radius;
                            hitAreaWidPx8 = hitArea.widPx;
                            var609 = hitArea.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var175 = (var524 - var582) * (var524 - var582) + (var540 - var592) * (var540 - var592) <= var607 * (var609 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (hitArea.relativeTo == null) {
                                var620 = hitArea.x;
                            } else {
                                hitAreaRelativeTo31 = hitArea.relativeTo;
                                cx12 = hitAreaRelativeTo31.cx;
                                cx13 = hitAreaRelativeTo31.cx;
                                xr7 = hitAreaRelativeTo31.xr;
                                var625 = cx13 + hitAreaRelativeTo31.xr;
                                hitAreaRelativeTo32 = hitArea.relativeTo;
                                var620 = var625 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var639 = (e1Cx12 + e1.xr) * 24.0;
                            hitAreaWidPx9 = hitArea.widPx;
                            var643 = var620 - hitArea.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var639 >= var643 - e1.radius * 0.75) {
                                if (hitArea.relativeTo == null) {
                                    var650 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo33 = hitArea.relativeTo;
                                    cx14 = hitAreaRelativeTo33.cx;
                                    cx15 = hitAreaRelativeTo33.cx;
                                    xr8 = hitAreaRelativeTo33.xr;
                                    var655 = cx15 + hitAreaRelativeTo33.xr;
                                    hitAreaRelativeTo34 = hitArea.relativeTo;
                                    var650 = var655 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var667 = e1Cx14 + e1.xr;
                                hitAreaWidPx10 = hitArea.widPx;
                                var673 = var650 + hitArea.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var678 = var667 * 24.0 < var673 + e1.radius * 0.75;
                            } else {
                                var678 = false;
                            }
                            if (var678) {
                                if (hitArea.relativeTo == null) {
                                    var681 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo35 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo36 = hitArea.relativeTo;
                                        cy22 = hitAreaRelativeTo36.cy;
                                        cy23 = hitAreaRelativeTo36.cy;
                                        yr12 = hitAreaRelativeTo36.yr;
                                        var695 = cy23 + hitAreaRelativeTo36.yr;
                                        hitAreaRelativeTo37 = hitArea.relativeTo;
                                        var681 = var695 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo38 = hitArea.relativeTo;
                                        cy24 = hitAreaRelativeTo38.cy;
                                        cy25 = hitAreaRelativeTo38.cy;
                                        yr13 = hitAreaRelativeTo38.yr;
                                        var709 = cy25 + hitAreaRelativeTo38.yr;
                                        hei7 = hitAreaRelativeTo38.hei;
                                        var681 = var709 * 24.0 - hitAreaRelativeTo38.hei * 0.5 + hitArea.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var723 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var727 = var723 - e1.hei * 0.5;
                                hitAreaHeiPx3 = hitArea.heiPx;
                                var731 = var681 - hitArea.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var736 = var727 >= var731 - e1.radius * 0.75;
                            } else {
                                var736 = false;
                            }
                            if (var736) {
                                if (hitArea.relativeTo == null) {
                                    var739 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo39 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo40 = hitArea.relativeTo;
                                        cy26 = hitAreaRelativeTo40.cy;
                                        cy27 = hitAreaRelativeTo40.cy;
                                        yr14 = hitAreaRelativeTo40.yr;
                                        var753 = cy27 + hitAreaRelativeTo40.yr;
                                        hitAreaRelativeTo41 = hitArea.relativeTo;
                                        var739 = var753 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo42 = hitArea.relativeTo;
                                        cy28 = hitAreaRelativeTo42.cy;
                                        cy29 = hitAreaRelativeTo42.cy;
                                        yr15 = hitAreaRelativeTo42.yr;
                                        var767 = cy29 + hitAreaRelativeTo42.yr;
                                        hei8 = hitAreaRelativeTo42.hei;
                                        var739 = var767 * 24.0 - hitAreaRelativeTo42.hei * 0.5 + hitArea.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var781 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var785 = var781 - e1.hei * 0.5;
                                hitAreaHeiPx4 = hitArea.heiPx;
                                var789 = var739 + hitArea.heiPx * 0.5;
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
                if (var175) {
                    e1Cd2 = e1.cd;
                    e1Cd = e1.cd;
                    if (this.item == null) {
                        var48 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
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
                            byId2 = dataItem3.byId;
                            item5._itemData = dataItem3.byId.get(var21);
                        }
                        var48 = item5._itemData;
                    }
                    props2 = var48.props;
                    propsTick = cast(var48.props.tick, Float);
                    baseFps2 = e1Cd.baseFps;
                    var824 = propsTick * e1Cd.baseFps;
                    fastCheck2 = e1Cd2.fastCheck;
                    if (e1Cd2.fastCheck.exists(-1790967808)) {
                        var828 = true;
                    } else {
                        var831 = Math.ffloor(var824 * 1000.0);
                        var833 = var831 / 1000.0;
                        fastCheck3 = e1Cd2.fastCheck;
                        get2 = e1Cd2.fastCheck.get(-1790967808);
                        var49 = get2;
                        if (var49 != null && var833 < var49.frames && false) {
                        } else {
                            if (var833 <= 0.0 && var49 != null) {
                                if (var49 != null) {
                                    cdList2 = cast e1Cd2.cdList;
                                    e1Cd2.cdList.remove(var49);
                                    var49.frames = 0.0;
                                    e1Cd2.fastCheck.remove(var49.k);
                                }
                            } else {
                                if (var49 != null) {
                                    var49.frames = var833;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-1790967808, var833);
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
                if (var828) {
                    owner4 = this.owner;
                    is2 = Std.is(e1, en.inter.Door);
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var56 = false;
                    } else {
                        if (owner4._level == null) {
                            var55 = null;
                        } else {
                            var55 = owner4._level.map;
                        }
                        e1Cx15 = e1.cx;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < var55.wid && e1Cy15 >= 0 && e1Cy15 < var55.hei) {
                            wid2 = var55.wid;
                            var56 = var55.collisions[e1Cx15 + e1Cy15 * var55.wid] & 1 != 0;
                        } else {
                            var56 = true;
                        }
                    }
                    if (var56) {
                        e1Cx16 = e1.cx;
                        var873 = e1.cx - 1;
                        e1Cy16 = e1.cy;
                        var883 = owner4.sightCheckCase(var873, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        cx16 = owner4.cx;
                        cx17 = owner4.cx;
                        xr9 = owner4.xr;
                        var892 = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                        cy30 = owner4.cy;
                        cy31 = owner4.cy;
                        yr16 = owner4.yr;
                        var898 = (cy31 + owner4.yr) * 24.0;
                        hei9 = owner4.hei;
                        var905 = Std.int((var898 - owner4.hei * 0.5) / 24.0);
                        e1Cx17 = e1.cx;
                        e1Cx18 = e1.cx;
                        e1Xr8 = e1.xr;
                        var914 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        e1Cy17 = e1.cy;
                        e1Cy18 = e1.cy;
                        e1Yr8 = e1.yr;
                        var920 = (e1Cy18 + e1.yr) * 24.0;
                        e1Hei12 = e1.hei;
                        var927 = Std.int((var920 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var928 = var892;
                            var66 = var905;
                            var67 = var914;
                            var68 = var927;
                            if (owner4._level == null) {
                                var930 = null;
                            } else {
                                var930 = owner4._level.map;
                            }
                            if (var892 >= 0 && var892 < var930.wid && var905 >= 0 && var905 < var930.hei) {
                                if (var892 >= 0 && var892 < var930.wid && var905 >= 0 && var905 < var930.hei) {
                                    wid3 = var930.wid;
                                    var949 = var930.collisions[var892 + var905 * var930.wid] & 1 != 0;
                                } else {
                                    var949 = true;
                                }
                                if (var949) {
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
                            if (!var74) {
                                if (owner4._level == null) {
                                    var1016 = null;
                                } else {
                                    var1016 = owner4._level.map;
                                }
                                var1018 = cast(null, Int);
                                wid6 = var1016.wid;
                                var1021 = var892 + var905 * var1016.wid;
                                if (var1021 >= var1016.fastSpots.length) {
                                    var76 = false;
                                } else {
                                    fastSpots2 = cast var1016.fastSpots;
                                    var77 = var1016.fastSpots[var1021];
                                    if (var77 != null) {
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
                            if (var76) {
                                if (owner4._level == null) {
                                    var1035 = null;
                                } else {
                                    var1035 = owner4._level.map;
                                }
                                if (var914 >= 0 && var914 < var1035.wid && var927 >= 0 && var927 < var1035.hei) {
                                    if (var914 >= 0 && var914 < var1035.wid && var927 >= 0 && var927 < var1035.hei) {
                                        wid7 = var1035.wid;
                                        var1057 = var1035.collisions[var914 + var927 * var1035.wid] & 1 != 0;
                                    } else {
                                        var1057 = true;
                                    }
                                    if (var1057) {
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
                                if (!var78) {
                                    if (owner4._level == null) {
                                        var1126 = null;
                                    } else {
                                        var1126 = owner4._level.map;
                                    }
                                    var1128 = cast(null, Int);
                                    wid9 = var1126.wid;
                                    var1131 = var914 + var927 * var1126.wid;
                                    if (var1131 >= var1126.fastSpots.length) {
                                        var79 = false;
                                    } else {
                                        fastSpots3 = cast var1126.fastSpots;
                                        var1136 = var1126.fastSpots[var1131];
                                        if (var1136 != null) {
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
                                var1148 = var927 - var905;
                                var1149 = var914 - var892;
                                var1151 = (var1148 < 0 ? -var1148 : var1148);
                                var1153 = (var1149 < 0 ? -var1149 : var1149);
                                var1154 = var1151 > var1153;
                                if (var1151 > var1153) {
                                    var928 = var905;
                                    var66 = var892;
                                    var67 = var927;
                                    var68 = var914;
                                }
                                if (var67 < var928) {
                                    var1155 = var928;
                                    var928 = var67;
                                    var67 = var1155;
                                    var1156 = var66;
                                    var66 = var68;
                                    var68 = var1156;
                                }
                                var1157 = var67 - var928;
                                var1158 = var68 - var66;
                                var1160 = Math.floor((var68 - var66 < 0 ? -var1158 : var1158));
                                var1164 = Math.floor(var1157 / 2.0);
                                var83 = var66;
                                var84 = (var66 < var68 ? 1 : -1);
                                var1165 = true;
                                if (var1154) {
                                    var86 = var67 + 1;
                                    for (var1166 in var928...var86) {
                                        if (owner4._level == null) {
                                            var1168 = null;
                                        } else {
                                            var1168 = owner4._level.map;
                                        }
                                        if (var83 >= 0 && var83 < var1168.wid && var1166 >= 0 && var1166 < var1168.hei) {
                                            if (var83 >= 0 && var83 < var1168.wid && var1166 >= 0 && var1166 < var1168.hei) {
                                                wid4 = var1168.wid;
                                                var1187 = var1168.collisions[var83 + var1166 * var1168.wid] & 1 != 0;
                                            } else {
                                                var1187 = true;
                                            }
                                            if (var1187) {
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
                                        if (!var92) {
                                            if (owner4._level == null) {
                                                var1255 = null;
                                            } else {
                                                var1255 = owner4._level.map;
                                            }
                                            var1257 = cast(null, Int);
                                            wid11 = var1255.wid;
                                            var1260 = var83 + var1166 * var1255.wid;
                                            if (var1260 >= var1255.fastSpots.length) {
                                                var94 = false;
                                            } else {
                                                fastSpots4 = cast var1255.fastSpots;
                                                var1265 = var1255.fastSpots[var1260];
                                                if (var1265 != null) {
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
                                        var1275 = var1164 - var1160;
                                        var1164 = var1275;
                                        if (var1275 < 0) {
                                            var83 += var84;
                                            var1164 += var1157;
                                        }
                                    }
                                } else {
                                    var1281 = var67 + 1;
                                    for (var1282 in var928...var1281) {
                                        if (owner4._level == null) {
                                            var1284 = null;
                                        } else {
                                            var1284 = owner4._level.map;
                                        }
                                        if (var1282 >= 0 && var1282 < var1284.wid && var83 >= 0 && var83 < var1284.hei) {
                                            if (var1282 >= 0 && var1282 < var1284.wid && var83 >= 0 && var83 < var1284.hei) {
                                                wid12 = var1284.wid;
                                                var1306 = var1284.collisions[var1282 + var83 * var1284.wid] & 1 != 0;
                                            } else {
                                                var1306 = true;
                                            }
                                            if (var1306) {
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
                                        if (!var1375) {
                                            if (owner4._level == null) {
                                                var1377 = null;
                                            } else {
                                                var1377 = owner4._level.map;
                                            }
                                            var1379 = cast(null, Int);
                                            wid14 = var1377.wid;
                                            var1382 = var1282 + var83 * var1377.wid;
                                            if (var1382 >= var1377.fastSpots.length) {
                                                var1385 = false;
                                            } else {
                                                fastSpots5 = cast var1377.fastSpots;
                                                var1388 = var1377.fastSpots[var1382];
                                                if (var1388 != null) {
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
                            var1402 = var892;
                            var1403 = var905;
                            var1404 = var914;
                            var1405 = var927;
                            if (false) {
                                var95 = owner4.isPositionEmptyWithoutOneWay;
                            } else {
                                var95 = owner4.isPositionEmpty;
                            }
                            if (var95(var892, var905) && var95(var914, var927)) {
                                var1409 = var927 - var905;
                                var1410 = var914 - var892;
                                var1412 = (var1409 < 0 ? -var1409 : var1409);
                                var1414 = (var1410 < 0 ? -var1410 : var1410);
                                var1415 = var1412 > var1414;
                                if (var1412 > var1414) {
                                    var1402 = var905;
                                    var1403 = var892;
                                    var1404 = var927;
                                    var1405 = var914;
                                }
                                if (var1404 < var1402) {
                                    var1416 = var1402;
                                    var1402 = var1404;
                                    var1404 = var1416;
                                    var1417 = var1403;
                                    var1403 = var1405;
                                    var1405 = var1417;
                                }
                                var1418 = var1404 - var1402;
                                var1419 = var1405 - var1403;
                                var1423 = Math.floor((var1405 - var1403 < 0 ? -var1419 : var1419));
                                var1427 = Math.floor(var1418 / 2.0);
                                var1428 = var1403;
                                var1429 = (var1403 < var1405 ? 1 : -1);
                                var1430 = true;
                                if (var1415) {
                                    var1433 = var1404 + 1;
                                    for (var1434 in var1402...var1433) {
                                        var1435 = var95(var1428, var1434);
                                        if (!var1435) {
                                            var1430 = false;
                                            break;
                                        }
                                        var1437 = var1427 - var1423;
                                        var1427 = var1437;
                                        if (var1437 < 0) {
                                            var1428 += var1429;
                                            var1427 += var1418;
                                        }
                                    }
                                } else {
                                    var1443 = var1404 + 1;
                                    for (var1444 in var1402...var1443) {
                                        var1445 = var95(var1444, var1428);
                                        if (!var1445) {
                                            var1430 = false;
                                            break;
                                        }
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
                    owner5 = this.owner;
                    item6 = this.item;
                    if (this.item == null) {
                        var1454 = null;
                    } else {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem4 = Data.item;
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
                            byId3 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(var21);
                        }
                        var1454 = item7._itemData;
                    }
                    props3 = var1454.props;
                    propsDps = var1454.props.dps;
                    if (propsDps == null) {
                        var1481 = 0.0;
                    } else {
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
                                        if (propsDps == null) {
                                            var1601 = null;
                                        } else {
                                            var1601 = Std.string(propsDps);
                                        }
                                        var21 = var1601.substr(1, 999);
                                        var1481 = cast(Std.parseInt("0x" + var21), Int);
                                    }
                                } else {
                                    var103 = propsDps;
                                    if (var103.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1500 = var103[0];
                                            if (null == null) {
                                                var1509 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed2 = null.seed;
                                                var1514 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1514;
                                                var1509 = 0.9 + ((Std.int(var1514) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var1527 = var1500 * var1509;
                                            typeof3 = Type.typeof(var103[0]);
                                            var105 = Type.ValueType.TInt;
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
                                                var1558 = var103[0];
                                                var1481 = var1558 + Math.random() * (var103[1] - var1558);
                                            } else {
                                                var1574 = var103[0];
                                                seed3 = null.seed;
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
                    if (this.item == null) {
                        var106 = null;
                    } else {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem5 = Data.item;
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
                            byId4 = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(var21);
                        }
                        var106 = item8._itemData;
                    }
                    props4 = var106.props;
                    atk = tool.atk.AttackUtils.createFromHeroItem(owner5, item6, var1481 * cast(var106.props.tick, Float));
                    atk.dmgMultiplier *= tierDamage;
                    atk.dmgMultiplier += tierDamage;
                    atk.addTag(7);
                    atk.breachBonus = 1.0;
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.isSuccess()) {
                        owner2 = this.owner;
                        e1.bump(this.owner.dir * 0.03, 0.0, null);
                    }
                }
            }
            if (this.owner._level != null) {
                var109 = 5;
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
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (hitArea.isCircle) {
                                if (hitArea.relativeTo == null) {
                                    var1705 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo43 = hitArea.relativeTo;
                                    cx18 = hitAreaRelativeTo43.cx;
                                    cx19 = hitAreaRelativeTo43.cx;
                                    xr10 = hitAreaRelativeTo43.xr;
                                    var1712 = (cx19 + hitAreaRelativeTo43.xr) * 24.0;
                                    hitAreaRelativeTo44 = hitArea.relativeTo;
                                    var1705 = var1712 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                entityCx = entity.cx;
                                entityCx2 = entity.cx;
                                entityXr = entity.xr;
                                var1723 = (entityCx2 + entity.xr) * 24.0;
                                entityRadius = entity.radius;
                                var1725 = var1723 - entity.radius;
                                hitAreaWidPx11 = hitArea.widPx;
                                if (var1705 >= var1725 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (hitArea.relativeTo == null) {
                                        var1737 = hitArea.x;
                                    } else {
                                        hitAreaRelativeTo45 = hitArea.relativeTo;
                                        cx20 = hitAreaRelativeTo45.cx;
                                        cx21 = hitAreaRelativeTo45.cx;
                                        xr11 = hitAreaRelativeTo45.xr;
                                        var1744 = (cx21 + hitAreaRelativeTo45.xr) * 24.0;
                                        hitAreaRelativeTo46 = hitArea.relativeTo;
                                        var1737 = var1744 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    entityCx3 = entity.cx;
                                    entityCx4 = entity.cx;
                                    entityXr2 = entity.xr;
                                    var1755 = (entityCx4 + entity.xr) * 24.0;
                                    entityRadius2 = entity.radius;
                                    var1757 = var1755 + entity.radius;
                                    hitAreaWidPx12 = hitArea.widPx;
                                    var1768 = var1737 < var1757 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1768 = false;
                                }
                                if (var1768) {
                                    if (hitArea.relativeTo == null) {
                                        var1770 = hitArea.y;
                                    } else {
                                        hitAreaRelativeTo47 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            hitAreaRelativeTo48 = hitArea.relativeTo;
                                            cy32 = hitAreaRelativeTo48.cy;
                                            cy33 = hitAreaRelativeTo48.cy;
                                            yr17 = hitAreaRelativeTo48.yr;
                                            var1785 = (cy33 + hitAreaRelativeTo48.yr) * 24.0;
                                            hitAreaRelativeTo49 = hitArea.relativeTo;
                                            var1770 = var1785 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            hitAreaRelativeTo50 = hitArea.relativeTo;
                                            cy34 = hitAreaRelativeTo50.cy;
                                            cy35 = hitAreaRelativeTo50.cy;
                                            yr18 = hitAreaRelativeTo50.yr;
                                            var1798 = (cy35 + hitAreaRelativeTo50.yr) * 24.0;
                                            hei10 = hitAreaRelativeTo50.hei;
                                            var1770 = var1798 - hitAreaRelativeTo50.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    entityCy = entity.cy;
                                    entityCy2 = entity.cy;
                                    entityYr = entity.yr;
                                    var1809 = (entityCy2 + entity.yr) * 24.0;
                                    entityHei = entity.hei;
                                    var1813 = var1809 - entity.hei * 0.5;
                                    entityHei2 = entity.hei;
                                    var1817 = var1813 - entity.hei * 0.5;
                                    hitAreaWidPx13 = hitArea.widPx;
                                    var1828 = var1770 >= var1817 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1828 = false;
                                }
                                if (var1828) {
                                    if (hitArea.relativeTo == null) {
                                        var1830 = hitArea.y;
                                    } else {
                                        hitAreaRelativeTo51 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            hitAreaRelativeTo52 = hitArea.relativeTo;
                                            cy36 = hitAreaRelativeTo52.cy;
                                            cy37 = hitAreaRelativeTo52.cy;
                                            yr19 = hitAreaRelativeTo52.yr;
                                            var1846 = (cy37 + hitAreaRelativeTo52.yr) * 24.0;
                                            hitAreaRelativeTo53 = hitArea.relativeTo;
                                            var1830 = var1846 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            hitAreaRelativeTo54 = hitArea.relativeTo;
                                            cy38 = hitAreaRelativeTo54.cy;
                                            cy39 = hitAreaRelativeTo54.cy;
                                            yr20 = hitAreaRelativeTo54.yr;
                                            var1859 = (cy39 + hitAreaRelativeTo54.yr) * 24.0;
                                            hei11 = hitAreaRelativeTo54.hei;
                                            var1830 = var1859 - hitAreaRelativeTo54.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    entityCy3 = entity.cy;
                                    entityCy4 = entity.cy;
                                    entityYr2 = entity.yr;
                                    var1870 = (entityCy4 + entity.yr) * 24.0;
                                    entityHei3 = entity.hei;
                                    var1874 = var1870 - entity.hei * 0.5;
                                    entityHei4 = entity.hei;
                                    var1878 = var1874 + entity.hei * 0.5;
                                    hitAreaWidPx14 = hitArea.widPx;
                                    var1702 = var1830 < var1878 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1702 = false;
                                }
                            } else {
                                if (hitArea.relativeTo == null) {
                                    var1892 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo55 = hitArea.relativeTo;
                                    cx22 = hitAreaRelativeTo55.cx;
                                    cx23 = hitAreaRelativeTo55.cx;
                                    xr12 = hitAreaRelativeTo55.xr;
                                    var1899 = (cx23 + hitAreaRelativeTo55.xr) * 24.0;
                                    hitAreaRelativeTo56 = hitArea.relativeTo;
                                    var1892 = var1899 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                entityCx5 = entity.cx;
                                entityCx6 = entity.cx;
                                entityXr3 = entity.xr;
                                var1910 = (entityCx6 + entity.xr) * 24.0;
                                entityRadius3 = entity.radius;
                                var1912 = var1910 - entity.radius;
                                hitAreaWidPx15 = hitArea.widPx;
                                if (var1892 >= var1912 - hitArea.widPx * 0.5) {
                                    if (hitArea.relativeTo == null) {
                                        var1918 = hitArea.x;
                                    } else {
                                        hitAreaRelativeTo57 = hitArea.relativeTo;
                                        cx24 = hitAreaRelativeTo57.cx;
                                        cx25 = hitAreaRelativeTo57.cx;
                                        xr13 = hitAreaRelativeTo57.xr;
                                        var1925 = (cx25 + hitAreaRelativeTo57.xr) * 24.0;
                                        hitAreaRelativeTo58 = hitArea.relativeTo;
                                        var1918 = var1925 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    entityCx7 = entity.cx;
                                    entityCx8 = entity.cx;
                                    entityXr4 = entity.xr;
                                    var1936 = (entityCx8 + entity.xr) * 24.0;
                                    entityRadius4 = entity.radius;
                                    var1938 = var1936 + entity.radius;
                                    hitAreaWidPx16 = hitArea.widPx;
                                    var1943 = var1918 < var1938 + hitArea.widPx * 0.5;
                                } else {
                                    var1943 = false;
                                }
                                if (var1943) {
                                    if (hitArea.relativeTo == null) {
                                        var1945 = hitArea.y;
                                    } else {
                                        hitAreaRelativeTo59 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            hitAreaRelativeTo60 = hitArea.relativeTo;
                                            cy40 = hitAreaRelativeTo60.cy;
                                            cy41 = hitAreaRelativeTo60.cy;
                                            yr21 = hitAreaRelativeTo60.yr;
                                            var1961 = (cy41 + hitAreaRelativeTo60.yr) * 24.0;
                                            hitAreaRelativeTo61 = hitArea.relativeTo;
                                            var1945 = var1961 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            hitAreaRelativeTo62 = hitArea.relativeTo;
                                            cy42 = hitAreaRelativeTo62.cy;
                                            cy43 = hitAreaRelativeTo62.cy;
                                            yr22 = hitAreaRelativeTo62.yr;
                                            var1974 = (cy43 + hitAreaRelativeTo62.yr) * 24.0;
                                            hei12 = hitAreaRelativeTo62.hei;
                                            var1945 = var1974 - hitAreaRelativeTo62.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    entityCy5 = entity.cy;
                                    entityCy6 = entity.cy;
                                    entityYr3 = entity.yr;
                                    var1985 = (entityCy6 + entity.yr) * 24.0;
                                    entityHei5 = entity.hei;
                                    var1989 = var1985 - entity.hei * 0.5;
                                    entityHei6 = entity.hei;
                                    var1993 = var1989 - entity.hei * 0.5;
                                    hitAreaHeiPx5 = hitArea.heiPx;
                                    var1998 = var1945 >= var1993 - hitArea.heiPx * 0.5;
                                } else {
                                    var1998 = false;
                                }
                                if (var1998) {
                                    if (hitArea.relativeTo == null) {
                                        var2000 = hitArea.y;
                                    } else {
                                        hitAreaRelativeTo63 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            hitAreaRelativeTo64 = hitArea.relativeTo;
                                            cy44 = hitAreaRelativeTo64.cy;
                                            cy45 = hitAreaRelativeTo64.cy;
                                            yr23 = hitAreaRelativeTo64.yr;
                                            var2016 = (cy45 + hitAreaRelativeTo64.yr) * 24.0;
                                            hitAreaRelativeTo65 = hitArea.relativeTo;
                                            var2000 = var2016 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            hitAreaRelativeTo66 = hitArea.relativeTo;
                                            cy46 = hitAreaRelativeTo66.cy;
                                            cy47 = hitAreaRelativeTo66.cy;
                                            yr24 = hitAreaRelativeTo66.yr;
                                            var2029 = (cy47 + hitAreaRelativeTo66.yr) * 24.0;
                                            hei13 = hitAreaRelativeTo66.hei;
                                            var2000 = var2029 - hitAreaRelativeTo66.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    entityCy7 = entity.cy;
                                    entityCy8 = entity.cy;
                                    entityYr4 = entity.yr;
                                    var2040 = (entityCy8 + entity.yr) * 24.0;
                                    entityHei7 = entity.hei;
                                    var2044 = var2040 - entity.hei * 0.5;
                                    entityHei8 = entity.hei;
                                    var2048 = var2044 + entity.hei * 0.5;
                                    hitAreaHeiPx6 = hitArea.heiPx;
                                    var1702 = var2000 < var2048 + hitArea.heiPx * 0.5;
                                } else {
                                    var1702 = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                if (hitArea.relativeTo == null) {
                                    var2058 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo67 = hitArea.relativeTo;
                                    cx26 = hitAreaRelativeTo67.cx;
                                    cx27 = hitAreaRelativeTo67.cx;
                                    xr14 = hitAreaRelativeTo67.xr;
                                    var2063 = cx27 + hitAreaRelativeTo67.xr;
                                    hitAreaRelativeTo68 = hitArea.relativeTo;
                                    var2058 = var2063 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                if (hitArea.relativeTo == null) {
                                    var2074 = hitArea.y;
                                } else {
                                    hitAreaRelativeTo69 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        hitAreaRelativeTo70 = hitArea.relativeTo;
                                        cy48 = hitAreaRelativeTo70.cy;
                                        cy49 = hitAreaRelativeTo70.cy;
                                        yr25 = hitAreaRelativeTo70.yr;
                                        var2088 = cy49 + hitAreaRelativeTo70.yr;
                                        hitAreaRelativeTo71 = hitArea.relativeTo;
                                        var2074 = var2088 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        hitAreaRelativeTo72 = hitArea.relativeTo;
                                        cy50 = hitAreaRelativeTo72.cy;
                                        cy51 = hitAreaRelativeTo72.cy;
                                        yr26 = hitAreaRelativeTo72.yr;
                                        var2102 = cy51 + hitAreaRelativeTo72.yr;
                                        hei14 = hitAreaRelativeTo72.hei;
                                        var2074 = var2102 * 24.0 - hitAreaRelativeTo72.hei * 0.5 + hitArea.y;
                                    }
                                }
                                entityCx9 = entity.cx;
                                entityCx10 = entity.cx;
                                entityXr5 = entity.xr;
                                var2116 = (entityCx10 + entity.xr) * 24.0;
                                entityCy9 = entity.cy;
                                entityCy10 = entity.cy;
                                entityYr5 = entity.yr;
                                var2122 = (entityCy10 + entity.yr) * 24.0;
                                entityHei9 = entity.hei;
                                var2126 = var2122 - entity.hei * 0.5;
                                hitAreaWidPx17 = hitArea.widPx;
                                var2140 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                entityRadius5 = entity.radius;
                                var2142 = var2140 + entity.radius;
                                hitAreaWidPx18 = hitArea.widPx;
                                var2145 = hitArea.widPx / 24.0;
                                entityRadius6 = entity.radius;
                                var1702 = (var2058 - var2116) * (var2058 - var2116) + (var2074 - var2126) * (var2074 - var2126) <= var2142 * (var2145 * 24.0 * 0.5 + entity.radius);
                            } else {
                                if (hitArea.relativeTo == null) {
                                    var2156 = hitArea.x;
                                } else {
                                    hitAreaRelativeTo73 = hitArea.relativeTo;
                                    cx28 = hitAreaRelativeTo73.cx;
                                    cx29 = hitAreaRelativeTo73.cx;
                                    xr15 = hitAreaRelativeTo73.xr;
                                    var2161 = cx29 + hitAreaRelativeTo73.xr;
                                    hitAreaRelativeTo74 = hitArea.relativeTo;
                                    var2156 = var2161 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                entityCx11 = entity.cx;
                                entityCx12 = entity.cx;
                                entityXr6 = entity.xr;
                                var2175 = (entityCx12 + entity.xr) * 24.0;
                                hitAreaWidPx19 = hitArea.widPx;
                                var2179 = var2156 - hitArea.widPx * 0.5;
                                entityRadius7 = entity.radius;
                                if (var2175 >= var2179 - entity.radius * 0.75) {
                                    if (hitArea.relativeTo == null) {
                                        var2186 = hitArea.x;
                                    } else {
                                        hitAreaRelativeTo75 = hitArea.relativeTo;
                                        cx30 = hitAreaRelativeTo75.cx;
                                        cx31 = hitAreaRelativeTo75.cx;
                                        xr16 = hitAreaRelativeTo75.xr;
                                        var2191 = cx31 + hitAreaRelativeTo75.xr;
                                        hitAreaRelativeTo76 = hitArea.relativeTo;
                                        var2186 = var2191 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    entityCx13 = entity.cx;
                                    entityCx14 = entity.cx;
                                    entityXr7 = entity.xr;
                                    var2203 = entityCx14 + entity.xr;
                                    hitAreaWidPx20 = hitArea.widPx;
                                    var2209 = var2186 + hitArea.widPx * 0.5;
                                    entityRadius8 = entity.radius;
                                    var2214 = var2203 * 24.0 < var2209 + entity.radius * 0.75;
                                } else {
                                    var2214 = false;
                                }
                                if (var2214) {
                                    if (hitArea.relativeTo == null) {
                                        var2217 = hitArea.y;
                                    } else {
                                        hitAreaRelativeTo77 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            hitAreaRelativeTo78 = hitArea.relativeTo;
                                            cy52 = hitAreaRelativeTo78.cy;
                                            cy53 = hitAreaRelativeTo78.cy;
                                            yr27 = hitAreaRelativeTo78.yr;
                                            var2231 = cy53 + hitAreaRelativeTo78.yr;
                                            hitAreaRelativeTo79 = hitArea.relativeTo;
                                            var2217 = var2231 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            hitAreaRelativeTo80 = hitArea.relativeTo;
                                            cy54 = hitAreaRelativeTo80.cy;
                                            cy55 = hitAreaRelativeTo80.cy;
                                            yr28 = hitAreaRelativeTo80.yr;
                                            var2245 = cy55 + hitAreaRelativeTo80.yr;
                                            hei15 = hitAreaRelativeTo80.hei;
                                            var2217 = var2245 * 24.0 - hitAreaRelativeTo80.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    entityCy11 = entity.cy;
                                    entityCy12 = entity.cy;
                                    entityYr6 = entity.yr;
                                    var2259 = (entityCy12 + entity.yr) * 24.0;
                                    entityHei10 = entity.hei;
                                    var2263 = var2259 - entity.hei * 0.5;
                                    hitAreaHeiPx7 = hitArea.heiPx;
                                    var2267 = var2217 - hitArea.heiPx * 0.5;
                                    entityRadius9 = entity.radius;
                                    var2272 = var2263 >= var2267 - entity.radius * 0.75;
                                } else {
                                    var2272 = false;
                                }
                                if (var2272) {
                                    if (hitArea.relativeTo == null) {
                                        var2275 = hitArea.y;
                                    } else {
                                        hitAreaRelativeTo81 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            hitAreaRelativeTo82 = hitArea.relativeTo;
                                            cy56 = hitAreaRelativeTo82.cy;
                                            cy57 = hitAreaRelativeTo82.cy;
                                            yr29 = hitAreaRelativeTo82.yr;
                                            var2289 = cy57 + hitAreaRelativeTo82.yr;
                                            hitAreaRelativeTo83 = hitArea.relativeTo;
                                            var2275 = var2289 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            hitAreaRelativeTo84 = hitArea.relativeTo;
                                            cy58 = hitAreaRelativeTo84.cy;
                                            cy59 = hitAreaRelativeTo84.cy;
                                            yr30 = hitAreaRelativeTo84.yr;
                                            var2303 = cy59 + hitAreaRelativeTo84.yr;
                                            hei16 = hitAreaRelativeTo84.hei;
                                            var2275 = var2303 * 24.0 - hitAreaRelativeTo84.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    entityCy13 = entity.cy;
                                    entityCy14 = entity.cy;
                                    entityYr7 = entity.yr;
                                    var2317 = (entityCy14 + entity.yr) * 24.0;
                                    entityHei11 = entity.hei;
                                    var2321 = var2317 - entity.hei * 0.5;
                                    hitAreaHeiPx8 = hitArea.heiPx;
                                    var2325 = var2275 + hitArea.heiPx * 0.5;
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
                        owner6 = this.owner;
                        item9 = this.item;
                        if (this.item == null) {
                            var2338 = null;
                        } else {
                            item10 = this.item;
                            if (item10._itemData == null) {
                                dataItem6 = Data.item;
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
                                byId5 = dataItem6.byId;
                                item10._itemData = dataItem6.byId.get(var21);
                            }
                            var2338 = item10._itemData;
                        }
                        props5 = var2338.props;
                        propsDps2 = var2338.props.dps;
                        if (propsDps2 == null) {
                            var2366 = 0.0;
                        } else {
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
                                            if (propsDps2 == null) {
                                                var2495 = null;
                                            } else {
                                                var2495 = Std.string(propsDps2);
                                            }
                                            var21 = var2495.substr(1, 999);
                                            var2366 = cast(Std.parseInt("0x" + var21), Int);
                                        }
                                    } else {
                                        var2378 = propsDps2;
                                        if (var2378.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var2391 = var2378[0];
                                                if (null == null) {
                                                    var2400 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    seed4 = null.seed;
                                                    var2405 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var2405;
                                                    var2400 = 0.9 + ((Std.int(var2405) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var2418 = var2391 * var2400;
                                                typeof5 = Type.typeof(var2378[0]);
                                                var2427 = Type.ValueType.TInt;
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
                                                    var2452 = var2378[0];
                                                    var2366 = var2452 + Math.random() * (var2378[1] - var2452);
                                                } else {
                                                    var2468 = var2378[0];
                                                    seed5 = null.seed;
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
                        if (this.item == null) {
                            var2504 = null;
                        } else {
                            item11 = this.item;
                            if (item11._itemData == null) {
                                dataItem7 = Data.item;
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
                                byId6 = dataItem7.byId;
                                item11._itemData = dataItem7.byId.get(var21);
                            }
                            var2504 = item11._itemData;
                        }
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
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: String;
        var var28: Bool;
        var var83: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var owner3: en.Hero;
        var owner2: en.Hero;
        var var43: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var170: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        super.postUpdate();
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        var tick: Float = 0.02 / tierDamage;
        if (timeLeft <= 2.0) {
            tick = 0.1;
            var anim: AnimManager = (cast this.owner : en.Hero).spr.get_anim();
            if (this.item == null) {
                var13 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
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
            if (cd2.fastCheck.exists(-1788870656)) {
                var28 = true;
            } else {
                var83 = Math.ffloor(var78 * 1000.0) / 1000.0;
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
                            cdInst = new tool.Cooldown.CdInst(-1788870656, var83);
                            cd2.fastCheck.set(-1788870656, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var28 = false;
            }
            if (!var28) {
                owner3 = (cast this.owner : en.Hero);
                owner2 = (cast this.owner : en.Hero);
                FlashLight.create((cast this.owner : en.Hero)._level, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 16733440, 240.0, cast 2, 0.1, null);
            }
        }
        var cdFx: Bool = this.owner.cd.fastCheck.exists(1375731712);
        var charging: Bool = this.cd.fastCheck.exists(-1967128576);
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var135: Float = tick * this.owner.cd.baseFps;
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
            if (this.item == null) {
                var170 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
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
            if (this.item == null) {
                var48 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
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
        var var2: Int;
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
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
