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
        super(owner, i);
        var self: pow.Pokecharge = this;
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(element1) return element1.affects[60].length <= 0);
        var var80: String;
        for (var136 in 0...dh.elementsCount) {
            var var795: Bool;
            if (!dh.all[var136].out) {
                var item6: en.Mob;
                item6 = dh.all[var136].item;
                var pickFlag0: Bool = false;
                var pickLimit: Null<Int> = null;
                var is2: Bool;
                is2 = Std.is(item6, en.inter.Door);
                var var27: Bool;
                var27 = (is2 || Std.is(item6, en.active.EtheralDoorSocle)) && ({ var var26: LevelMap = (owner._level == null ? null : owner._level.map); var cx2: Int = item6.cx; var cy2: Int = item6.cy; cx2 >= 0 && cx2 < var26.wid && cy2 >= 0 && cy2 < var26.hei ? var26.collisions[cx2 + cy2 * var26.wid] & 1 != 0 : true; });
                var var180: Bool;
                if (var27) {
                    var180 = owner.sightCheckCase((item6.cx - 1), item6.cy, (null : Null<Int>)) || owner.sightCheckCase(item6.cx + 1, item6.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Float;
                    ownerCx = owner.cx;
                    var var187: Int;
                    var187 = Std.int((ownerCx + owner.xr) * 24.0 / 24.0);
                    var ownerCy2: Float;
                    ownerCy2 = owner.cy;
                    var var192: Float;
                    var192 = (ownerCy2 + owner.yr) * 24.0;
                    var var198: Int;
                    var198 = Std.int((var192 - owner.hei * 0.5) / 24.0);
                    var cx5: Float;
                    cx5 = item6.cx;
                    var var207: Int;
                    var207 = Std.int((cx5 + item6.xr) * 24.0 / 24.0);
                    var cy5: Float;
                    cy5 = item6.cy;
                    var var212: Float;
                    var212 = (cy5 + item6.yr) * 24.0;
                    var var218: Int;
                    var218 = Std.int((var212 - item6.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var219: Int;
                        var219 = var187;
                        var var43: Int;
                        var43 = var198;
                        var var44: Int;
                        var44 = var207;
                        var var45: Int;
                        var45 = var218;
                        var var221: LevelMap = (owner._level == null ? null : owner._level.map);
                        var var51: Bool;
                        var51 = (var187 >= 0 && var187 < var221.wid && var198 >= 0 && var198 < var221.hei) && (!(var221.hasColl(var187, var198) && var221.collisions[var187 + var198 * var221.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); var187 >= 0 && var187 < probeMap.wid && var198 >= 0 && var198 < probeMap.hei && (probeMap.collisions[var187 + var198 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var187, var198 + 1)) || ({ var probeY: Int = var198 - 1; var187 >= 0 && var187 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var187 + probeY * probeMap.wid] & 512 != 0; }))); }));
                        var var53: Bool;
                        if (!var51) {
                            var var307: LevelMap = (owner._level == null ? null : owner._level.map);
                            var var309: Int;
                            var309 = cast(pickLimit, Int);
                            var var312: Int;
                            var312 = var187 + var198 * var307.wid;
                            if (var312 >= var307.fastSpots.length) {
                                var53 = false;
                            } else {
                                var var54: SpotFlags;
                                var54 = var307.fastSpots[var312];
                                if (var54 != null && (var309 > 31 ? var54.high : var54.low) & 1 << var309 != 0) { var53 = true; } else { var53 = false; }
                            }
                        } else {
                            var53 = true;
                        }
                        var var436: Bool;
                        if (var53) {
                            var var326: LevelMap = (owner._level == null ? null : owner._level.map);
                            var var55: Bool;
                            var55 = (var207 >= 0 && var207 < var326.wid && var218 >= 0 && var218 < var326.hei) && (!(var326.hasColl(var207, var218) && var326.collisions[var207 + var218 * var326.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); var207 >= 0 && var207 < probeMap.wid && var218 >= 0 && var218 < probeMap.hei && (probeMap.collisions[var207 + var218 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var207, var218 + 1)) || ({ var probeY: Int = var218 - 1; var207 >= 0 && var207 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var207 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var var56: Bool;
                            if (!var55) {
                                var var417: LevelMap = (owner._level == null ? null : owner._level.map);
                                var var419: Int;
                                var419 = cast(pickLimit, Int);
                                var var422: Int;
                                var422 = var207 + var218 * var417.wid;
                                if (var422 >= var417.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    var var427: SpotFlags;
                                    var427 = var417.fastSpots[var422];
                                    if (var427 != null && (var419 > 31 ? var427.high : var427.low) & 1 << var419 != 0) { var56 = true; } else { var56 = false; }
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
                            var var439: Int;
                            var439 = var218 - var198;
                            var var440: Int;
                            var440 = var207 - var187;
                            var var442: Int;
                            var442 = (var439 < 0 ? -var439 : var439);
                            var var444: Int;
                            var444 = (var440 < 0 ? -var440 : var440);
                            var var445: Bool;
                            var445 = var442 > var444;
                            if (var445) {
                                var219 = var198;
                                var43 = var187;
                                var44 = var218;
                                var45 = var207;
                            }
                            if (var44 < var219) {
                                var var446: Int;
                                var446 = var219;
                                var219 = var44;
                                var44 = var446;
                                var var447: Int;
                                var447 = var43;
                                var43 = var45;
                                var45 = var447;
                            }
                            var var448: Int;
                            var448 = var44 - var219;
                            var var449: Int;
                            var449 = var45 - var43;
                            var var451: Int;
                            var var451T: Int = (var449 < 0 ? -var449 : var449);
                            var451 = Math.floor(var451T);
                            var var455: Int;
                            var455 = Math.floor(var448 / 2.0);
                            var var60: Int;
                            var60 = var43;
                            var var61: Int;
                            var61 = (var43 < var45 ? 1 : -1);
                            var var456: Bool;
                            var456 = true;
                            if (var445) {
                                for (var457 in var219...var44 + 1) {
                                    var var459: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var var69: Bool;
                                    var69 = (var60 >= 0 && var60 < var459.wid && var457 >= 0 && var457 < var459.hei) && (!(var459.hasColl(var60, var457) && var459.collisions[var60 + var457 * var459.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); var60 >= 0 && var60 < probeMap.wid && var457 >= 0 && var457 < probeMap.hei && (probeMap.collisions[var60 + var457 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var60, var457 + 1)) || ({ var probeY: Int = var457 - 1; var60 >= 0 && var60 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var60 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var var71: Bool;
                                    if (!var69) {
                                        var var546: LevelMap = (owner._level == null ? null : owner._level.map);
                                        var var548: Int;
                                        var548 = cast(pickLimit, Int);
                                        var var551: Int;
                                        var551 = var60 + var457 * var546.wid;
                                        if (var551 >= var546.fastSpots.length) {
                                            var71 = false;
                                        } else {
                                            var var556: SpotFlags;
                                            var556 = var546.fastSpots[var551];
                                            if (var556 != null && (var548 > 31 ? var556.high : var556.low) & 1 << var548 != 0) { var71 = true; } else { var71 = false; }
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                    if (!var71) {
                                        var456 = false;
                                        break;
                                    }
                                    var var566: Int;
                                    var566 = var455 - var451;
                                    var455 = var566;
                                    if (var566 < 0) {
                                        var60 += var61;
                                        var455 += var448;
                                    }
                                }
                            } else {
                                for (var573 in var219...var44 + 1) {
                                    var var575: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var var666: Bool;
                                    var666 = (var573 >= 0 && var573 < var575.wid && var60 >= 0 && var60 < var575.hei) && (!(var575.hasColl(var573, var60) && var575.collisions[var573 + var60 * var575.wid] & 4 == 0)) || (pickFlag0 && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); var573 >= 0 && var573 < probeMap.wid && var60 >= 0 && var60 < probeMap.hei && (probeMap.collisions[var573 + var60 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var573, var60 + 1)) || ({ var probeY: Int = var60 - 1; var573 >= 0 && var573 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var573 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var var676: Bool;
                                    if (!var666) {
                                        var var668: LevelMap = (owner._level == null ? null : owner._level.map);
                                        var var670: Int;
                                        var670 = cast(pickLimit, Int);
                                        var var673: Int;
                                        var673 = var573 + var60 * var668.wid;
                                        if (var673 >= var668.fastSpots.length) {
                                            var676 = false;
                                        } else {
                                            var var679: SpotFlags;
                                            var679 = var668.fastSpots[var673];
                                            if (var679 != null && (var670 > 31 ? var679.high : var679.low) & 1 << var670 != 0) { var676 = true; } else { var676 = false; }
                                        }
                                    } else {
                                        var676 = true;
                                    }
                                    if (!var676) {
                                        var456 = false;
                                        break;
                                    }
                                    var var689: Int;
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
                        var var693: Int;
                        var693 = var187;
                        var var694: Int;
                        var694 = var198;
                        var var695: Int;
                        var695 = var207;
                        var var696: Int;
                        var696 = var218;
                        var var72: ((Int, Int) -> Bool) = (pickFlag0 ? owner.isPositionEmptyWithoutOneWay : owner.isPositionEmpty);
                        if (!(var72(var187, var198) && var72(var207, var218))) {
                            var180 = false;
                        } else {
                            var var700: Int;
                            var700 = var218 - var198;
                            var var701: Int;
                            var701 = var207 - var187;
                            var var703: Int;
                            var703 = (var700 < 0 ? -var700 : var700);
                            var var705: Int;
                            var705 = (var701 < 0 ? -var701 : var701);
                            var var706: Bool;
                            var706 = var703 > var705;
                            if (var706) {
                                var693 = var198;
                                var694 = var187;
                                var695 = var218;
                                var696 = var207;
                            }
                            if (var695 < var693) {
                                var var707: Int;
                                var707 = var693;
                                var693 = var695;
                                var695 = var707;
                                var var708: Int;
                                var708 = var694;
                                var694 = var696;
                                var696 = var708;
                            }
                            var var709: Int;
                            var709 = var695 - var693;
                            var var710: Int;
                            var710 = var696 - var694;
                            var var714: Int;
                            var var714T: Int = (var710 < 0 ? -var710 : var710);
                            var714 = Math.floor(var714T);
                            var var718: Int;
                            var718 = Math.floor(var709 / 2.0);
                            var var719: Int;
                            var719 = var694;
                            var var720: Int;
                            var720 = (var694 < var696 ? 1 : -1);
                            var var721: Bool;
                            var721 = true;
                            if (var706) {
                                for (var725 in var693...var695 + 1) {
                                    var var726: Bool;
                                    var726 = var72(var719, var725);
                                    if (!var726) {
                                        var721 = false;
                                        break;
                                    }
                                    var var728: Int;
                                    var728 = var718 - var714;
                                    var718 = var728;
                                    if (var728 < 0) {
                                        var719 += var720;
                                        var718 += var709;
                                    }
                                }
                            } else {
                                for (var735 in var693...var695 + 1) {
                                    var var736: Bool;
                                    var736 = var72(var735, var719);
                                    if (!var736) {
                                        var721 = false;
                                        break;
                                    }
                                    var var738: Int;
                                    var738 = var718 - var714;
                                    var718 = var738;
                                    if (var738 < 0) {
                                        var719 += var720;
                                        var718 += var709;
                                    }
                                }
                            }
                            var180 = var721;
                        }
                    }
                }
                var var793: Bool;
                if (var180) {
                    var var743: Float;
                    if (item6 == null) {
                        var743 = 99999.0;
                    } else {
                        var var745: Float;
                        if (item6 == null) {
                            var745 = 99999.0;
                        } else {
                            var ownerCx4: Float;
                            ownerCx4 = owner.cx;
                            var var750: Float;
                            var750 = ownerCx4 + owner.xr;
                            var cx7: Float;
                            cx7 = item6.cx;
                            var var755: Float;
                            var755 = var750 - (cx7 + item6.xr);
                            var ownerCy4: Float;
                            ownerCy4 = owner.cy;
                            var var759: Float;
                            var759 = ownerCy4 + owner.yr;
                            var var761: Float;
                            var footOffset2: Float = 0.020833333333333332;
                            var761 = var759 - footOffset2 * owner.hei;
                            var cy7: Float;
                            cy7 = item6.cy;
                            var var765: Float;
                            var765 = cy7 + item6.yr;
                            var var767: Float;
                            var767 = var765 - footOffset2 * item6.hei;
                            var deltaY2: Float = var761 - var767;
                            var745 = var755 * var755 + deltaY2 * deltaY2;
                        }
                        var743 = Math.sqrt(var745);
                    }
                    var var75: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (self.item == null) {
                        var75 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = self.item;
                        if (item7._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind2: tool.InventItemKind;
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
                            item7._itemData = dataItem.byId.get(var80);
                        }
                        var75 = (cast item7._itemData);
                    }
                    var793 = var743 <= cast(var75.props.distance, Float) * 1.5;
                } else {
                    var793 = false;
                }
                var795 = !var793;
            } else {
                var795 = false;
            }
            if (var795) {
                dh.all[var136].out = true;
            }
        }
        dh.score(function(element2) {
            var var825: Float;
            if (element2 == null) {
                var825 = 99999.0;
            } else {
                var var827: Float;
                if (element2 == null) {
                    var827 = 99999.0;
                } else {
                    var ownerCx6: Float;
                    ownerCx6 = owner.cx;
                    var var832: Float;
                    var832 = ownerCx6 + owner.xr;
                    var cx9: Float;
                    cx9 = element2.cx;
                    var var837: Float;
                    var837 = var832 - (cx9 + element2.xr);
                    var ownerCy6: Float;
                    ownerCy6 = owner.cy;
                    var var841: Float;
                    var841 = ownerCy6 + owner.yr;
                    var var844: Float;
                    var footOffset: Float = 0.020833333333333332;
                    var844 = var841 - footOffset * owner.hei;
                    var cy9: Float;
                    cy9 = element2.cy;
                    var var848: Float;
                    var848 = cy9 + element2.yr;
                    var var850: Float;
                    var850 = var848 - footOffset * element2.hei;
                    var deltaY: Float = var844 - var850;
                    var827 = var837 * var837 + deltaY * deltaY;
                }
                var825 = Math.sqrt(var827);
            }
            return -var825;
        });
        this.target = dh.getBest();
        this.ok = false;
        if (this.target == null) {
            owner.popError(GetText.inlineL113(Lang.t, "Aucune cible", null), null);
        } else {
            var var868: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var868 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                if (item10._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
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
                var868 = (cast item10._itemData);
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
            cd2._setF(134217728, cast(ct, Float) * this.cd.baseFps, false);
            var var101: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var101 = null;
            } else {
                var item11: tool.InventItem;
                item11 = this.item;
                if (item11._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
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
                var101 = (cast item11._itemData);
            }
            super.setDurationS(cast(ct, Float) + cast(var101.props.duration, Float));
            if (this.isTooFar()) {
                super.setDurationS(cast(ct, Float) + 0.15);
                owner.popError(GetText.inlineL113(Lang.t, "Trop loin!", null), 8885980);
            } else {
                var lifeRatio: Float;
                lifeRatio = this.target.getLifeRatio();
                var var102: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var102 = null;
                } else {
                    var item12: tool.InventItem;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        var kind5: tool.InventItemKind;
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
                    var102 = (cast item12._itemData);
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
                        owner2.lockControlsS((get3 == null ? 0.0 : get3.frames) / this.cd.baseFps + 0.06);
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_extractor.wav", hxd.res.Sound) : hxd.res.Sound), (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.8, null, null);
        }
    }

    public override function onDurationEnd(): Void {
        super.onDurationEnd();
        if (this.ok && this.target != null) {
            var k: String;
            if (this.target.forcedBlueprint == null) {
                var user2: User;
                user2 = pr.Game.ME.user;
                var target2: en.Mob;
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
        var owner2: Entity = this.owner;
        var target2: en.Mob = this.target;
        var var3: Float;
        if (target2 == null) {
            var3 = 99999.0;
        } else {
            var var24: Float;
            if (target2 == null) {
                var24 = 99999.0;
            } else {
                var var30: Float;
                var30 = owner2.cx + owner2.xr - (target2.cx + target2.xr);
                var var43: Float;
                var43 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (target2.cy + target2.yr - 0.020833333333333332 * target2.hei);
                var24 = var30 * var30 + var43 * var43;
            }
            var3 = Math.sqrt(var24);
        }
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var18: String;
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
            var13 = (cast item3._itemData);
        }
        return var3 > cast(var13.props.distance, Float);
    }

    public override function fixedUpdate(): Void {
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
        var var65: Bool;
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
        var var104: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var anim: AnimManager = this.owner.spr.get_anim();
            var104 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "castA");
        } else {
            var104 = false;
        }
        if (var104) {
            this.owner.spr.get_anim().play("castA", null, null).loop(null);
        }
        var var142: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var var118: Float = 0.12 * this.cd.baseFps;
            var var28: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                var28 = true;
            } else {
                var var124: Float;
                cd2._setF(423624704, var118, false);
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
                var var40: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var40 = null;
                } else {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        var var23: String;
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
                    var40 = (cast item3._itemData);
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
                var target5: en.Mob;
                target5 = this.target;
                var target6: en.Mob;
                target6 = this.target;
                this.owner._level.fx.pokeCharge((target5.spr != null ? target5.spr.x : (target5.cx + target5.xr) * 24.0), (target6.spr != null ? target6.spr.y : (target6.cy + target6.yr) * 24.0) - this.target.hei * 0.5, 48.0, 1.0 - this.cd._getRatio(241172480), 9684253, 14784512);
            }
        }
    }

    public override function getCLID(): Int {
        return pow.Pokecharge.__clid;
    }
}
