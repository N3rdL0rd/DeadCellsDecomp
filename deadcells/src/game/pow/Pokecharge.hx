// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib.LibGroup;

class Pokecharge extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Pokecharge);

    public var target: en.Mob;
    public var ok: Bool;

    public function new(owner: Entity, i: tool.InventItem) {
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var117: tool.DecisionHelper.DecisionElement;
        var item4: Dynamic;
        var item3: en.Mob;
        var affects2: Array<Dynamic>;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var145: tool.DecisionHelper.DecisionElement;
        var item5: Dynamic;
        var item6: en.Mob;
        var is2: Bool;
        var var27: Bool;
        var var26: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var wid2: Int;
        var cx3: Int;
        var var170: Int;
        var cy3: Int;
        var var180: Bool;
        var ownerCx2: Int;
        var ownerCx: Float;
        var ownerXr: Float;
        var var187: Int;
        var ownerCy: Int;
        var ownerCy2: Float;
        var ownerYr: Float;
        var var192: Float;
        var ownerHei2: Float;
        var var198: Int;
        var cx4: Int;
        var cx5: Float;
        var xr2: Float;
        var var207: Int;
        var cy4: Int;
        var cy5: Float;
        var yr2: Float;
        var var212: Float;
        var hei4: Float;
        var var218: Int;
        var var219: Int;
        var var43: Int;
        var var44: Int;
        var var45: Int;
        var var221: LevelMap;
        var wid3: Int;
        var var240: Bool;
        var wid5: Int;
        var var30: LevelMap;
        var var259: Array<Int>;
        var var260: Int;
        var var262: Int;
        var var264: Int;
        var var51: Bool;
        var var307: LevelMap;
        var var309: Int;
        var wid6: Int;
        var var312: Int;
        var var53: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var54: SpotFlags;
        var var320: Int;
        var var326: LevelMap;
        var wid7: Int;
        var var348: Bool;
        var wid8: Int;
        var var49: LevelMap;
        var var367: Array<Int>;
        var var368: Int;
        var var370: Int;
        var var372: Int;
        var var55: Bool;
        var var417: LevelMap;
        var var419: Int;
        var wid9: Int;
        var var422: Int;
        var var56: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var427: SpotFlags;
        var var431: Int;
        var var436: Bool;
        var var439: Int;
        var var440: Int;
        var var442: Int;
        var var444: Int;
        var var445: Bool;
        var var446: Int;
        var var447: Int;
        var var448: Int;
        var var449: Int;
        var var451: Int;
        var var455: Int;
        var var60: Int;
        var var61: Int;
        var var456: Bool;
        var var63: Int;
        var var459: LevelMap;
        var wid4: Int;
        var var478: Bool;
        var wid10: Int;
        var var492: LevelMap;
        var var498: Array<Int>;
        var var499: Int;
        var var501: Int;
        var var503: Int;
        var var69: Bool;
        var var546: LevelMap;
        var var548: Int;
        var wid11: Int;
        var var551: Int;
        var var71: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var556: SpotFlags;
        var var560: Int;
        var var566: Int;
        var var572: Int;
        var var575: LevelMap;
        var wid12: Int;
        var var597: Bool;
        var wid13: Int;
        var var611: LevelMap;
        var var617: Array<Int>;
        var var618: Int;
        var var620: Int;
        var var622: Int;
        var var666: Bool;
        var var668: LevelMap;
        var var670: Int;
        var wid14: Int;
        var var673: Int;
        var var676: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var679: SpotFlags;
        var var683: Int;
        var var689: Int;
        var var693: Int;
        var var694: Int;
        var var695: Int;
        var var696: Int;
        var var72: ((Int, Int) -> Bool);
        var var700: Int;
        var var701: Int;
        var var703: Int;
        var var705: Int;
        var var706: Bool;
        var var707: Int;
        var var708: Int;
        var var709: Int;
        var var710: Int;
        var var714: Int;
        var var718: Int;
        var var719: Int;
        var var720: Int;
        var var721: Bool;
        var var724: Int;
        var var726: Bool;
        var var728: Int;
        var var734: Int;
        var var736: Bool;
        var var738: Int;
        var var743: Float;
        var var745: Float;
        var ownerCx3: Int;
        var ownerCx4: Float;
        var ownerXr2: Float;
        var var750: Float;
        var cx6: Int;
        var cx7: Float;
        var xr3: Float;
        var var755: Float;
        var ownerCy3: Int;
        var ownerCy4: Float;
        var ownerYr2: Float;
        var var759: Float;
        var ownerHei: Float;
        var var761: Float;
        var cy6: Int;
        var cy7: Float;
        var yr3: Float;
        var var765: Float;
        var hei2: Float;
        var var767: Float;
        var var75: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var80: String;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var793: Bool;
        var var795: Bool;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var814: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var84: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var item9: en.Mob;
        var var825: Float;
        var var827: Float;
        var ownerCx5: Int;
        var ownerCx6: Float;
        var ownerXr3: Float;
        var var832: Float;
        var cx8: Int;
        var cx9: Float;
        var xr4: Float;
        var var837: Float;
        var ownerCy5: Int;
        var ownerCy6: Float;
        var ownerYr3: Float;
        var var841: Float;
        var ownerHei3: Float;
        var var844: Float;
        var cy8: Int;
        var cy9: Float;
        var yr4: Float;
        var var848: Float;
        var hei3: Float;
        var var850: Float;
        var var868: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var lifeRatio: Float;
        var var102: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var1039: Float;
        super(owner, i);
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var15 in 0...dhElementsCount) {
            dhAll = cast dh.all;
            if (!dh.all[var15].out) {
                dhAll2 = cast dh.all;
                var117 = dh.all[var15];
                item4 = var117.item;
                item3 = var117.item;
                affects2 = item3.affects;
                if (item3.affects[60].length <= 0) {
                    dhAll3 = cast dh.all;
                    dh.all[var15].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var136 in 0...dhElementsCount2) {
            dhAll4 = cast dh.all;
            if (!dh.all[var136].out) {
                dhAll5 = cast dh.all;
                var145 = dh.all[var136];
                item5 = var145.item;
                item6 = var145.item;
                is2 = Std.is(item6, en.inter.Door);
                if (!is2 && !Std.is(item6, en.active.EtheralDoorSocle)) {
                    var27 = false;
                } else {
                    if (owner._level == null) {
                        var26 = null;
                    } else {
                        var26 = owner._level.map;
                    }
                    cx2 = item6.cx;
                    cy2 = item6.cy;
                    if (cx2 >= 0 && cx2 < var26.wid && cy2 >= 0 && cy2 < var26.hei) {
                        wid2 = var26.wid;
                        var27 = var26.collisions[cx2 + cy2 * var26.wid] & 1 != 0;
                    } else {
                        var27 = true;
                    }
                }
                if (var27) {
                    cx3 = item6.cx;
                    var170 = item6.cx - 1;
                    cy3 = item6.cy;
                    var180 = owner.sightCheckCase(var170, item6.cy, false, null) || owner.sightCheckCase(item6.cx + 1, item6.cy, false, null);
                } else {
                    ownerCx2 = owner.cx;
                    ownerCx = owner.cx;
                    ownerXr = owner.xr;
                    var187 = Std.int((ownerCx + owner.xr) * 24.0 / 24.0);
                    ownerCy = owner.cy;
                    ownerCy2 = owner.cy;
                    ownerYr = owner.yr;
                    var192 = (ownerCy2 + owner.yr) * 24.0;
                    ownerHei2 = owner.hei;
                    var198 = Std.int((var192 - owner.hei * 0.5) / 24.0);
                    cx4 = item6.cx;
                    cx5 = item6.cx;
                    xr2 = item6.xr;
                    var207 = Std.int((cx5 + item6.xr) * 24.0 / 24.0);
                    cy4 = item6.cy;
                    cy5 = item6.cy;
                    yr2 = item6.yr;
                    var212 = (cy5 + item6.yr) * 24.0;
                    hei4 = item6.hei;
                    var218 = Std.int((var212 - item6.hei * 0.5) / 24.0);
                    if (null != null) {
                        var219 = var187;
                        var43 = var198;
                        var44 = var207;
                        var45 = var218;
                        if (owner._level == null) {
                            var221 = null;
                        } else {
                            var221 = owner._level.map;
                        }
                        if (var187 >= 0 && var187 < var221.wid && var198 >= 0 && var198 < var221.hei) {
                            if (var187 >= 0 && var187 < var221.wid && var198 >= 0 && var198 < var221.hei) {
                                wid3 = var221.wid;
                                var240 = var221.collisions[var187 + var198 * var221.wid] & 1 != 0;
                            } else {
                                var240 = true;
                            }
                            if (var240) {
                                wid5 = var221.wid;
                                if (var221.collisions[var187 + var198 * var221.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = owner._level.map;
                                        }
                                        if (var187 >= 0 && var187 < var30.wid && var198 >= 0 && var198 < var30.hei) {
                                            var259 = var30.collisions;
                                            var260 = var30.wid;
                                            var262 = var187 + var198 * var260;
                                            var264 = var259[var262];
                                            if (var264 & 8 != 0) {
                                                if (var187 < 0 || var187 >= var30.wid || var198 + 1 < 0 || var198 + 1 >= var30.hei || var30.collisions[var187 + (var198 + 1) * var30.wid] & 1 != 0) {
                                                    var51 = var187 >= 0 && var187 < var30.wid && var198 - 1 >= 0 && var198 - 1 < var30.hei && var30.collisions[var187 + (var198 - 1) * var30.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = true;
                                }
                            } else {
                                var51 = true;
                            }
                        } else {
                            if (false) {
                                if (owner._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = owner._level.map;
                                }
                                if (var187 >= 0 && var187 < var30.wid && var198 >= 0 && var198 < var30.hei) {
                                    var259 = var30.collisions;
                                    var260 = var30.wid;
                                    var262 = var187 + var198 * var260;
                                    var264 = var259[var262];
                                    if (var264 & 8 != 0) {
                                        if (var187 < 0 || var187 >= var30.wid || var198 + 1 < 0 || var198 + 1 >= var30.hei || var30.collisions[var187 + (var198 + 1) * var30.wid] & 1 != 0) {
                                            var51 = var187 >= 0 && var187 < var30.wid && var198 - 1 >= 0 && var198 - 1 < var30.hei && var30.collisions[var187 + (var198 - 1) * var30.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        }
                        if (!var51) {
                            if (owner._level == null) {
                                var307 = null;
                            } else {
                                var307 = owner._level.map;
                            }
                            var309 = cast(null, Int);
                            wid6 = var307.wid;
                            var312 = var187 + var198 * var307.wid;
                            if (var312 >= var307.fastSpots.length) {
                                var53 = false;
                            } else {
                                fastSpots2 = cast var307.fastSpots;
                                var54 = var307.fastSpots[var312];
                                if (var54 != null) {
                                    if (var309 > 31) {
                                        var320 = var54.high;
                                    } else {
                                        var320 = var54.low;
                                    }
                                    var53 = var320 & 1 << var309 != 0;
                                } else {
                                    var53 = false;
                                }
                            }
                        } else {
                            var53 = true;
                        }
                        if (var53) {
                            if (owner._level == null) {
                                var326 = null;
                            } else {
                                var326 = owner._level.map;
                            }
                            if (var207 >= 0 && var207 < var326.wid && var218 >= 0 && var218 < var326.hei) {
                                if (var207 >= 0 && var207 < var326.wid && var218 >= 0 && var218 < var326.hei) {
                                    wid7 = var326.wid;
                                    var348 = var326.collisions[var207 + var218 * var326.wid] & 1 != 0;
                                } else {
                                    var348 = true;
                                }
                                if (var348) {
                                    wid8 = var326.wid;
                                    if (var326.collisions[var207 + var218 * var326.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner._level == null) {
                                                var49 = null;
                                            } else {
                                                var49 = owner._level.map;
                                            }
                                            if (var207 >= 0 && var207 < var49.wid && var218 >= 0 && var218 < var49.hei) {
                                                var367 = var49.collisions;
                                                var368 = var49.wid;
                                                var370 = var207 + var218 * var368;
                                                var372 = var367[var370];
                                                if (var372 & 8 != 0) {
                                                    if (var207 < 0 || var207 >= var49.wid || var218 + 1 < 0 || var218 + 1 >= var49.hei || var49.collisions[var207 + (var218 + 1) * var49.wid] & 1 != 0) {
                                                        var55 = var207 >= 0 && var207 < var49.wid && var218 - 1 >= 0 && var218 - 1 < var49.hei && var49.collisions[var207 + (var218 - 1) * var49.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner._level == null) {
                                        var49 = null;
                                    } else {
                                        var49 = owner._level.map;
                                    }
                                    if (var207 >= 0 && var207 < var49.wid && var218 >= 0 && var218 < var49.hei) {
                                        var367 = var49.collisions;
                                        var368 = var49.wid;
                                        var370 = var207 + var218 * var368;
                                        var372 = var367[var370];
                                        if (var372 & 8 != 0) {
                                            if (var207 < 0 || var207 >= var49.wid || var218 + 1 < 0 || var218 + 1 >= var49.hei || var49.collisions[var207 + (var218 + 1) * var49.wid] & 1 != 0) {
                                                var55 = var207 >= 0 && var207 < var49.wid && var218 - 1 >= 0 && var218 - 1 < var49.hei && var49.collisions[var207 + (var218 - 1) * var49.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            if (!var55) {
                                if (owner._level == null) {
                                    var417 = null;
                                } else {
                                    var417 = owner._level.map;
                                }
                                var419 = cast(null, Int);
                                wid9 = var417.wid;
                                var422 = var207 + var218 * var417.wid;
                                if (var422 >= var417.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    fastSpots3 = cast var417.fastSpots;
                                    var427 = var417.fastSpots[var422];
                                    if (var427 != null) {
                                        if (var419 > 31) {
                                            var431 = var427.high;
                                        } else {
                                            var431 = var427.low;
                                        }
                                        var56 = var431 & 1 << var419 != 0;
                                    } else {
                                        var56 = false;
                                    }
                                }
                            } else {
                                var56 = true;
                            }
                            var436 = !var56;
                        } else {
                            var436 = true;
                        }
                        if (var436) {
                            var180 = false;
                        } else {
                            var439 = var218 - var198;
                            var440 = var207 - var187;
                            var442 = (var439 < 0 ? -var439 : var439);
                            var444 = (var440 < 0 ? -var440 : var440);
                            var445 = var442 > var444;
                            if (var442 > var444) {
                                var219 = var198;
                                var43 = var187;
                                var44 = var218;
                                var45 = var207;
                            }
                            if (var44 < var219) {
                                var446 = var219;
                                var219 = var44;
                                var44 = var446;
                                var447 = var43;
                                var43 = var45;
                                var45 = var447;
                            }
                            var448 = var44 - var219;
                            var449 = var45 - var43;
                            var451 = Math.floor((var45 - var43 < 0 ? -var449 : var449));
                            var455 = Math.floor(var448 / 2.0);
                            var60 = var43;
                            var61 = (var43 < var45 ? 1 : -1);
                            var456 = true;
                            if (var445) {
                                var63 = var44 + 1;
                                for (var457 in var219...var63) {
                                    if (owner._level == null) {
                                        var459 = null;
                                    } else {
                                        var459 = owner._level.map;
                                    }
                                    if (var60 >= 0 && var60 < var459.wid && var457 >= 0 && var457 < var459.hei) {
                                        if (var60 >= 0 && var60 < var459.wid && var457 >= 0 && var457 < var459.hei) {
                                            wid4 = var459.wid;
                                            var478 = var459.collisions[var60 + var457 * var459.wid] & 1 != 0;
                                        } else {
                                            var478 = true;
                                        }
                                        if (var478) {
                                            wid10 = var459.wid;
                                            if (var459.collisions[var60 + var457 * var459.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner._level == null) {
                                                        var492 = null;
                                                    } else {
                                                        var492 = owner._level.map;
                                                    }
                                                    if (var60 >= 0 && var60 < var492.wid && var457 >= 0 && var457 < var492.hei) {
                                                        var498 = var492.collisions;
                                                        var499 = var492.wid;
                                                        var501 = var60 + var457 * var499;
                                                        var503 = var498[var501];
                                                        if (var503 & 8 != 0) {
                                                            if (var60 < 0 || var60 >= var492.wid || var457 + 1 < 0 || var457 + 1 >= var492.hei || var492.collisions[var60 + (var457 + 1) * var492.wid] & 1 != 0) {
                                                                var69 = var60 >= 0 && var60 < var492.wid && var457 - 1 >= 0 && var457 - 1 < var492.hei && var492.collisions[var60 + (var457 - 1) * var492.wid] & 512 != 0;
                                                            } else {
                                                                var69 = true;
                                                            }
                                                        } else {
                                                            var69 = false;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner._level == null) {
                                                var492 = null;
                                            } else {
                                                var492 = owner._level.map;
                                            }
                                            if (var60 >= 0 && var60 < var492.wid && var457 >= 0 && var457 < var492.hei) {
                                                var498 = var492.collisions;
                                                var499 = var492.wid;
                                                var501 = var60 + var457 * var499;
                                                var503 = var498[var501];
                                                if (var503 & 8 != 0) {
                                                    if (var60 < 0 || var60 >= var492.wid || var457 + 1 < 0 || var457 + 1 >= var492.hei || var492.collisions[var60 + (var457 + 1) * var492.wid] & 1 != 0) {
                                                        var69 = var60 >= 0 && var60 < var492.wid && var457 - 1 >= 0 && var457 - 1 < var492.hei && var492.collisions[var60 + (var457 - 1) * var492.wid] & 512 != 0;
                                                    } else {
                                                        var69 = true;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    }
                                    if (!var69) {
                                        if (owner._level == null) {
                                            var546 = null;
                                        } else {
                                            var546 = owner._level.map;
                                        }
                                        var548 = cast(null, Int);
                                        wid11 = var546.wid;
                                        var551 = var60 + var457 * var546.wid;
                                        if (var551 >= var546.fastSpots.length) {
                                            var71 = false;
                                        } else {
                                            fastSpots4 = cast var546.fastSpots;
                                            var556 = var546.fastSpots[var551];
                                            if (var556 != null) {
                                                if (var548 > 31) {
                                                    var560 = var556.high;
                                                } else {
                                                    var560 = var556.low;
                                                }
                                                var71 = var560 & 1 << var548 != 0;
                                            } else {
                                                var71 = false;
                                            }
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                    if (!var71) {
                                        var456 = false;
                                        break;
                                    }
                                    var566 = var455 - var451;
                                    var455 = var566;
                                    if (var566 < 0) {
                                        var60 += var61;
                                        var455 += var448;
                                    }
                                }
                            } else {
                                var572 = var44 + 1;
                                for (var573 in var219...var572) {
                                    if (owner._level == null) {
                                        var575 = null;
                                    } else {
                                        var575 = owner._level.map;
                                    }
                                    if (var573 >= 0 && var573 < var575.wid && var60 >= 0 && var60 < var575.hei) {
                                        if (var573 >= 0 && var573 < var575.wid && var60 >= 0 && var60 < var575.hei) {
                                            wid12 = var575.wid;
                                            var597 = var575.collisions[var573 + var60 * var575.wid] & 1 != 0;
                                        } else {
                                            var597 = true;
                                        }
                                        if (var597) {
                                            wid13 = var575.wid;
                                            if (var575.collisions[var573 + var60 * var575.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner._level == null) {
                                                        var611 = null;
                                                    } else {
                                                        var611 = owner._level.map;
                                                    }
                                                    if (var573 >= 0 && var573 < var611.wid && var60 >= 0 && var60 < var611.hei) {
                                                        var617 = var611.collisions;
                                                        var618 = var611.wid;
                                                        var620 = var573 + var60 * var618;
                                                        var622 = var617[var620];
                                                        if (var622 & 8 != 0) {
                                                            if (var573 < 0 || var573 >= var611.wid || var60 + 1 < 0 || var60 + 1 >= var611.hei || var611.collisions[var573 + (var60 + 1) * var611.wid] & 1 != 0) {
                                                                var666 = var573 >= 0 && var573 < var611.wid && var60 - 1 >= 0 && var60 - 1 < var611.hei && var611.collisions[var573 + (var60 - 1) * var611.wid] & 512 != 0;
                                                            } else {
                                                                var666 = true;
                                                            }
                                                        } else {
                                                            var666 = false;
                                                        }
                                                    } else {
                                                        var666 = false;
                                                    }
                                                } else {
                                                    var666 = false;
                                                }
                                            } else {
                                                var666 = true;
                                            }
                                        } else {
                                            var666 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner._level == null) {
                                                var611 = null;
                                            } else {
                                                var611 = owner._level.map;
                                            }
                                            if (var573 >= 0 && var573 < var611.wid && var60 >= 0 && var60 < var611.hei) {
                                                var617 = var611.collisions;
                                                var618 = var611.wid;
                                                var620 = var573 + var60 * var618;
                                                var622 = var617[var620];
                                                if (var622 & 8 != 0) {
                                                    if (var573 < 0 || var573 >= var611.wid || var60 + 1 < 0 || var60 + 1 >= var611.hei || var611.collisions[var573 + (var60 + 1) * var611.wid] & 1 != 0) {
                                                        var666 = var573 >= 0 && var573 < var611.wid && var60 - 1 >= 0 && var60 - 1 < var611.hei && var611.collisions[var573 + (var60 - 1) * var611.wid] & 512 != 0;
                                                    } else {
                                                        var666 = true;
                                                    }
                                                } else {
                                                    var666 = false;
                                                }
                                            } else {
                                                var666 = false;
                                            }
                                        } else {
                                            var666 = false;
                                        }
                                    }
                                    if (!var666) {
                                        if (owner._level == null) {
                                            var668 = null;
                                        } else {
                                            var668 = owner._level.map;
                                        }
                                        var670 = cast(null, Int);
                                        wid14 = var668.wid;
                                        var673 = var573 + var60 * var668.wid;
                                        if (var673 >= var668.fastSpots.length) {
                                            var676 = false;
                                        } else {
                                            fastSpots5 = cast var668.fastSpots;
                                            var679 = var668.fastSpots[var673];
                                            if (var679 != null) {
                                                if (var670 > 31) {
                                                    var683 = var679.high;
                                                } else {
                                                    var683 = var679.low;
                                                }
                                                var676 = var683 & 1 << var670 != 0;
                                            } else {
                                                var676 = false;
                                            }
                                        }
                                    } else {
                                        var676 = true;
                                    }
                                    if (!var676) {
                                        var456 = false;
                                        break;
                                    }
                                    var689 = var455 - var451;
                                    var455 = var689;
                                    if (var689 < 0) {
                                        var60 += var61;
                                        var455 += var448;
                                    }
                                }
                            }
                            var180 = var456;
                        }
                    } else {
                        var693 = var187;
                        var694 = var198;
                        var695 = var207;
                        var696 = var218;
                        if (false) {
                            var72 = owner.isPositionEmptyWithoutOneWay;
                        } else {
                            var72 = owner.isPositionEmpty;
                        }
                        if (var72(var187, var198) && var72(var207, var218)) {
                            var700 = var218 - var198;
                            var701 = var207 - var187;
                            var703 = (var700 < 0 ? -var700 : var700);
                            var705 = (var701 < 0 ? -var701 : var701);
                            var706 = var703 > var705;
                            if (var703 > var705) {
                                var693 = var198;
                                var694 = var187;
                                var695 = var218;
                                var696 = var207;
                            }
                            if (var695 < var693) {
                                var707 = var693;
                                var693 = var695;
                                var695 = var707;
                                var708 = var694;
                                var694 = var696;
                                var696 = var708;
                            }
                            var709 = var695 - var693;
                            var710 = var696 - var694;
                            var714 = Math.floor((var696 - var694 < 0 ? -var710 : var710));
                            var718 = Math.floor(var709 / 2.0);
                            var719 = var694;
                            var720 = (var694 < var696 ? 1 : -1);
                            var721 = true;
                            if (var706) {
                                var724 = var695 + 1;
                                for (var725 in var693...var724) {
                                    var726 = var72(var719, var725);
                                    if (!var726) {
                                        var721 = false;
                                        break;
                                    }
                                    var728 = var718 - var714;
                                    var718 = var728;
                                    if (var728 < 0) {
                                        var719 += var720;
                                        var718 += var709;
                                    }
                                }
                            } else {
                                var734 = var695 + 1;
                                for (var735 in var693...var734) {
                                    var736 = var72(var735, var719);
                                    if (!var736) {
                                        var721 = false;
                                        break;
                                    }
                                    var738 = var718 - var714;
                                    var718 = var738;
                                    if (var738 < 0) {
                                        var719 += var720;
                                        var718 += var709;
                                    }
                                }
                            }
                            var180 = var721;
                        } else {
                            var180 = false;
                        }
                    }
                }
                if (var180) {
                    if (item6 == null) {
                        var743 = 99999.0;
                    } else {
                        if (item6 == null) {
                            var745 = 99999.0;
                        } else {
                            ownerCx3 = owner.cx;
                            ownerCx4 = owner.cx;
                            ownerXr2 = owner.xr;
                            var750 = ownerCx4 + owner.xr;
                            cx6 = item6.cx;
                            cx7 = item6.cx;
                            xr3 = item6.xr;
                            var755 = var750 - (cx7 + item6.xr);
                            ownerCy3 = owner.cy;
                            ownerCy4 = owner.cy;
                            ownerYr2 = owner.yr;
                            var759 = ownerCy4 + owner.yr;
                            ownerHei = owner.hei;
                            var761 = var759 - 0.020833333333333332 * owner.hei;
                            cy6 = item6.cy;
                            cy7 = item6.cy;
                            yr3 = item6.yr;
                            var765 = cy7 + item6.yr;
                            hei2 = item6.hei;
                            var767 = var765 - 0.020833333333333332 * item6.hei;
                            var745 = var755 * var755 + (var761 - var767) * (var761 - var767);
                        }
                        var743 = Math.sqrt(var745);
                    }
                    if (this.item == null) {
                        var75 = null;
                    } else {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item7.kind;
                            switch (kind2) {
                                case Weapon(enumParam1069):
                                    var80 = enumParam1069;
                                case Active(enumParam1070):
                                    var80 = enumParam1070;
                                case Talisman(enumParam1071):
                                    var80 = enumParam1071;
                                case BagItem(enumParam1072):
                                    var80 = enumParam1072;
                                case __D_Passive:
                                    var80 = null;
                                case Consumable(enumParam1073):
                                    var80 = enumParam1073;
                                case PreciousLoot(enumParam1074):
                                    var80 = enumParam1074;
                                case Meta(enumParam1075):
                                    var80 = enumParam1075;
                                case Perk(enumParam1076):
                                    var80 = enumParam1076;
                                case Skin(enumParam1077):
                                    var80 = enumParam1077;
                                case Head(enumParam1078):
                                    var80 = enumParam1078;
                                case Aspect(enumParam1079):
                                    var80 = enumParam1079;
                                case BossRushStatueUnlock(enumParam1080):
                                    var80 = enumParam1080;
                            }
                            byId2 = dataItem.byId;
                            item7._itemData = dataItem.byId.get(var80);
                        }
                        var75 = item7._itemData;
                    }
                    props2 = var75.props;
                    var793 = var743 <= cast(var75.props.distance, Float) * 1.5;
                } else {
                    var793 = false;
                }
                var795 = !var793;
            } else {
                var795 = false;
            }
            if (var795) {
                dhAll6 = cast dh.all;
                dh.all[var136].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var805 in 0...dhElementsCount3) {
            dhAll7 = cast dh.all;
            if (!dh.all[var805].out) {
                dhAll8 = cast dh.all;
                var814 = dh.all[var805];
                score2 = var814.score;
                dhAll9 = cast dh.all;
                var84 = dh.all[var805];
                item8 = var84.item;
                item9 = var84.item;
                if (item9 == null) {
                    var825 = 99999.0;
                } else {
                    if (item9 == null) {
                        var827 = 99999.0;
                    } else {
                        ownerCx5 = owner.cx;
                        ownerCx6 = owner.cx;
                        ownerXr3 = owner.xr;
                        var832 = ownerCx6 + owner.xr;
                        cx8 = item9.cx;
                        cx9 = item9.cx;
                        xr4 = item9.xr;
                        var837 = var832 - (cx9 + item9.xr);
                        ownerCy5 = owner.cy;
                        ownerCy6 = owner.cy;
                        ownerYr3 = owner.yr;
                        var841 = ownerCy6 + owner.yr;
                        ownerHei3 = owner.hei;
                        var844 = var841 - 0.020833333333333332 * owner.hei;
                        cy8 = item9.cy;
                        cy9 = item9.cy;
                        yr4 = item9.yr;
                        var848 = cy9 + item9.yr;
                        hei3 = item9.hei;
                        var850 = var848 - 0.020833333333333332 * item9.hei;
                        var827 = var837 * var837 + (var844 - var850) * (var844 - var850);
                    }
                    var825 = Math.sqrt(var827);
                }
                var814.score = score2 + -var825;
            }
        }
        this.target = dh.getBest();
        this.ok = false;
        if (this.target == null) {
            owner.popError(GetText.inlineL113(Lang.t, "Aucune cible", null), null);
        } else {
            if (this.item == null) {
                var868 = null;
            } else {
                item10 = this.item;
                if (item10._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item10.kind;
                    switch (kind3) {
                        case Weapon(enumParam1081):
                            var80 = enumParam1081;
                        case Active(enumParam1082):
                            var80 = enumParam1082;
                        case Talisman(enumParam1083):
                            var80 = enumParam1083;
                        case BagItem(enumParam1084):
                            var80 = enumParam1084;
                        case __D_Passive:
                            var80 = null;
                        case Consumable(enumParam1085):
                            var80 = enumParam1085;
                        case PreciousLoot(enumParam1086):
                            var80 = enumParam1086;
                        case Meta(enumParam1087):
                            var80 = enumParam1087;
                        case Perk(enumParam1088):
                            var80 = enumParam1088;
                        case Skin(enumParam1089):
                            var80 = enumParam1089;
                        case Head(enumParam1090):
                            var80 = enumParam1090;
                        case Aspect(enumParam1091):
                            var80 = enumParam1091;
                        case BossRushStatueUnlock(enumParam1092):
                            var80 = enumParam1092;
                    }
                    item10._itemData = dataItem2.byId.get(var80);
                }
                var868 = item10._itemData;
            }
            var ct: Null<Float> = var868.props.castTime;
            var play2: AnimManager = owner.spr.get_anim().play("idleCastA", null, null);
            var var905: Float = (owner.spr.lib.groups.get("idleCastA") : LibGroup).anim.length / 30.0 / cast(ct, Float);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var905;
            }
            play2.play("castA", 1, true);
            play2.loop(null);
            var cd2: tool.Cooldown = this.cd;
            var var931: Float = Math.ffloor(cast(ct, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
            if (get2 != null && var931 < get2.frames && false) {
            } else {
                if (var931 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var931;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(134217728, var931);
                        cd2.fastCheck.set(134217728, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            if (this.item == null) {
                var101 = null;
            } else {
                item11 = this.item;
                if (item11._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item11.kind;
                    switch (kind4) {
                        case Weapon(enumParam1093):
                            var80 = enumParam1093;
                        case Active(enumParam1094):
                            var80 = enumParam1094;
                        case Talisman(enumParam1095):
                            var80 = enumParam1095;
                        case BagItem(enumParam1096):
                            var80 = enumParam1096;
                        case __D_Passive:
                            var80 = null;
                        case Consumable(enumParam1097):
                            var80 = enumParam1097;
                        case PreciousLoot(enumParam1098):
                            var80 = enumParam1098;
                        case Meta(enumParam1099):
                            var80 = enumParam1099;
                        case Perk(enumParam1100):
                            var80 = enumParam1100;
                        case Skin(enumParam1101):
                            var80 = enumParam1101;
                        case Head(enumParam1102):
                            var80 = enumParam1102;
                        case Aspect(enumParam1103):
                            var80 = enumParam1103;
                        case BossRushStatueUnlock(enumParam1104):
                            var80 = enumParam1104;
                    }
                    item11._itemData = dataItem3.byId.get(var80);
                }
                var101 = item11._itemData;
            }
            super.setDurationS(cast(ct, Float) + cast(var101.props.duration, Float));
            if (this.isTooFar()) {
                super.setDurationS(cast(ct, Float) + 0.15);
                owner.popError(GetText.inlineL113(Lang.t, "Trop loin!", null), 8885980);
            } else {
                lifeRatio = this.target.getLifeRatio();
                if (this.item == null) {
                    var102 = null;
                } else {
                    item12 = this.item;
                    if (item12._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = item12.kind;
                        switch (kind5) {
                            case Weapon(enumParam1105):
                                var80 = enumParam1105;
                            case Active(enumParam1106):
                                var80 = enumParam1106;
                            case Talisman(enumParam1107):
                                var80 = enumParam1107;
                            case BagItem(enumParam1108):
                                var80 = enumParam1108;
                            case __D_Passive:
                                var80 = null;
                            case Consumable(enumParam1109):
                                var80 = enumParam1109;
                            case PreciousLoot(enumParam1110):
                                var80 = enumParam1110;
                            case Meta(enumParam1111):
                                var80 = enumParam1111;
                            case Perk(enumParam1112):
                                var80 = enumParam1112;
                            case Skin(enumParam1113):
                                var80 = enumParam1113;
                            case Head(enumParam1114):
                                var80 = enumParam1114;
                            case Aspect(enumParam1115):
                                var80 = enumParam1115;
                            case BossRushStatueUnlock(enumParam1116):
                                var80 = enumParam1116;
                        }
                        item12._itemData = dataItem4.byId.get(var80);
                    }
                    var102 = item12._itemData;
                }
                if (cast(var102.props.prct, Float) < lifeRatio) {
                    super.setDurationS(cast(ct, Float) + 0.15);
                    this.target.popError(GetText.inlineL113(Lang.t, "Trop de vie!", null), 16764994);
                } else {
                    this.target.setAffectS(8, 0.6);
                    this.ok = true;
                }
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
            if (get3 == null) {
                var1039 = 0.0;
            } else {
                var1039 = get3.frames;
            }
            owner2.lockControlsS(var1039 / this.cd.baseFps + 0.06);
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_extractor.wav", hxd.res.Sound) : hxd.res.Sound), (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.8, null, null);
        }
    }

    public override function onDurationEnd(): Void {
        var user2: User;
        var target2: en.Mob;
        var k: String;
        super.onDurationEnd();
        if (this.ok && this.target != null) {
            if (this.target.forcedBlueprint == null) {
                user2 = pr.Game.ME.user;
                target2 = this.target;
                if (target2._infos == null) {
                    target2._infos = Data.mob.byId.get(target2.type);
                }
                k = user2.getPokebombBlueprintFor(target2._infos.id, (cast this.owner : en.Hero).blueprints);
            } else {
                k = this.target.forcedBlueprint;
            }
            if (k != null) {
                (new en.loot.Blueprint(this.owner._level, this.target.cx, this.target.cy, k)).init();
                this.owner._level.game.log.text(GetText.inlineL113(Lang.t, "Nouveau schéma découvert", null), 16772224, null, null);
                for (m in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    m.refreshIcons();
                }
            } else {
                this.owner._level.game.log.text(GetText.inlineL113(Lang.t, "Aucun nouveau schéma", null), 16772224, null, null);
            }
            this.target.removeAllAffects(60);
            this.target.kill();
            this.removeItem();
        }
    }

    public function removeItem(): Void {
        (cast this.owner : en.Hero).inventory.remove(this.item);
        HUD.ME.initItems((cast this.owner : en.Hero));
        (cast this.owner : en.Hero).computeTiers();
    }

    public override function onEnd(): Void {
        super.onEnd();
        this.owner.spr.get_anim().stopWithStateAnims();
    }

    public function isTooFar(): Bool {
        var var3: Float;
        var var24: Float;
        var var30: Float;
        var var43: Float;
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: String;
        var owner2: Entity = this.owner;
        var target2: en.Mob = this.target;
        if (target2 == null) {
            var3 = 99999.0;
        } else {
            if (target2 == null) {
                var24 = 99999.0;
            } else {
                var30 = owner2.cx + owner2.xr - (target2.cx + target2.xr);
                var43 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (target2.cy + target2.yr - 0.020833333333333332 * target2.hei);
                var24 = var30 * var30 + var43 * var43;
            }
            var3 = Math.sqrt(var24);
        }
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam65):
                        var18 = enumParam65;
                    case Active(enumParam66):
                        var18 = enumParam66;
                    case Talisman(enumParam67):
                        var18 = enumParam67;
                    case BagItem(enumParam68):
                        var18 = enumParam68;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam69):
                        var18 = enumParam69;
                    case PreciousLoot(enumParam70):
                        var18 = enumParam70;
                    case Meta(enumParam71):
                        var18 = enumParam71;
                    case Perk(enumParam72):
                        var18 = enumParam72;
                    case Skin(enumParam73):
                        var18 = enumParam73;
                    case Head(enumParam74):
                        var18 = enumParam74;
                    case Aspect(enumParam75):
                        var18 = enumParam75;
                    case BossRushStatueUnlock(enumParam76):
                        var18 = enumParam76;
                }
                item3._itemData = dataItem.byId.get(var18);
            }
            var13 = item3._itemData;
        }
        return var3 > cast(var13.props.distance, Float);
    }

    public override function fixedUpdate(): Void {
        var var65: Bool;
        var var104: Bool;
        var var28: Bool;
        var var124: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var142: Bool;
        var var40: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var23: String;
        var target5: en.Mob;
        var target6: en.Mob;
        var fx2: Fx;
        var var250: Float;
        var var258: Float;
        super.fixedUpdate();
        if (this.target == null) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        if (this.target != null) {
            var target7: en.Mob = this.target;
            var65 = !(target7.life > 0 && !target7.destroyed);
        } else {
            var65 = false;
        }
        if (var65) {
            this.owner.popError(GetText.inlineL113(Lang.t, "Échec", null), null);
            this.removeItem();
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        if (this.owner.isUnconscious()) {
            this.owner.popError(GetText.inlineL113(Lang.t, "Interruption", null), null);
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        this.owner.lookAt(this.target);
        if (!this.cd.fastCheck.exists(134217728)) {
            var anim: AnimManager = this.owner.spr.get_anim();
            var104 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "castA");
        } else {
            var104 = false;
        }
        if (var104) {
            this.owner.spr.get_anim().play("castA", null, null).loop(null);
        }
        if (!this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var var118: Float = 0.12 * this.cd.baseFps;
            if (cd2.fastCheck.exists(423624704)) {
                var28 = true;
            } else {
                var124 = Math.ffloor(var118 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 != null && var124 < get2.frames && false) {
                } else {
                    if (var124 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var124;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(423624704, var124);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var28 = false;
            }
            var142 = !var28;
        } else {
            var142 = false;
        }
        if (var142) {
            var shootX: Float = this.owner.get_shootX();
            var shootY: Float = this.owner.get_shootY();
            var target8: en.Mob = this.target;
            var var154: Float = (target8.cx + target8.xr) * 24.0;
            var target2: en.Mob = this.target;
            var var162: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var d: Float = Math.sqrt((shootX - var154) * (shootX - var154) + (shootY - var162) * (shootY - var162));
            if (this.isTooFar()) {
                if (this.item == null) {
                    var40 = null;
                } else {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam280):
                                var23 = enumParam280;
                            case Active(enumParam281):
                                var23 = enumParam281;
                            case Talisman(enumParam282):
                                var23 = enumParam282;
                            case BagItem(enumParam283):
                                var23 = enumParam283;
                            case __D_Passive:
                                var23 = null;
                            case Consumable(enumParam284):
                                var23 = enumParam284;
                            case PreciousLoot(enumParam285):
                                var23 = enumParam285;
                            case Meta(enumParam286):
                                var23 = enumParam286;
                            case Perk(enumParam287):
                                var23 = enumParam287;
                            case Skin(enumParam288):
                                var23 = enumParam288;
                            case Head(enumParam289):
                                var23 = enumParam289;
                            case Aspect(enumParam290):
                                var23 = enumParam290;
                            case BossRushStatueUnlock(enumParam291):
                                var23 = enumParam291;
                        }
                        item3._itemData = dataItem.byId.get(var23);
                    }
                    var40 = item3._itemData;
                }
                d = (cast(var40.props.distance, Float) - 1.5) * 24.0;
            } else {
                if (!this.ok) {
                    d -= 36.0;
                }
            }
            var target3: en.Mob = this.target;
            var var207: Float = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5 - this.owner.get_shootY();
            var target4: en.Mob = this.target;
            var a: Float = Math.atan2(var207, (target4.cx + target4.xr) * 24.0 - this.owner.get_shootX());
            var c: Int = (this.ok ? 8443688 : 14182761);
            this.owner._level.fx.lightningBolt(this.owner.get_shootX(), this.owner.get_shootY(), this.owner.get_shootX() + Math.cos(a) * d, this.owner.get_shootY() + Math.sin(a) * d, Math.random() * 3.0 * (Std.random(2) * 2 - 1), c, c, 0.8, true, false);
            if (this.ok) {
                target5 = this.target;
                target6 = this.target;
                fx2 = this.owner._level.fx;
                if (target5.spr != null) {
                    var250 = target5.spr.x;
                } else {
                    var250 = (target5.cx + target5.xr) * 24.0;
                }
                if (target6.spr != null) {
                    var258 = target6.spr.y;
                } else {
                    var258 = (target6.cy + target6.yr) * 24.0;
                }
                fx2.pokeCharge(var250, var258 - this.target.hei * 0.5, 48.0, 1.0 - this.cd._getRatio(241172480), 9684253, 14784512);
            }
        }
    }

    public override function getCLID(): Int {
        return pow.Pokecharge.__clid;
    }
}
