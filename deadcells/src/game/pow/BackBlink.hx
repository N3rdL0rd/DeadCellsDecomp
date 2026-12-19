// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class BackBlink extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.BackBlink);

    public var color: Int;

    public function new(o: Entity, i: tool.InventItem) {
        this.color = 8859647;
        super(o, i);
        var all: Array<en.Mob> = ([] : Array<en.Mob>);
        var e: en.Mob;
        var e: en.Mob = null;
        var var32: String;
        var var20: Float;
        for (e_it in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e = e_it;
            var owner3: Entity;
            owner3 = this.owner;
            var var18: Float;
            if (e == null) {
                var18 = 99999.0;
            } else {
                var var131: Float;
                if (e == null) {
                    var131 = 99999.0;
                } else {
                    var cx4: Int;
                    cx4 = owner3.cx;
                    var cx2: Float;
                    cx2 = owner3.cx;
                    var xr2: Float;
                    xr2 = owner3.xr;
                    var var133: Float;
                    var133 = cx2 + owner3.xr;
                    var eCx: Int;
                    eCx = e.cx;
                    var eCx2: Float;
                    eCx2 = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var var137: Float;
                    var137 = var133 - (eCx2 + e.xr);
                    var cy2: Int;
                    cy2 = owner3.cy;
                    var cy3: Float;
                    cy3 = owner3.cy;
                    var yr2: Float;
                    yr2 = owner3.yr;
                    var var141: Float;
                    var141 = cy3 + owner3.yr;
                    var hei2: Float;
                    hei2 = owner3.hei;
                    var var143: Float;
                    var143 = var141 - 0.020833333333333332 * owner3.hei;
                    var eCy: Int;
                    eCy = e.cy;
                    var eCy2: Float;
                    eCy2 = e.cy;
                    var eYr: Float;
                    eYr = e.yr;
                    var var147: Float;
                    var147 = eCy2 + e.yr;
                    var eHei: Float;
                    eHei = e.hei;
                    var var149: Float;
                    var149 = var147 - 0.020833333333333332 * e.hei;
                    var131 = var137 * var137 + (var143 - var149) * (var143 - var149);
                }
                var18 = Math.sqrt(var131);
            }
            var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var27 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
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
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataItem.byId;
                    item4._itemData = dataItem.byId.get(var32);
                }
                var27 = item4._itemData;
            }
            var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
            props2 = var27.props;
            var20 = cast(var27.props.distance, Float);
            if (var20 >= var18 && e._targetable && this.owner.isOpponent(e) && e.canBeDetected()) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast all : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var176 in 0...dhElementsCount) {
            var dhAll: Array<tool.DecisionHelper.DecisionElement>;
            dhAll = cast dh.all;
            var var803: Bool;
            if (!dh.all[var176].out) {
                var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                dhAll2 = cast dh.all;
                var var183: tool.DecisionHelper.DecisionElement;
                var183 = dh.all[var176];
                var item5: Dynamic;
                item5 = var183.item;
                var item3: en.Mob;
                item3 = var183.item;
                var owner4: Entity;
                owner4 = this.owner;
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var cx3: Int;
                cx3 = item3.cx;
                var dir2: Int;
                dir2 = item3.dir;
                var radius2: Float;
                radius2 = item3.radius;
                var var43: Int;
                var43 = Math.floor(item3.radius / 24.0);
                var var194: Int;
                var194 = cx3 - dir2 * var43;
                var cy4: Int;
                cy4 = item3.cy;
                var var208: Bool;
                if (var194 >= 0 && var194 < map2.wid && cy4 >= 0 && cy4 < map2.hei) {
                    var wid2: Int;
                    wid2 = map2.wid;
                    var208 = map2.collisions[var194 + cy4 * map2.wid] & 1 != 0;
                } else {
                    var208 = true;
                }
                if (!var208) {
                    var owner5: Entity;
                    owner5 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(item3, en.inter.Door);
                    var var54: Bool;
                    if (!is2 && !Std.is(item3, en.active.EtheralDoorSocle)) {
                        var54 = false;
                    } else {
                        var var45: LevelMap;
                        if (owner5._level == null) {
                            var45 = null;
                        } else {
                            var45 = owner5._level.map;
                        }
                        var cx5: Int;
                        cx5 = item3.cx;
                        var cy5: Int;
                        cy5 = item3.cy;
                        if (cx5 >= 0 && cx5 < var45.wid && cy5 >= 0 && cy5 < var45.hei) {
                            var wid3: Int;
                            wid3 = var45.wid;
                            var54 = var45.collisions[cx5 + cy5 * var45.wid] & 1 != 0;
                        } else {
                            var54 = true;
                        }
                    }
                    var var243: Bool;
                    if (var54) {
                        var cx6: Int;
                        cx6 = item3.cx;
                        var var233: Int;
                        var233 = item3.cx - 1;
                        var cy6: Int;
                        cy6 = item3.cy;
                        var243 = owner5.sightCheckCase(var233, item3.cy, false, null) || owner5.sightCheckCase(item3.cx + 1, item3.cy, false, null);
                    } else {
                        var cx7: Int;
                        cx7 = owner5.cx;
                        var cx8: Float;
                        cx8 = owner5.cx;
                        var xr3: Float;
                        xr3 = owner5.xr;
                        var var252: Int;
                        var252 = Std.int((cx8 + owner5.xr) * 24.0 / 24.0);
                        var cy7: Int;
                        cy7 = owner5.cy;
                        var cy8: Float;
                        cy8 = owner5.cy;
                        var20 = owner5.yr;
                        var var256: Float;
                        var256 = (cy8 + var20) * 24.0;
                        var20 = owner5.hei;
                        var20 = owner5.hei * 0.5;
                        var var260: Int;
                        var260 = Std.int((var256 - var20) / 24.0);
                        var cx9: Int;
                        cx9 = item3.cx;
                        var20 = item3.cx;
                        var xr4: Float;
                        xr4 = item3.xr;
                        var20 += item3.xr;
                        var20 *= 24.0;
                        var20 /= 24.0;
                        var var265: Int;
                        var265 = Std.int(var20);
                        var cy9: Int;
                        cy9 = item3.cy;
                        var cy10: Float;
                        cy10 = item3.cy;
                        var yr3: Float;
                        yr3 = item3.yr;
                        var var271: Float;
                        var271 = (cy10 + item3.yr) * 24.0;
                        var hei4: Float;
                        hei4 = item3.hei;
                        var var278: Int;
                        var278 = Std.int((var271 - item3.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var279: Int;
                            var279 = var252;
                            var var61: Int;
                            var61 = var260;
                            var var62: Int;
                            var62 = var265;
                            var var63: Int;
                            var63 = var278;
                            var var281: LevelMap;
                            if (owner5._level == null) {
                                var281 = null;
                            } else {
                                var281 = owner5._level.map;
                            }
                            var var56: LevelMap;
                            var var319: Array<Int>;
                            var var320: Int;
                            var var322: Int;
                            var var324: Int;
                            var var69: Bool;
                            if (var252 >= 0 && var252 < var281.wid && var260 >= 0 && var260 < var281.hei) {
                                var var300: Bool;
                                if (var252 >= 0 && var252 < var281.wid && var260 >= 0 && var260 < var281.hei) {
                                    var wid4: Int;
                                    wid4 = var281.wid;
                                    var300 = var281.collisions[var252 + var260 * var281.wid] & 1 != 0;
                                } else {
                                    var300 = true;
                                }
                                if (var300) {
                                    var wid6: Int;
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
                            var var71: Bool;
                            if (!var69) {
                                var var367: LevelMap;
                                if (owner5._level == null) {
                                    var367 = null;
                                } else {
                                    var367 = owner5._level.map;
                                }
                                var var369: Int;
                                var369 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var367.wid;
                                var var372: Int;
                                var372 = var252 + var260 * var367.wid;
                                if (var372 >= var367.fastSpots.length) {
                                    var71 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var367.fastSpots;
                                    var var72: SpotFlags;
                                    var72 = var367.fastSpots[var372];
                                    if (var72 != null) {
                                        var var380: Int;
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
                            var var496: Bool;
                            if (var71) {
                                var var386: LevelMap;
                                if (owner5._level == null) {
                                    var386 = null;
                                } else {
                                    var386 = owner5._level.map;
                                }
                                var var67: LevelMap;
                                var var427: Array<Int>;
                                var var428: Int;
                                var var430: Int;
                                var var432: Int;
                                var var73: Bool;
                                if (var265 >= 0 && var265 < var386.wid && var278 >= 0 && var278 < var386.hei) {
                                    var var408: Bool;
                                    if (var265 >= 0 && var265 < var386.wid && var278 >= 0 && var278 < var386.hei) {
                                        var wid8: Int;
                                        wid8 = var386.wid;
                                        var408 = var386.collisions[var265 + var278 * var386.wid] & 1 != 0;
                                    } else {
                                        var408 = true;
                                    }
                                    if (var408) {
                                        var wid9: Int;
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
                                var var74: Bool;
                                if (!var73) {
                                    var var477: LevelMap;
                                    if (owner5._level == null) {
                                        var477 = null;
                                    } else {
                                        var477 = owner5._level.map;
                                    }
                                    var var479: Int;
                                    var479 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var477.wid;
                                    var var482: Int;
                                    var482 = var265 + var278 * var477.wid;
                                    if (var482 >= var477.fastSpots.length) {
                                        var74 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var477.fastSpots;
                                        var var487: SpotFlags;
                                        var487 = var477.fastSpots[var482];
                                        if (var487 != null) {
                                            var var491: Int;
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
                                var var499: Int;
                                var499 = var278 - var260;
                                var var500: Int;
                                var500 = var265 - var252;
                                var var502: Int;
                                var502 = (var499 < 0 ? -var499 : var499);
                                var var504: Int;
                                var504 = (var500 < 0 ? -var500 : var500);
                                var var505: Bool;
                                var505 = var502 > var504;
                                if (var502 > var504) {
                                    var279 = var260;
                                    var61 = var252;
                                    var62 = var278;
                                    var63 = var265;
                                }
                                if (var62 < var279) {
                                    var var506: Int;
                                    var506 = var279;
                                    var279 = var62;
                                    var62 = var506;
                                    var var507: Int;
                                    var507 = var61;
                                    var61 = var63;
                                    var63 = var507;
                                }
                                var var508: Int;
                                var508 = var62 - var279;
                                var var509: Int;
                                var509 = var63 - var61;
                                var var511: Int;
                                var511 = Math.floor((var63 - var61 < 0 ? -var509 : var509));
                                var var515: Int;
                                var515 = Math.floor(var508 / 2.0);
                                var var78: Int;
                                var78 = var61;
                                var var79: Int;
                                var79 = (var61 < var63 ? 1 : -1);
                                var var516: Bool;
                                var516 = true;
                                if (var505) {
                                    var var81: Int;
                                    var81 = var62 + 1;
                                    for (var517 in var279...var81) {
                                        var var519: LevelMap;
                                        if (owner5._level == null) {
                                            var519 = null;
                                        } else {
                                            var519 = owner5._level.map;
                                        }
                                        var var552: LevelMap;
                                        var var558: Array<Int>;
                                        var var559: Int;
                                        var var561: Int;
                                        var var563: Int;
                                        var var87: Bool;
                                        if (var78 >= 0 && var78 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                                            var var538: Bool;
                                            if (var78 >= 0 && var78 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                                                var wid5: Int;
                                                wid5 = var519.wid;
                                                var538 = var519.collisions[var78 + var517 * var519.wid] & 1 != 0;
                                            } else {
                                                var538 = true;
                                            }
                                            if (var538) {
                                                var wid11: Int;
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
                                        var var89: Bool;
                                        if (!var87) {
                                            var var606: LevelMap;
                                            if (owner5._level == null) {
                                                var606 = null;
                                            } else {
                                                var606 = owner5._level.map;
                                            }
                                            var var608: Int;
                                            var608 = cast(null, Int);
                                            var wid12: Int;
                                            wid12 = var606.wid;
                                            var var611: Int;
                                            var611 = var78 + var517 * var606.wid;
                                            if (var611 >= var606.fastSpots.length) {
                                                var89 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var606.fastSpots;
                                                var var616: SpotFlags;
                                                var616 = var606.fastSpots[var611];
                                                if (var616 != null) {
                                                    var var620: Int;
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
                                        var var626: Int;
                                        var626 = var515 - var511;
                                        var515 = var626;
                                        if (var626 < 0) {
                                            var78 += var79;
                                            var515 += var508;
                                        }
                                    }
                                } else {
                                    var var632: Int;
                                    var632 = var62 + 1;
                                    for (var633 in var279...var632) {
                                        var var635: LevelMap;
                                        if (owner5._level == null) {
                                            var635 = null;
                                        } else {
                                            var635 = owner5._level.map;
                                        }
                                        var var671: LevelMap;
                                        var var677: Array<Int>;
                                        var var678: Int;
                                        var var680: Int;
                                        var var682: Int;
                                        var var726: Bool;
                                        if (var633 >= 0 && var633 < var635.wid && var78 >= 0 && var78 < var635.hei) {
                                            var var657: Bool;
                                            if (var633 >= 0 && var633 < var635.wid && var78 >= 0 && var78 < var635.hei) {
                                                var wid13: Int;
                                                wid13 = var635.wid;
                                                var657 = var635.collisions[var633 + var78 * var635.wid] & 1 != 0;
                                            } else {
                                                var657 = true;
                                            }
                                            if (var657) {
                                                var wid14: Int;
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
                                        var var736: Bool;
                                        if (!var726) {
                                            var var728: LevelMap;
                                            if (owner5._level == null) {
                                                var728 = null;
                                            } else {
                                                var728 = owner5._level.map;
                                            }
                                            var var730: Int;
                                            var730 = cast(null, Int);
                                            var wid15: Int;
                                            wid15 = var728.wid;
                                            var var733: Int;
                                            var733 = var633 + var78 * var728.wid;
                                            if (var733 >= var728.fastSpots.length) {
                                                var736 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var728.fastSpots;
                                                var var739: SpotFlags;
                                                var739 = var728.fastSpots[var733];
                                                if (var739 != null) {
                                                    var var743: Int;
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
                                        var var749: Int;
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
                            var var753: Int;
                            var753 = var252;
                            var var754: Int;
                            var754 = var260;
                            var var755: Int;
                            var755 = var265;
                            var var756: Int;
                            var756 = var278;
                            var var90: ((Int, Int) -> Bool);
                            if (false) {
                                var90 = owner5.isPositionEmptyWithoutOneWay;
                            } else {
                                var90 = owner5.isPositionEmpty;
                            }
                            if (var90(var252, var260) && var90(var265, var278)) {
                                var var760: Int;
                                var760 = var278 - var260;
                                var var761: Int;
                                var761 = var265 - var252;
                                var var763: Int;
                                var763 = (var760 < 0 ? -var760 : var760);
                                var var765: Int;
                                var765 = (var761 < 0 ? -var761 : var761);
                                var var766: Bool;
                                var766 = var763 > var765;
                                if (var763 > var765) {
                                    var753 = var260;
                                    var754 = var252;
                                    var755 = var278;
                                    var756 = var265;
                                }
                                if (var755 < var753) {
                                    var var767: Int;
                                    var767 = var753;
                                    var753 = var755;
                                    var755 = var767;
                                    var var768: Int;
                                    var768 = var754;
                                    var754 = var756;
                                    var756 = var768;
                                }
                                var var769: Int;
                                var769 = var755 - var753;
                                var var770: Int;
                                var770 = var756 - var754;
                                var var774: Int;
                                var774 = Math.floor((var756 - var754 < 0 ? -var770 : var770));
                                var var778: Int;
                                var778 = Math.floor(var769 / 2.0);
                                var var779: Int;
                                var779 = var754;
                                var var780: Int;
                                var780 = (var754 < var756 ? 1 : -1);
                                var var781: Bool;
                                var781 = true;
                                if (var766) {
                                    var var784: Int;
                                    var784 = var755 + 1;
                                    for (var785 in var753...var784) {
                                        var var786: Bool;
                                        var786 = var90(var779, var785);
                                        if (!var786) {
                                            var781 = false;
                                            break;
                                        }
                                        var var788: Int;
                                        var788 = var778 - var774;
                                        var778 = var788;
                                        if (var788 < 0) {
                                            var779 += var780;
                                            var778 += var769;
                                        }
                                    }
                                } else {
                                    var var794: Int;
                                    var794 = var755 + 1;
                                    for (var795 in var753...var794) {
                                        var var796: Bool;
                                        var796 = var90(var795, var779);
                                        if (!var796) {
                                            var781 = false;
                                            break;
                                        }
                                        var var798: Int;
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
                var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                dhAll3 = cast dh.all;
                dh.all[var176].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var814 in 0...dhElementsCount2) {
            var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
            dhAll4 = cast dh.all;
            if (!dh.all[var814].out) {
                var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                dhAll5 = cast dh.all;
                var var823: tool.DecisionHelper.DecisionElement;
                var823 = dh.all[var814];
                var item6: Dynamic;
                item6 = var823.item;
                var item7: en.Mob;
                item7 = var823.item;
                var owner6: Entity;
                owner6 = this.owner;
                var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                dhAll6 = cast dh.all;
                var var831: tool.DecisionHelper.DecisionElement;
                var831 = dh.all[var814];
                var score2: Float;
                score2 = var831.score;
                var dir3: Int;
                dir3 = owner6.dir;
                var var836: Int;
                if (item7 == null) {
                    var836 = owner6.dir;
                } else {
                    var cx10: Int;
                    cx10 = owner6.cx;
                    var cx11: Float;
                    cx11 = owner6.cx;
                    var20 = owner6.xr;
                    var var839: Float;
                    var839 = cx11 + var20;
                    var cx12: Int;
                    cx12 = item7.cx;
                    var20 = item7.cx;
                    var xr5: Float;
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
            var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
            dhAll7 = cast dh.all;
            if (!dh.all[var848].out) {
                var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                dhAll8 = cast dh.all;
                var var857: tool.DecisionHelper.DecisionElement;
                var857 = dh.all[var848];
                var item8: Dynamic;
                item8 = var857.item;
                var item9: en.Mob;
                item9 = var857.item;
                var owner7: Entity;
                owner7 = this.owner;
                var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                dhAll9 = cast dh.all;
                var var865: tool.DecisionHelper.DecisionElement;
                var865 = dh.all[var848];
                var score3: Float;
                score3 = var865.score;
                var dir4: Int;
                dir4 = item9.dir;
                var var870: Int;
                if (owner7 == null) {
                    var870 = item9.dir;
                } else {
                    var cx13: Int;
                    cx13 = item9.cx;
                    var cx14: Float;
                    cx14 = item9.cx;
                    var20 = item9.xr;
                    var var873: Float;
                    var873 = cx14 + var20;
                    var cx15: Int;
                    cx15 = owner7.cx;
                    var20 = owner7.cx;
                    var xr6: Float;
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
            var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
            dhAll10 = cast dh.all;
            if (!dh.all[var882].out) {
                var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
                dhAll11 = cast dh.all;
                var var891: tool.DecisionHelper.DecisionElement;
                var891 = dh.all[var882];
                var score4: Float;
                score4 = var891.score;
                var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
                dhAll12 = cast dh.all;
                var var91: tool.DecisionHelper.DecisionElement;
                var91 = dh.all[var882];
                var item10: Dynamic;
                item10 = var91.item;
                var20 = (var91.item : en.Mob).getLifeRatio();
                var var902: Float;
                var902 = 1.0 - var20;
                var20 = 3.0;
                var891.score = score4 + var902 * 3.0;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var907 in 0...dhElementsCount5) {
            var dhAll13: Array<tool.DecisionHelper.DecisionElement>;
            dhAll13 = cast dh.all;
            if (!dh.all[var907].out) {
                var dhAll14: Array<tool.DecisionHelper.DecisionElement>;
                dhAll14 = cast dh.all;
                var var916: tool.DecisionHelper.DecisionElement;
                var916 = dh.all[var907];
                var score5: Float;
                score5 = var916.score;
                var dhAll15: Array<tool.DecisionHelper.DecisionElement>;
                dhAll15 = cast dh.all;
                var var922: tool.DecisionHelper.DecisionElement;
                var922 = dh.all[var907];
                var item11: Dynamic;
                item11 = var922.item;
                var916.score = score5 + ((var922.item : en.Mob).isSideKick() ? -5.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var932 in 0...dhElementsCount6) {
            var dhAll16: Array<tool.DecisionHelper.DecisionElement>;
            dhAll16 = cast dh.all;
            if (!dh.all[var932].out) {
                var dhAll17: Array<tool.DecisionHelper.DecisionElement>;
                dhAll17 = cast dh.all;
                var var941: tool.DecisionHelper.DecisionElement;
                var941 = dh.all[var932];
                var score6: Float;
                score6 = var941.score;
                var dhAll18: Array<tool.DecisionHelper.DecisionElement>;
                dhAll18 = cast dh.all;
                var var947: tool.DecisionHelper.DecisionElement;
                var947 = dh.all[var932];
                var item12: Dynamic;
                item12 = var947.item;
                var item13: en.Mob;
                item13 = var947.item;
                var owner8: Entity;
                owner8 = this.owner;
                var var953: Float;
                if (item13 == null) {
                    var953 = 99999.0;
                } else {
                    if (item13 == null) {
                        var20 = 99999.0;
                    } else {
                        var cx16: Int;
                        cx16 = owner8.cx;
                        var cx17: Float;
                        cx17 = owner8.cx;
                        var xr7: Float;
                        xr7 = owner8.xr;
                        var var959: Float;
                        var959 = cx17 + owner8.xr;
                        var cx18: Int;
                        cx18 = item13.cx;
                        var cx19: Float;
                        cx19 = item13.cx;
                        var xr8: Float;
                        xr8 = item13.xr;
                        var var964: Float;
                        var964 = var959 - (cx19 + item13.xr);
                        var cy11: Int;
                        cy11 = owner8.cy;
                        var cy12: Float;
                        cy12 = owner8.cy;
                        var yr4: Float;
                        yr4 = owner8.yr;
                        var var968: Float;
                        var968 = cy12 + owner8.yr;
                        var hei5: Float;
                        hei5 = owner8.hei;
                        var var971: Float;
                        var971 = var968 - 0.020833333333333332 * owner8.hei;
                        var cy13: Int;
                        cy13 = item13.cy;
                        var cy14: Float;
                        cy14 = item13.cy;
                        var yr5: Float;
                        yr5 = item13.yr;
                        var var975: Float;
                        var975 = cy14 + item13.yr;
                        var hei3: Float;
                        hei3 = item13.hei;
                        var var977: Float;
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
            e.setAffectS(15, 0.5);
            var var1040: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var1040 = null;
            } else {
                var item14: tool.InventItem;
                item14 = this.item;
                if (item14._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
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
            var var1082: Int;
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
            var other: tool.Team.TeamIterator;
            if (owner11._team == null) {
                other = null;
            } else {
                var var1103: tool.Team;
                var1103 = owner11._team;
                other = var1103.opponentsIterator.reset(var1103);
            }
            while (other.hasNext()) {
                var other1: Entity;
                other1 = other.next();
                var var1138: Bool;
                if (other1 != e) {
                    var var1108: Float;
                    if (other1 == null) {
                        var1108 = 99999.0;
                    } else {
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCx4: Float;
                        eCx4 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var1113: Float;
                        var1113 = eCx4 + e.xr;
                        var other1Cx: Int;
                        other1Cx = other1.cx;
                        var other1Cx2: Float;
                        other1Cx2 = other1.cx;
                        var other1Xr: Float;
                        other1Xr = other1.xr;
                        var var1118: Float;
                        var1118 = var1113 - (other1Cx2 + other1.xr);
                        var eCy3: Int;
                        eCy3 = e.cy;
                        var eCy4: Float;
                        eCy4 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var1122: Float;
                        var1122 = eCy4 + e.yr;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var1125: Float;
                        var1125 = var1122 - 0.020833333333333332 * e.hei;
                        var other1Cy: Int;
                        other1Cy = other1.cy;
                        var other1Cy2: Float;
                        other1Cy2 = other1.cy;
                        var other1Yr: Float;
                        other1Yr = other1.yr;
                        var var1129: Float;
                        var1129 = other1Cy2 + other1.yr;
                        var other1Hei: Float;
                        other1Hei = other1.hei;
                        var var1132: Float;
                        var1132 = var1129 - 0.020833333333333332 * other1.hei;
                        var1108 = var1118 * var1118 + (var1125 - var1132) * (var1125 - var1132);
                    }
                    var1138 = var1108 <= 64.0;
                } else {
                    var1138 = false;
                }
                if (var1138) {
                    other1.setAffectS(25, 2.0);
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
            var var1192: Bool;
            if (oCd.fastCheck.exists(-1981808640)) {
                var1192 = true;
            } else {
                var var1197: Float;
                var1197 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = oCd.fastCheck.get(-1981808640);
                if (get2 != null && var1197 < get2.frames && false) {
                } else {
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
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(-1981808640, var1197);
                            oCd.fastCheck.set(-1981808640, cdInst);
                            oCd.cdList.push(cdInst);
                        }
                    }
                }
                var1192 = false;
            }
            if (!var1192) {
                var owner14: Entity;
                owner14 = this.owner;
                var owner15: Entity;
                owner15 = this.owner;
                this.owner._level.fx.smokeBomb((owner14.cx + owner14.xr) * 24.0, (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5, 48.0, 13319224, null, null);
            }
            var oCd2: tool.Cooldown = o.cd;
            var var1248: Float = Math.ffloor(0.2 * o.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = oCd2.fastCheck.get(482344960);
            if (get3 != null && var1248 < get3.frames && false) {
            } else {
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
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(482344960, var1248);
                        oCd2.fastCheck.set(482344960, cdInst2);
                        oCd2.cdList.push(cdInst2);
                    }
                }
            }
        }
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_phaser.wav", hxd.res.Sound) : hxd.res.Sound), (o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5, 0.8, null, null);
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
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = v;
    }
}
