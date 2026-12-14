// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class BackBlink extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.BackBlink);

    public var color: Int;

    public function new(o: Entity, i: tool.InventItem) {
        var e: en.Mob;
        var owner3: Entity;
        var var18: Float;
        var var131: Float;
        var cx4: Int;
        var cx2: Float;
        var xr2: Float;
        var var133: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var137: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var141: Float;
        var hei2: Float;
        var var143: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var147: Float;
        var eHei: Float;
        var var149: Float;
        var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var32: String = "";
        var byId2: haxe.ds.StringMap<Dynamic>;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var20: Float;
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var183: tool.DecisionHelper.DecisionElement;
        var item5: Dynamic;
        var item3: en.Mob;
        var owner4: Entity;
        var map2: LevelMap;
        var cx3: Int;
        var dir2: Int;
        var radius2: Float;
        var var43: Int;
        var var194: Int;
        var cy4: Int;
        var wid2: Int;
        var var208: Bool;
        var owner5: Entity;
        var is2: Bool;
        var var54: Bool;
        var var45: LevelMap;
        var cx5: Int;
        var cy5: Int;
        var wid3: Int;
        var cx6: Int;
        var var233: Int;
        var cy6: Int;
        var var243: Bool;
        var cx7: Int;
        var cx8: Float;
        var xr3: Float;
        var var252: Int;
        var cy7: Int;
        var cy8: Float;
        var var256: Float;
        var var260: Int;
        var cx9: Int;
        var xr4: Float;
        var var265: Int;
        var cy9: Int;
        var cy10: Float;
        var yr3: Float;
        var var271: Float;
        var hei4: Float;
        var var278: Int;
        var var279: Int;
        var var61: Int;
        var var62: Int;
        var var63: Int;
        var var281: LevelMap;
        var wid4: Int;
        var var300: Bool;
        var wid6: Int;
        var var56: LevelMap;
        var var319: Array<Int>;
        var var320: Int;
        var var322: Int;
        var var324: Int;
        var var69: Bool;
        var var367: LevelMap;
        var var369: Int;
        var wid7: Int;
        var var372: Int;
        var var71: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var72: SpotFlags;
        var var380: Int;
        var var386: LevelMap;
        var wid8: Int;
        var var408: Bool;
        var wid9: Int;
        var var67: LevelMap;
        var var427: Array<Int>;
        var var428: Int;
        var var430: Int;
        var var432: Int;
        var var73: Bool;
        var var477: LevelMap;
        var var479: Int;
        var wid10: Int;
        var var482: Int;
        var var74: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var487: SpotFlags;
        var var491: Int;
        var var496: Bool;
        var var499: Int;
        var var500: Int;
        var var502: Int;
        var var504: Int;
        var var505: Bool;
        var var506: Int;
        var var507: Int;
        var var508: Int;
        var var509: Int;
        var var511: Int;
        var var515: Int;
        var var78: Int;
        var var79: Int;
        var var516: Bool;
        var var81: Int;
        var var519: LevelMap;
        var wid5: Int;
        var var538: Bool;
        var wid11: Int;
        var var552: LevelMap;
        var var558: Array<Int>;
        var var559: Int;
        var var561: Int;
        var var563: Int;
        var var87: Bool;
        var var606: LevelMap;
        var var608: Int;
        var wid12: Int;
        var var611: Int;
        var var89: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var616: SpotFlags;
        var var620: Int;
        var var626: Int;
        var var632: Int;
        var var635: LevelMap;
        var wid13: Int;
        var var657: Bool;
        var wid14: Int;
        var var671: LevelMap;
        var var677: Array<Int>;
        var var678: Int;
        var var680: Int;
        var var682: Int;
        var var726: Bool;
        var var728: LevelMap;
        var var730: Int;
        var wid15: Int;
        var var733: Int;
        var var736: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var739: SpotFlags;
        var var743: Int;
        var var749: Int;
        var var753: Int;
        var var754: Int;
        var var755: Int;
        var var756: Int;
        var var90: ((Int, Int) -> Bool);
        var var760: Int;
        var var761: Int;
        var var763: Int;
        var var765: Int;
        var var766: Bool;
        var var767: Int;
        var var768: Int;
        var var769: Int;
        var var770: Int;
        var var774: Int;
        var var778: Int;
        var var779: Int;
        var var780: Int;
        var var781: Bool;
        var var784: Int;
        var var786: Bool;
        var var788: Int;
        var var794: Int;
        var var796: Bool;
        var var798: Int;
        var var803: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var823: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var item7: en.Mob;
        var owner6: Entity;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var var831: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dir3: Int;
        var var836: Int;
        var cx10: Int;
        var cx11: Float;
        var var839: Float;
        var cx12: Int;
        var xr5: Float;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var857: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var item9: en.Mob;
        var owner7: Entity;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var865: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var dir4: Int;
        var var870: Int;
        var cx13: Int;
        var cx14: Float;
        var var873: Float;
        var cx15: Int;
        var xr6: Float;
        var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
        var var891: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
        var var91: tool.DecisionHelper.DecisionElement;
        var item10: Dynamic;
        var var902: Float;
        var dhAll13: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll14: Array<tool.DecisionHelper.DecisionElement>;
        var var916: tool.DecisionHelper.DecisionElement;
        var score5: Float;
        var dhAll15: Array<tool.DecisionHelper.DecisionElement>;
        var var922: tool.DecisionHelper.DecisionElement;
        var item11: Dynamic;
        var dhAll16: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll17: Array<tool.DecisionHelper.DecisionElement>;
        var var941: tool.DecisionHelper.DecisionElement;
        var score6: Float;
        var dhAll18: Array<tool.DecisionHelper.DecisionElement>;
        var var947: tool.DecisionHelper.DecisionElement;
        var item12: Dynamic;
        var item13: en.Mob;
        var owner8: Entity;
        var var953: Float;
        var cx16: Int;
        var cx17: Float;
        var xr7: Float;
        var var959: Float;
        var cx18: Int;
        var cx19: Float;
        var xr8: Float;
        var var964: Float;
        var cy11: Int;
        var cy12: Float;
        var yr4: Float;
        var var968: Float;
        var hei5: Float;
        var var971: Float;
        var cy13: Int;
        var cy14: Float;
        var yr5: Float;
        var var975: Float;
        var hei3: Float;
        var var977: Float;
        var var1040: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item14: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var1082: Int;
        var other: tool.Team.TeamIterator;
        var var1103: tool.Team;
        var other1: Entity;
        var var1108: Float;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var1113: Float;
        var other1Cx: Int;
        var other1Cx2: Float;
        var other1Xr: Float;
        var var1118: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var1122: Float;
        var eHei2: Float;
        var var1125: Float;
        var other1Cy: Int;
        var other1Cy2: Float;
        var other1Yr: Float;
        var var1129: Float;
        var other1Hei: Float;
        var var1132: Float;
        var var1138: Bool;
        var var1192: Bool;
        var var1197: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var owner14: Entity;
        var owner15: Entity;
        var cdInst2: tool.Cooldown.CdInst;
        this.color = 8859647;
        super(o, i);
        var all: Array<en.Mob> = ([] : Array<en.Mob>);
        var e: en.Mob = null;
        for (e_it in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e = e_it;
            owner3 = this.owner;
            if (e == null) {
                var18 = 99999.0;
            } else {
                if (e == null) {
                    var131 = 99999.0;
                } else {
                    cx4 = owner3.cx;
                    cx2 = owner3.cx;
                    xr2 = owner3.xr;
                    var133 = cx2 + owner3.xr;
                    eCx = e.cx;
                    eCx2 = e.cx;
                    eXr = e.xr;
                    var137 = var133 - (eCx2 + e.xr);
                    cy2 = owner3.cy;
                    cy3 = owner3.cy;
                    yr2 = owner3.yr;
                    var141 = cy3 + owner3.yr;
                    hei2 = owner3.hei;
                    var143 = var141 - 0.020833333333333332 * owner3.hei;
                    eCy = e.cy;
                    eCy2 = e.cy;
                    eYr = e.yr;
                    var147 = eCy2 + e.yr;
                    eHei = e.hei;
                    var149 = var147 - 0.020833333333333332 * e.hei;
                    var131 = var137 * var137 + (var143 - var149) * (var143 - var149);
                }
                var18 = Math.sqrt(var131);
            }
            if (this.item == null) {
                var27 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item4.kind;
                    switch (kind2) {
                        case Weapon(enumParam1296):
                            var32 = enumParam1296;
                        case Active(enumParam1297):
                            var32 = enumParam1297;
                        case Talisman(enumParam1298):
                            var32 = enumParam1298;
                        case BagItem(enumParam1299):
                            var32 = enumParam1299;
                        case __D_Passive:
                            var32 = null;
                        case Consumable(enumParam1300):
                            var32 = enumParam1300;
                        case PreciousLoot(enumParam1301):
                            var32 = enumParam1301;
                        case Meta(enumParam1302):
                            var32 = enumParam1302;
                        case Perk(enumParam1303):
                            var32 = enumParam1303;
                        case Skin(enumParam1304):
                            var32 = enumParam1304;
                        case Head(enumParam1305):
                            var32 = enumParam1305;
                        case Aspect(enumParam1306):
                            var32 = enumParam1306;
                        case BossRushStatueUnlock(enumParam1307):
                            var32 = enumParam1307;
                    }
                    byId2 = dataItem.byId;
                    item4._itemData = dataItem.byId.get(var32);
                }
                var27 = item4._itemData;
            }
            props2 = var27.props;
            var20 = cast(var27.props.distance, Float);
            if (var20 >= var18 && e._targetable && this.owner.isOpponent(e) && e.canBeDetected()) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast all : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var176 in 0...dhElementsCount) {
            dhAll = cast dh.all;
            if (!dh.all[var176].out) {
                dhAll2 = cast dh.all;
                var183 = dh.all[var176];
                item5 = var183.item;
                item3 = var183.item;
                owner4 = this.owner;
                map2 = this.owner._level.map;
                cx3 = item3.cx;
                dir2 = item3.dir;
                radius2 = item3.radius;
                var43 = Math.floor(item3.radius / 24.0);
                var194 = cx3 - dir2 * var43;
                cy4 = item3.cy;
                if (var194 >= 0 && var194 < map2.wid && cy4 >= 0 && cy4 < map2.hei) {
                    wid2 = map2.wid;
                    var208 = map2.collisions[var194 + cy4 * map2.wid] & 1 != 0;
                } else {
                    var208 = true;
                }
                if (!var208) {
                    owner5 = this.owner;
                    is2 = Std.is(item3, en.inter.Door);
                    if (!is2 && !Std.is(item3, en.active.EtheralDoorSocle)) {
                        var54 = false;
                    } else {
                        if (owner5._level == null) {
                            var45 = null;
                        } else {
                            var45 = owner5._level.map;
                        }
                        cx5 = item3.cx;
                        cy5 = item3.cy;
                        if (cx5 >= 0 && cx5 < var45.wid && cy5 >= 0 && cy5 < var45.hei) {
                            wid3 = var45.wid;
                            var54 = var45.collisions[cx5 + cy5 * var45.wid] & 1 != 0;
                        } else {
                            var54 = true;
                        }
                    }
                    if (var54) {
                        cx6 = item3.cx;
                        var233 = item3.cx - 1;
                        cy6 = item3.cy;
                        var243 = owner5.sightCheckCase(var233, item3.cy, false, null) || owner5.sightCheckCase(item3.cx + 1, item3.cy, false, null);
                    } else {
                        cx7 = owner5.cx;
                        cx8 = owner5.cx;
                        xr3 = owner5.xr;
                        var252 = Std.int((cx8 + owner5.xr) * 24.0 / 24.0);
                        cy7 = owner5.cy;
                        cy8 = owner5.cy;
                        var20 = owner5.yr;
                        var256 = (cy8 + var20) * 24.0;
                        var20 = owner5.hei;
                        var20 = owner5.hei * 0.5;
                        var260 = Std.int((var256 - var20) / 24.0);
                        cx9 = item3.cx;
                        var20 = item3.cx;
                        xr4 = item3.xr;
                        var20 += item3.xr;
                        var20 *= 24.0;
                        var20 /= 24.0;
                        var265 = Std.int(var20);
                        cy9 = item3.cy;
                        cy10 = item3.cy;
                        yr3 = item3.yr;
                        var271 = (cy10 + item3.yr) * 24.0;
                        hei4 = item3.hei;
                        var278 = Std.int((var271 - item3.hei * 0.5) / 24.0);
                        if (null != null) {
                            var279 = var252;
                            var61 = var260;
                            var62 = var265;
                            var63 = var278;
                            if (owner5._level == null) {
                                var281 = null;
                            } else {
                                var281 = owner5._level.map;
                            }
                            if (var252 >= 0 && var252 < var281.wid && var260 >= 0 && var260 < var281.hei) {
                                if (var252 >= 0 && var252 < var281.wid && var260 >= 0 && var260 < var281.hei) {
                                    wid4 = var281.wid;
                                    var300 = var281.collisions[var252 + var260 * var281.wid] & 1 != 0;
                                } else {
                                    var300 = true;
                                }
                                if (var300) {
                                    wid6 = var281.wid;
                                    if (var281.collisions[var252 + var260 * var281.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner5._level == null) {
                                                var56 = null;
                                            } else {
                                                var56 = owner5._level.map;
                                            }
                                            if (var252 >= 0 && var252 < var56.wid && var260 >= 0 && var260 < var56.hei) {
                                                var319 = var56.collisions;
                                                var320 = var56.wid;
                                                var322 = var252 + var260 * var320;
                                                var324 = var319[var322];
                                                if (var324 & 8 != 0) {
                                                    if (var252 < 0 || var252 >= var56.wid || var260 + 1 < 0 || var260 + 1 >= var56.hei || var56.collisions[var252 + (var260 + 1) * var56.wid] & 1 != 0) {
                                                        var69 = var252 >= 0 && var252 < var56.wid && var260 - 1 >= 0 && var260 - 1 < var56.hei && var56.collisions[var252 + (var260 - 1) * var56.wid] & 512 != 0;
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
                                    if (owner5._level == null) {
                                        var56 = null;
                                    } else {
                                        var56 = owner5._level.map;
                                    }
                                    if (var252 >= 0 && var252 < var56.wid && var260 >= 0 && var260 < var56.hei) {
                                        var319 = var56.collisions;
                                        var320 = var56.wid;
                                        var322 = var252 + var260 * var320;
                                        var324 = var319[var322];
                                        if (var324 & 8 != 0) {
                                            if (var252 < 0 || var252 >= var56.wid || var260 + 1 < 0 || var260 + 1 >= var56.hei || var56.collisions[var252 + (var260 + 1) * var56.wid] & 1 != 0) {
                                                var69 = var252 >= 0 && var252 < var56.wid && var260 - 1 >= 0 && var260 - 1 < var56.hei && var56.collisions[var252 + (var260 - 1) * var56.wid] & 512 != 0;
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
                                if (owner5._level == null) {
                                    var367 = null;
                                } else {
                                    var367 = owner5._level.map;
                                }
                                var369 = cast(null, Int);
                                wid7 = var367.wid;
                                var372 = var252 + var260 * var367.wid;
                                if (var372 >= var367.fastSpots.length) {
                                    var71 = false;
                                } else {
                                    fastSpots2 = cast var367.fastSpots;
                                    var72 = var367.fastSpots[var372];
                                    if (var72 != null) {
                                        if (var369 > 31) {
                                            var380 = var72.high;
                                        } else {
                                            var380 = var72.low;
                                        }
                                        var71 = var380 & 1 << var369 != 0;
                                    } else {
                                        var71 = false;
                                    }
                                }
                            } else {
                                var71 = true;
                            }
                            if (var71) {
                                if (owner5._level == null) {
                                    var386 = null;
                                } else {
                                    var386 = owner5._level.map;
                                }
                                if (var265 >= 0 && var265 < var386.wid && var278 >= 0 && var278 < var386.hei) {
                                    if (var265 >= 0 && var265 < var386.wid && var278 >= 0 && var278 < var386.hei) {
                                        wid8 = var386.wid;
                                        var408 = var386.collisions[var265 + var278 * var386.wid] & 1 != 0;
                                    } else {
                                        var408 = true;
                                    }
                                    if (var408) {
                                        wid9 = var386.wid;
                                        if (var386.collisions[var265 + var278 * var386.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var67 = null;
                                                } else {
                                                    var67 = owner5._level.map;
                                                }
                                                if (var265 >= 0 && var265 < var67.wid && var278 >= 0 && var278 < var67.hei) {
                                                    var427 = var67.collisions;
                                                    var428 = var67.wid;
                                                    var430 = var265 + var278 * var428;
                                                    var432 = var427[var430];
                                                    if (var432 & 8 != 0) {
                                                        if (var265 < 0 || var265 >= var67.wid || var278 + 1 < 0 || var278 + 1 >= var67.hei || var67.collisions[var265 + (var278 + 1) * var67.wid] & 1 != 0) {
                                                            var73 = var265 >= 0 && var265 < var67.wid && var278 - 1 >= 0 && var278 - 1 < var67.hei && var67.collisions[var265 + (var278 - 1) * var67.wid] & 512 != 0;
                                                        } else {
                                                            var73 = true;
                                                        }
                                                    } else {
                                                        var73 = false;
                                                    }
                                                } else {
                                                    var73 = false;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = true;
                                        }
                                    } else {
                                        var73 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner5._level == null) {
                                            var67 = null;
                                        } else {
                                            var67 = owner5._level.map;
                                        }
                                        if (var265 >= 0 && var265 < var67.wid && var278 >= 0 && var278 < var67.hei) {
                                            var427 = var67.collisions;
                                            var428 = var67.wid;
                                            var430 = var265 + var278 * var428;
                                            var432 = var427[var430];
                                            if (var432 & 8 != 0) {
                                                if (var265 < 0 || var265 >= var67.wid || var278 + 1 < 0 || var278 + 1 >= var67.hei || var67.collisions[var265 + (var278 + 1) * var67.wid] & 1 != 0) {
                                                    var73 = var265 >= 0 && var265 < var67.wid && var278 - 1 >= 0 && var278 - 1 < var67.hei && var67.collisions[var265 + (var278 - 1) * var67.wid] & 512 != 0;
                                                } else {
                                                    var73 = true;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = false;
                                        }
                                    } else {
                                        var73 = false;
                                    }
                                }
                                if (!var73) {
                                    if (owner5._level == null) {
                                        var477 = null;
                                    } else {
                                        var477 = owner5._level.map;
                                    }
                                    var479 = cast(null, Int);
                                    wid10 = var477.wid;
                                    var482 = var265 + var278 * var477.wid;
                                    if (var482 >= var477.fastSpots.length) {
                                        var74 = false;
                                    } else {
                                        fastSpots3 = cast var477.fastSpots;
                                        var487 = var477.fastSpots[var482];
                                        if (var487 != null) {
                                            if (var479 > 31) {
                                                var491 = var487.high;
                                            } else {
                                                var491 = var487.low;
                                            }
                                            var74 = var491 & 1 << var479 != 0;
                                        } else {
                                            var74 = false;
                                        }
                                    }
                                } else {
                                    var74 = true;
                                }
                                var496 = !var74;
                            } else {
                                var496 = true;
                            }
                            if (var496) {
                                var243 = false;
                            } else {
                                var499 = var278 - var260;
                                var500 = var265 - var252;
                                var502 = (var499 < 0 ? -var499 : var499);
                                var504 = (var500 < 0 ? -var500 : var500);
                                var505 = var502 > var504;
                                if (var502 > var504) {
                                    var279 = var260;
                                    var61 = var252;
                                    var62 = var278;
                                    var63 = var265;
                                }
                                if (var62 < var279) {
                                    var506 = var279;
                                    var279 = var62;
                                    var62 = var506;
                                    var507 = var61;
                                    var61 = var63;
                                    var63 = var507;
                                }
                                var508 = var62 - var279;
                                var509 = var63 - var61;
                                var511 = Math.floor((var63 - var61 < 0 ? -var509 : var509));
                                var515 = Math.floor(var508 / 2.0);
                                var78 = var61;
                                var79 = (var61 < var63 ? 1 : -1);
                                var516 = true;
                                if (var505) {
                                    var81 = var62 + 1;
                                    for (var517 in var279...var81) {
                                        if (owner5._level == null) {
                                            var519 = null;
                                        } else {
                                            var519 = owner5._level.map;
                                        }
                                        if (var78 >= 0 && var78 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                                            if (var78 >= 0 && var78 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                                                wid5 = var519.wid;
                                                var538 = var519.collisions[var78 + var517 * var519.wid] & 1 != 0;
                                            } else {
                                                var538 = true;
                                            }
                                            if (var538) {
                                                wid11 = var519.wid;
                                                if (var519.collisions[var78 + var517 * var519.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner5._level == null) {
                                                            var552 = null;
                                                        } else {
                                                            var552 = owner5._level.map;
                                                        }
                                                        if (var78 >= 0 && var78 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                                            var558 = var552.collisions;
                                                            var559 = var552.wid;
                                                            var561 = var78 + var517 * var559;
                                                            var563 = var558[var561];
                                                            if (var563 & 8 != 0) {
                                                                if (var78 < 0 || var78 >= var552.wid || var517 + 1 < 0 || var517 + 1 >= var552.hei || var552.collisions[var78 + (var517 + 1) * var552.wid] & 1 != 0) {
                                                                    var87 = var78 >= 0 && var78 < var552.wid && var517 - 1 >= 0 && var517 - 1 < var552.hei && var552.collisions[var78 + (var517 - 1) * var552.wid] & 512 != 0;
                                                                } else {
                                                                    var87 = true;
                                                                }
                                                            } else {
                                                                var87 = false;
                                                            }
                                                        } else {
                                                            var87 = false;
                                                        }
                                                    } else {
                                                        var87 = false;
                                                    }
                                                } else {
                                                    var87 = true;
                                                }
                                            } else {
                                                var87 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var552 = null;
                                                } else {
                                                    var552 = owner5._level.map;
                                                }
                                                if (var78 >= 0 && var78 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                                    var558 = var552.collisions;
                                                    var559 = var552.wid;
                                                    var561 = var78 + var517 * var559;
                                                    var563 = var558[var561];
                                                    if (var563 & 8 != 0) {
                                                        if (var78 < 0 || var78 >= var552.wid || var517 + 1 < 0 || var517 + 1 >= var552.hei || var552.collisions[var78 + (var517 + 1) * var552.wid] & 1 != 0) {
                                                            var87 = var78 >= 0 && var78 < var552.wid && var517 - 1 >= 0 && var517 - 1 < var552.hei && var552.collisions[var78 + (var517 - 1) * var552.wid] & 512 != 0;
                                                        } else {
                                                            var87 = true;
                                                        }
                                                    } else {
                                                        var87 = false;
                                                    }
                                                } else {
                                                    var87 = false;
                                                }
                                            } else {
                                                var87 = false;
                                            }
                                        }
                                        if (!var87) {
                                            if (owner5._level == null) {
                                                var606 = null;
                                            } else {
                                                var606 = owner5._level.map;
                                            }
                                            var608 = cast(null, Int);
                                            wid12 = var606.wid;
                                            var611 = var78 + var517 * var606.wid;
                                            if (var611 >= var606.fastSpots.length) {
                                                var89 = false;
                                            } else {
                                                fastSpots4 = cast var606.fastSpots;
                                                var616 = var606.fastSpots[var611];
                                                if (var616 != null) {
                                                    if (var608 > 31) {
                                                        var620 = var616.high;
                                                    } else {
                                                        var620 = var616.low;
                                                    }
                                                    var89 = var620 & 1 << var608 != 0;
                                                } else {
                                                    var89 = false;
                                                }
                                            }
                                        } else {
                                            var89 = true;
                                        }
                                        if (!var89) {
                                            var516 = false;
                                            break;
                                        }
                                        var626 = var515 - var511;
                                        var515 = var626;
                                        if (var626 < 0) {
                                            var78 += var79;
                                            var515 += var508;
                                        }
                                    }
                                } else {
                                    var632 = var62 + 1;
                                    for (var633 in var279...var632) {
                                        if (owner5._level == null) {
                                            var635 = null;
                                        } else {
                                            var635 = owner5._level.map;
                                        }
                                        if (var633 >= 0 && var633 < var635.wid && var78 >= 0 && var78 < var635.hei) {
                                            if (var633 >= 0 && var633 < var635.wid && var78 >= 0 && var78 < var635.hei) {
                                                wid13 = var635.wid;
                                                var657 = var635.collisions[var633 + var78 * var635.wid] & 1 != 0;
                                            } else {
                                                var657 = true;
                                            }
                                            if (var657) {
                                                wid14 = var635.wid;
                                                if (var635.collisions[var633 + var78 * var635.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner5._level == null) {
                                                            var671 = null;
                                                        } else {
                                                            var671 = owner5._level.map;
                                                        }
                                                        if (var633 >= 0 && var633 < var671.wid && var78 >= 0 && var78 < var671.hei) {
                                                            var677 = var671.collisions;
                                                            var678 = var671.wid;
                                                            var680 = var633 + var78 * var678;
                                                            var682 = var677[var680];
                                                            if (var682 & 8 != 0) {
                                                                if (var633 < 0 || var633 >= var671.wid || var78 + 1 < 0 || var78 + 1 >= var671.hei || var671.collisions[var633 + (var78 + 1) * var671.wid] & 1 != 0) {
                                                                    var726 = var633 >= 0 && var633 < var671.wid && var78 - 1 >= 0 && var78 - 1 < var671.hei && var671.collisions[var633 + (var78 - 1) * var671.wid] & 512 != 0;
                                                                } else {
                                                                    var726 = true;
                                                                }
                                                            } else {
                                                                var726 = false;
                                                            }
                                                        } else {
                                                            var726 = false;
                                                        }
                                                    } else {
                                                        var726 = false;
                                                    }
                                                } else {
                                                    var726 = true;
                                                }
                                            } else {
                                                var726 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var671 = null;
                                                } else {
                                                    var671 = owner5._level.map;
                                                }
                                                if (var633 >= 0 && var633 < var671.wid && var78 >= 0 && var78 < var671.hei) {
                                                    var677 = var671.collisions;
                                                    var678 = var671.wid;
                                                    var680 = var633 + var78 * var678;
                                                    var682 = var677[var680];
                                                    if (var682 & 8 != 0) {
                                                        if (var633 < 0 || var633 >= var671.wid || var78 + 1 < 0 || var78 + 1 >= var671.hei || var671.collisions[var633 + (var78 + 1) * var671.wid] & 1 != 0) {
                                                            var726 = var633 >= 0 && var633 < var671.wid && var78 - 1 >= 0 && var78 - 1 < var671.hei && var671.collisions[var633 + (var78 - 1) * var671.wid] & 512 != 0;
                                                        } else {
                                                            var726 = true;
                                                        }
                                                    } else {
                                                        var726 = false;
                                                    }
                                                } else {
                                                    var726 = false;
                                                }
                                            } else {
                                                var726 = false;
                                            }
                                        }
                                        if (!var726) {
                                            if (owner5._level == null) {
                                                var728 = null;
                                            } else {
                                                var728 = owner5._level.map;
                                            }
                                            var730 = cast(null, Int);
                                            wid15 = var728.wid;
                                            var733 = var633 + var78 * var728.wid;
                                            if (var733 >= var728.fastSpots.length) {
                                                var736 = false;
                                            } else {
                                                fastSpots5 = cast var728.fastSpots;
                                                var739 = var728.fastSpots[var733];
                                                if (var739 != null) {
                                                    if (var730 > 31) {
                                                        var743 = var739.high;
                                                    } else {
                                                        var743 = var739.low;
                                                    }
                                                    var736 = var743 & 1 << var730 != 0;
                                                } else {
                                                    var736 = false;
                                                }
                                            }
                                        } else {
                                            var736 = true;
                                        }
                                        if (!var736) {
                                            var516 = false;
                                            break;
                                        }
                                        var749 = var515 - var511;
                                        var515 = var749;
                                        if (var749 < 0) {
                                            var78 += var79;
                                            var515 += var508;
                                        }
                                    }
                                }
                                var243 = var516;
                            }
                        } else {
                            var753 = var252;
                            var754 = var260;
                            var755 = var265;
                            var756 = var278;
                            if (false) {
                                var90 = owner5.isPositionEmptyWithoutOneWay;
                            } else {
                                var90 = owner5.isPositionEmpty;
                            }
                            if (var90(var252, var260) && var90(var265, var278)) {
                                var760 = var278 - var260;
                                var761 = var265 - var252;
                                var763 = (var760 < 0 ? -var760 : var760);
                                var765 = (var761 < 0 ? -var761 : var761);
                                var766 = var763 > var765;
                                if (var763 > var765) {
                                    var753 = var260;
                                    var754 = var252;
                                    var755 = var278;
                                    var756 = var265;
                                }
                                if (var755 < var753) {
                                    var767 = var753;
                                    var753 = var755;
                                    var755 = var767;
                                    var768 = var754;
                                    var754 = var756;
                                    var756 = var768;
                                }
                                var769 = var755 - var753;
                                var770 = var756 - var754;
                                var774 = Math.floor((var756 - var754 < 0 ? -var770 : var770));
                                var778 = Math.floor(var769 / 2.0);
                                var779 = var754;
                                var780 = (var754 < var756 ? 1 : -1);
                                var781 = true;
                                if (var766) {
                                    var784 = var755 + 1;
                                    for (var785 in var753...var784) {
                                        var786 = var90(var779, var785);
                                        if (!var786) {
                                            var781 = false;
                                            break;
                                        }
                                        var788 = var778 - var774;
                                        var778 = var788;
                                        if (var788 < 0) {
                                            var779 += var780;
                                            var778 += var769;
                                        }
                                    }
                                } else {
                                    var794 = var755 + 1;
                                    for (var795 in var753...var794) {
                                        var796 = var90(var795, var779);
                                        if (!var796) {
                                            var781 = false;
                                            break;
                                        }
                                        var798 = var778 - var774;
                                        var778 = var798;
                                        if (var798 < 0) {
                                            var779 += var780;
                                            var778 += var769;
                                        }
                                    }
                                }
                                var243 = var781;
                            } else {
                                var243 = false;
                            }
                        }
                    }
                    var803 = !var243;
                } else {
                    var803 = true;
                }
            } else {
                var803 = false;
            }
            if (var803) {
                dhAll3 = cast dh.all;
                dh.all[var176].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var814 in 0...dhElementsCount2) {
            dhAll4 = cast dh.all;
            if (!dh.all[var814].out) {
                dhAll5 = cast dh.all;
                var823 = dh.all[var814];
                item6 = var823.item;
                item7 = var823.item;
                owner6 = this.owner;
                dhAll6 = cast dh.all;
                var831 = dh.all[var814];
                score2 = var831.score;
                dir3 = owner6.dir;
                if (item7 == null) {
                    var836 = owner6.dir;
                } else {
                    cx10 = owner6.cx;
                    cx11 = owner6.cx;
                    var20 = owner6.xr;
                    var839 = cx11 + var20;
                    cx12 = item7.cx;
                    var20 = item7.cx;
                    xr5 = item7.xr;
                    var20 += item7.xr;
                    var20 *= 24.0;
                    var836 = (var20 < var839 * 24.0 ? -1 : 1);
                }
                var831.score = score2 + (dir3 == var836 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var848 in 0...dhElementsCount3) {
            dhAll7 = cast dh.all;
            if (!dh.all[var848].out) {
                dhAll8 = cast dh.all;
                var857 = dh.all[var848];
                item8 = var857.item;
                item9 = var857.item;
                owner7 = this.owner;
                dhAll9 = cast dh.all;
                var865 = dh.all[var848];
                score3 = var865.score;
                dir4 = item9.dir;
                if (owner7 == null) {
                    var870 = item9.dir;
                } else {
                    cx13 = item9.cx;
                    cx14 = item9.cx;
                    var20 = item9.xr;
                    var873 = cx14 + var20;
                    cx15 = owner7.cx;
                    var20 = owner7.cx;
                    xr6 = owner7.xr;
                    var20 += owner7.xr;
                    var20 *= 24.0;
                    var870 = (var20 < var873 * 24.0 ? -1 : 1);
                }
                var865.score = score3 + (dir4 == var870 ? 1.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var882 in 0...dhElementsCount4) {
            dhAll10 = cast dh.all;
            if (!dh.all[var882].out) {
                dhAll11 = cast dh.all;
                var891 = dh.all[var882];
                score4 = var891.score;
                dhAll12 = cast dh.all;
                var91 = dh.all[var882];
                item10 = var91.item;
                var20 = (var91.item : en.Mob).getLifeRatio();
                var902 = 1.0 - var20;
                var20 = 3.0;
                var891.score = score4 + var902 * 3.0;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var907 in 0...dhElementsCount5) {
            dhAll13 = cast dh.all;
            if (!dh.all[var907].out) {
                dhAll14 = cast dh.all;
                var916 = dh.all[var907];
                score5 = var916.score;
                dhAll15 = cast dh.all;
                var922 = dh.all[var907];
                item11 = var922.item;
                var916.score = score5 + ((var922.item : en.Mob).isSideKick() ? -5.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var932 in 0...dhElementsCount6) {
            dhAll16 = cast dh.all;
            if (!dh.all[var932].out) {
                dhAll17 = cast dh.all;
                var941 = dh.all[var932];
                score6 = var941.score;
                dhAll18 = cast dh.all;
                var947 = dh.all[var932];
                item12 = var947.item;
                item13 = var947.item;
                owner8 = this.owner;
                if (item13 == null) {
                    var953 = 99999.0;
                } else {
                    if (item13 == null) {
                        var20 = 99999.0;
                    } else {
                        cx16 = owner8.cx;
                        cx17 = owner8.cx;
                        xr7 = owner8.xr;
                        var959 = cx17 + owner8.xr;
                        cx18 = item13.cx;
                        cx19 = item13.cx;
                        xr8 = item13.xr;
                        var964 = var959 - (cx19 + item13.xr);
                        cy11 = owner8.cy;
                        cy12 = owner8.cy;
                        yr4 = owner8.yr;
                        var968 = cy12 + owner8.yr;
                        hei5 = owner8.hei;
                        var971 = var968 - 0.020833333333333332 * owner8.hei;
                        cy13 = item13.cy;
                        cy14 = item13.cy;
                        yr5 = item13.yr;
                        var975 = cy14 + item13.yr;
                        hei3 = item13.hei;
                        var977 = var975 - 0.020833333333333332 * item13.hei;
                        var20 = var964 * var964 + (var971 - var977) * (var971 - var977);
                    }
                    var953 = Math.sqrt(var20);
                }
                var20 = score6 + -var953 * 0.5;
                var941.score = score6 + -var953 * 0.5;
            }
        }
        e = dh.getBest();
        if (e != null) {
            (cast this.owner : en.Hero).cancelMainSkills(null);
            (cast this.owner : en.Hero).cancelVelocities();
            var posDir: Int = -e.dir;
            var owner9: Entity = this.owner;
            var from: tool.FPoint = new tool.FPoint((owner9.cx + owner9.xr) * 24.0, (owner9.cy + owner9.yr) * 24.0 - owner9.hei * 0.5);
            var tcx: Int = e.cx;
            this.owner.disableRepellingForS(0.4, null);
            (cast this.owner : en.Hero).safeTpTo(e.cx + posDir * Math.floor(e.radius / 24.0), e.cy, (posDir == 1 ? 0.95 : 0.05), e.yr, false);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 1, 1);
            a.addTag(12);
            a.useItemAffixes(this.item);
            tool.atk.AttackUtils.hit(a, e);
            e.xr = (posDir == 1 ? 0.05 : 0.95);
            e.bump(-posDir * 0.3, 0.0, null);
            e.setAffectS(15, 0.5, 0.0, null);
            if (this.item == null) {
                var1040 = null;
            } else {
                item14 = this.item;
                if (item14._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item14.kind;
                    switch (kind3) {
                        case Weapon(enumParam1308):
                            var32 = enumParam1308;
                        case Active(enumParam1309):
                            var32 = enumParam1309;
                        case Talisman(enumParam1310):
                            var32 = enumParam1310;
                        case BagItem(enumParam1311):
                            var32 = enumParam1311;
                        case __D_Passive:
                            var32 = null;
                        case Consumable(enumParam1312):
                            var32 = enumParam1312;
                        case PreciousLoot(enumParam1313):
                            var32 = enumParam1313;
                        case Meta(enumParam1314):
                            var32 = enumParam1314;
                        case Perk(enumParam1315):
                            var32 = enumParam1315;
                        case Skin(enumParam1316):
                            var32 = enumParam1316;
                        case Head(enumParam1317):
                            var32 = enumParam1317;
                        case Aspect(enumParam1318):
                            var32 = enumParam1318;
                        case BossRushStatueUnlock(enumParam1319):
                            var32 = enumParam1319;
                    }
                    item14._itemData = dataItem2.byId.get(var32);
                }
                var1040 = item14._itemData;
            }
            var dmg: Float = Const.scaleHeroValueToTier(var1040.props.power, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            e.setAffectS(111, 2.5, dmg, null);
            if (Std.is(e.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
                (cast e.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(111, cast this.item.affixes);
            }
            var owner10: Entity = this.owner;
            var owner2: Entity = this.owner;
            if (e == null) {
                var1082 = owner2.dir;
            } else {
                var1082 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
            }
            var var1096: Int = (var1082 >= 0 ? 1 : -1);
            if (owner10.onDirChange != null && owner10.dir != var1096) {
                owner10.onDirChange(var1096);
            }
            owner10.dir = var1096;
            Boot.ME.slowMo(0.18, 0.1, null, null);
            var owner11: Entity = this.owner;
            if (owner11._team == null) {
                other = null;
            } else {
                var1103 = owner11._team;
                other = var1103.opponentsIterator.reset(var1103);
            }
            while (other.hasNext()) {
                other1 = other.next();
                if (other1 != e) {
                    if (other1 == null) {
                        var1108 = 99999.0;
                    } else {
                        eCx3 = e.cx;
                        eCx4 = e.cx;
                        eXr2 = e.xr;
                        var1113 = eCx4 + e.xr;
                        other1Cx = other1.cx;
                        other1Cx2 = other1.cx;
                        other1Xr = other1.xr;
                        var1118 = var1113 - (other1Cx2 + other1.xr);
                        eCy3 = e.cy;
                        eCy4 = e.cy;
                        eYr2 = e.yr;
                        var1122 = eCy4 + e.yr;
                        eHei2 = e.hei;
                        var1125 = var1122 - 0.020833333333333332 * e.hei;
                        other1Cy = other1.cy;
                        other1Cy2 = other1.cy;
                        other1Yr = other1.yr;
                        var1129 = other1Cy2 + other1.yr;
                        other1Hei = other1.hei;
                        var1132 = var1129 - 0.020833333333333332 * other1.hei;
                        var1108 = var1118 * var1118 + (var1125 - var1132) * (var1125 - var1132);
                    }
                    var1138 = var1108 <= 64.0;
                } else {
                    var1138 = false;
                }
                if (var1138) {
                    other1.setAffectS(25, 2.0, 0.0, null);
                }
            }
            var owner12: Entity = this.owner;
            var owner13: Entity = this.owner;
            this.owner._level.fx.shadowStep(from.x, from.y, (owner12.cx + owner12.xr) * 24.0, (owner13.cy + owner13.yr) * 24.0 - owner13.hei * 0.5, 11258065);
            if (e._infos == null) {
                e._infos = Data.mob.byId.get(e.type);
            }
            if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                e.lockAiS(0.3);
            }
            (cast this.owner : en.Hero).lockControlsS(0.15);
        } else {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
            var oCd: tool.Cooldown = o.cd;
            var cdBaseFps: Float = o.cd.baseFps;
            if (oCd.fastCheck.exists(-1981808640)) {
                var1192 = true;
            } else {
                var1197 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = oCd.fastCheck.get(-1981808640);
                if (get2 == null || var1197 >= get2.frames || !false) {
                    if (var1197 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            oCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            oCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var1197;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1981808640, var1197);
                            oCd.fastCheck.set(-1981808640, cdInst);
                            oCd.cdList.push(cdInst);
                        }
                    }
                }
                var1192 = false;
            }
            if (!var1192) {
                owner14 = this.owner;
                owner15 = this.owner;
                this.owner._level.fx.smokeBomb((owner14.cx + owner14.xr) * 24.0, (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5, 48.0, 13319224, null, null);
            }
            var oCd2: tool.Cooldown = o.cd;
            var var1248: Float = Math.ffloor(0.2 * o.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = oCd2.fastCheck.get(482344960);
            if (get3 == null || var1248 >= get3.frames || !false) {
                if (var1248 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        oCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        oCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var1248;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(482344960, var1248);
                        oCd2.fastCheck.set(482344960, cdInst2);
                        oCd2.cdList.push(cdInst2);
                    }
                }
            }
        }
        this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_phaser.wav", hxd.res.Sound) : hxd.res.Sound), (o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5, 0.8, null, null);
    }

    public override function getCLID(): Int {
        return pow.BackBlink.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.BackBlink.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 8859647;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var8;
    }
}
