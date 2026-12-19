// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class Dash extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Dash);

    public var isDashing: Bool;
    public var startCY: Int;
    public var startCX: Int;
    public var startX: Float;
    public var startY: Float;
    public var range: Float;
    public var prevSprX: Float;
    public var prevX: Float;
    public var didntMoveLastFrame: Bool;
    public var dir: Int;
    public var isBack: Bool;
    public var predictPixel: Float;
    public var predictCase: Float;

    public function new(o: Entity, i: tool.InventItem, isBack: Bool) {
        this.predictCase = 0.0;
        this.predictPixel = 0.0;
        this.isBack = false;
        this.didntMoveLastFrame = false;
        this.prevX = -1.0;
        this.prevSprX = 0.0;
        this.range = 0.0;
        this.startY = 0.0;
        this.startX = 0.0;
        this.startCX = 0;
        this.startCY = 0;
        this.isDashing = false;
        super(o, i);
        super.setDurationS(99999.0);
        this.isBack = isBack;
        (cast this.owner : en.Hero).disableRepellingForS(0.2, null);
        var id: Int = this.item.permanentId;
        var var12: Int;
        var var16: Float;
        if (!isBack) {
            var12 = o.dir;
            if (var12 == 1) {
                var oCd: tool.Cooldown;
                oCd = o.cd;
                var12 = -1975517184 | (id & 2097151);
                var16 = Math.ffloor(5.0 * o.cd.baseFps * 1000.0);
                var16 /= 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = oCd.fastCheck.get(var12);
                if (get2 != null && var16 < get2.frames && false) {
                } else {
                    if (var16 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            oCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            oCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var16;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(var12, var16);
                            oCd.fastCheck.set(var12, cdInst);
                            oCd.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                var oCd2: tool.Cooldown;
                oCd2 = o.cd;
                var12 = -1973420032 | (id & 2097151);
                var16 = Math.ffloor(5.0 * o.cd.baseFps * 1000.0);
                var16 /= 1000.0;
                var get3: tool.Cooldown.CdInst;
                get3 = oCd2.fastCheck.get(var12);
                if (get3 != null && var16 < get3.frames && false) {
                } else {
                    if (var16 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            oCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            oCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var16;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(var12, var16);
                            oCd2.fastCheck.set(var12, cdInst2);
                            oCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            this.dir = o.dir;
        } else {
            if (o.cd.fastCheck.exists(-1975517184 | (id & 2097151))) {
                var oCd3: tool.Cooldown;
                oCd3 = o.cd;
                var get4: tool.Cooldown.CdInst;
                get4 = oCd3.fastCheck.get(-1975517184 | (id & 2097151));
                if (get4 != null) {
                    oCd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    oCd3.fastCheck.remove(get4.k);
                }
                this.dir = -1;
            } else {
                if (o.cd.fastCheck.exists(-1973420032 | (id & 2097151))) {
                    var oCd4: tool.Cooldown;
                    oCd4 = o.cd;
                    var get5: tool.Cooldown.CdInst;
                    get5 = oCd4.fastCheck.get(-1973420032 | (id & 2097151));
                    if (get5 != null) {
                        oCd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        oCd4.fastCheck.remove(get5.k);
                    }
                    this.dir = 1;
                } else {
                    this.dir = o.dir;
                }
            }
            var12 = (this.dir >= 0 ? 1 : -1);
            if (o.onDirChange != null && o.dir != var12) {
                o.onDirChange(var12);
            }
            o.dir = var12;
        }
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var30: String;
        if (this.item == null) {
            var25 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam645):
                        var30 = enumParam645;
                    case Active(enumParam646):
                        var30 = enumParam646;
                    case Talisman(enumParam647):
                        var30 = enumParam647;
                    case BagItem(enumParam648):
                        var30 = enumParam648;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam649):
                        var30 = enumParam649;
                    case PreciousLoot(enumParam650):
                        var30 = enumParam650;
                    case Meta(enumParam651):
                        var30 = enumParam651;
                    case Perk(enumParam652):
                        var30 = enumParam652;
                    case Skin(enumParam653):
                        var30 = enumParam653;
                    case Head(enumParam654):
                        var30 = enumParam654;
                    case Aspect(enumParam655):
                        var30 = enumParam655;
                    case BossRushStatueUnlock(enumParam656):
                        var30 = enumParam656;
                }
                item3._itemData = dataItem.byId.get(var30);
            }
            var25 = item3._itemData;
        }
        var propsRange: Null<Float> = var25.props.range;
        this.range = cast(propsRange, Float);
        var var45: Bool;
        if (o.get_pf() != null) {
            if (o._level != null) {
                var var36: LevelMap;
                if (o._level == null) {
                    var36 = null;
                } else {
                    var36 = o._level.map;
                }
                if (var36 != null) {
                    var var198: LevelMap;
                    if (o._level == null) {
                        var198 = null;
                    } else {
                        var198 = o._level.map;
                    }
                    var12 = o.cx;
                    var var202: Int;
                    var202 = o.cy + 1;
                    var var226: LevelMap;
                    var var228: Int;
                    var var229: Int;
                    if (var12 < 0 || var12 >= var198.wid || var202 < 0 || var202 >= var198.hei || var198.collisions[var12 + var202 * var198.wid] & 1 != 0) {
                        var oYr: Float;
                        oYr = o.yr;
                        var var38: LevelMap;
                        if (o._level == null) {
                            var38 = null;
                        } else {
                            var38 = o._level.map;
                        }
                        var16 = var38.getGroundYr(o.cx, o.cy, o.xr, o.yr);
                        if (oYr >= var16 && o.dy == 0.0) {
                            var45 = true;
                        } else {
                            if (!o.ignoreSlopes && Math.abs(o.dy) < 0.1) {
                                if (o._level == null) {
                                    var226 = null;
                                } else {
                                    var226 = o._level.map;
                                }
                                var228 = o.cx;
                                var229 = o.cy;
                                var45 = var228 >= 0 && var228 < var226.wid && var229 >= 0 && var229 < var226.hei && var226.collisions[var228 + var229 * var226.wid] & 512 != 0;
                            } else {
                                var45 = false;
                            }
                        }
                    } else {
                        if (!o.ignoreSlopes && Math.abs(o.dy) < 0.1) {
                            if (o._level == null) {
                                var226 = null;
                            } else {
                                var226 = o._level.map;
                            }
                            var228 = o.cx;
                            var229 = o.cy;
                            var45 = var228 >= 0 && var228 < var226.wid && var229 >= 0 && var229 < var226.hei && var226.collisions[var228 + var229 * var226.wid] & 512 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = false;
                }
            } else {
                var45 = false;
            }
        } else {
            var45 = false;
        }
        if (var45) {
            var pf: Platform = o.get_pf();
            var12 = o.cx;
            var rang_plat: Int;
            if (this.dir == -1) {
                rang_plat = var12 - pf.left;
            } else {
                rang_plat = pf.left + pf.wid - 1 - var12;
            }
            var var253: Float = rang_plat;
            var range2: Float = this.range;
            var var50: Bool;
            if (var253 < range2) {
                var var49: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var49 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam657):
                                var30 = enumParam657;
                            case Active(enumParam658):
                                var30 = enumParam658;
                            case Talisman(enumParam659):
                                var30 = enumParam659;
                            case BagItem(enumParam660):
                                var30 = enumParam660;
                            case __D_Passive:
                                var30 = null;
                            case Consumable(enumParam661):
                                var30 = enumParam661;
                            case PreciousLoot(enumParam662):
                                var30 = enumParam662;
                            case Meta(enumParam663):
                                var30 = enumParam663;
                            case Perk(enumParam664):
                                var30 = enumParam664;
                            case Skin(enumParam665):
                                var30 = enumParam665;
                            case Head(enumParam666):
                                var30 = enumParam666;
                            case Aspect(enumParam667):
                                var30 = enumParam667;
                            case BossRushStatueUnlock(enumParam668):
                                var30 = enumParam668;
                        }
                        item4._itemData = dataItem2.byId.get(var30);
                    }
                    var49 = item4._itemData;
                }
                var50 = rang_plat >= cast(var49.props.limit, Float) * this.range;
            } else {
                var50 = false;
            }
            if (var50) {
                this.range = rang_plat;
            }
        }
        var oYr2: Float = o.yr;
        var var283: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var283 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam669):
                        var30 = enumParam669;
                    case Active(enumParam670):
                        var30 = enumParam670;
                    case Talisman(enumParam671):
                        var30 = enumParam671;
                    case BagItem(enumParam672):
                        var30 = enumParam672;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam673):
                        var30 = enumParam673;
                    case PreciousLoot(enumParam674):
                        var30 = enumParam674;
                    case Meta(enumParam675):
                        var30 = enumParam675;
                    case Perk(enumParam676):
                        var30 = enumParam676;
                    case Skin(enumParam677):
                        var30 = enumParam677;
                    case Head(enumParam678):
                        var30 = enumParam678;
                    case Aspect(enumParam679):
                        var30 = enumParam679;
                    case BossRushStatueUnlock(enumParam680):
                        var30 = enumParam680;
                }
                item5._itemData = dataItem3.byId.get(var30);
            }
            var283 = item5._itemData;
        }
        if (oYr2 < cast(var283.props.height, Float)) {
            o.cy -= 1;
            o.yr = 1.0;
        }
        this.startCY = o.cy;
        var var308: Int = Std.int(this.range + 1.0);
        for (i1 in 1...var308) {
            var owner5: Entity;
            owner5 = this.owner;
            var var311: LevelMap;
            if (owner5._level == null) {
                var311 = null;
            } else {
                var311 = owner5._level.map;
            }
            var var321: Int;
            var321 = o.cx + this.dir * i1 + o.cy * var311.wid;
            var var324: Bool;
            if (var321 >= var311.fastSpots.length) {
                var324 = false;
            } else {
                var var53: SpotFlags;
                var53 = var311.fastSpots[var321];
                if (var53 != null) {
                    var var329: Int;
                    if (31 < 3) {
                        var329 = var53.high;
                    } else {
                        var329 = var53.low;
                    }
                    var324 = var329 & 1 << 3 != 0;
                } else {
                    var324 = false;
                }
            }
            var var59: Bool;
            if (!var324) {
                var owner2: Entity;
                owner2 = this.owner;
                var var335: LevelMap;
                if (owner2._level == null) {
                    var335 = null;
                } else {
                    var335 = owner2._level.map;
                }
                var var340: Int;
                var340 = o.cx + this.dir * i1;
                var oCy: Int;
                oCy = o.cy;
                if (!(var340 < 0 || var340 >= var335.wid || oCy < 0 || oCy >= var335.hei || var335.collisions[var340 + oCy * var335.wid] & 1 != 0)) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    var var47: LevelMap;
                    if (owner3._level == null) {
                        var47 = null;
                    } else {
                        var47 = owner3._level.map;
                    }
                    var var361: Int;
                    var361 = o.cx + this.dir * i1;
                    var var364: Int;
                    var364 = o.cy - 1;
                    var59 = var361 < 0 || var361 >= var47.wid || var364 < 0 || var364 >= var47.hei || var47.collisions[var361 + var364 * var47.wid] & 1 != 0;
                } else {
                    var59 = true;
                }
            } else {
                var59 = false;
            }
            if (var59) {
                var canGoThrough: Bool;
                canGoThrough = false;
                if (this.owner._level != null) {
                    for (entity in this.owner._level.listCurrentQuadElements) {
                        if (entity.cx == o.cx + this.dir * i1 && entity.cy == o.cy) {
                            var var406: Bool;
                            if (Std.is(entity, en.inter.BreakableTile)) {
                                var var66: Null<Int>;
                                var66 = 5;
                                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                                if (null != null) {
                                    var406 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        var406 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        if (var66 != null) {
                                            var406 = infosFlagsProps.gameplayFlags & 1 << cast(var66, Int) != 0;
                                        } else {
                                            if (null != null) {
                                                var406 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                            } else {
                                                var406 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                            }
                                        }
                                    }
                                }
                                canGoThrough = var406;
                            } else {
                                var406 = false;
                                canGoThrough = false;
                            }
                            if (var406) {
                                break;
                            }
                        }
                    }
                }
                if (canGoThrough) {
                    continue;
                }
                var var51: Float;
                var51 = i1;
                var51 -= 0.5;
                this.range = var51;
                break;
            }
        }
        this.owner._level.fx.playTimeKeeperAttack(o, "kingsBladeFxDash", 1, 16773535, 16530435);
        (cast this.owner : en.Hero).spr.get_anim().play("dash", null, null).loop(null);
        tool.OnionSkin.fromEntity((cast this.owner : en.Hero), null, 16777011, 1.0, 1.0, false);
        if (isBack) {
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_berserk_release1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        } else {
            var audioTmp2 = this.owner._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_berserk_release2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
        this.startCX = o.cx;
        this.startX = (o.cx + o.xr) * 24.0;
        this.startY = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
        (cast this.owner : en.Hero).cancelMainSkills(null);
        (cast this.owner : en.Hero).cancelVelocities();
        var owner6: en.Hero = (cast this.owner : en.Hero);
        var var91: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var91 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam681):
                        var30 = enumParam681;
                    case Active(enumParam682):
                        var30 = enumParam682;
                    case Talisman(enumParam683):
                        var30 = enumParam683;
                    case BagItem(enumParam684):
                        var30 = enumParam684;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam685):
                        var30 = enumParam685;
                    case PreciousLoot(enumParam686):
                        var30 = enumParam686;
                    case Meta(enumParam687):
                        var30 = enumParam687;
                    case Perk(enumParam688):
                        var30 = enumParam688;
                    case Skin(enumParam689):
                        var30 = enumParam689;
                    case Head(enumParam690):
                        var30 = enumParam690;
                    case Aspect(enumParam691):
                        var30 = enumParam691;
                    case BossRushStatueUnlock(enumParam692):
                        var30 = enumParam692;
                }
                item6._itemData = dataItem4.byId.get(var30);
            }
            var91 = item6._itemData;
        }
        owner6.setAffectS(13, cast(var91.props.cooldown, Float));
        var owner4: en.Hero = (cast this.owner : en.Hero);
        var var93: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var93 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam693):
                        var30 = enumParam693;
                    case Active(enumParam694):
                        var30 = enumParam694;
                    case Talisman(enumParam695):
                        var30 = enumParam695;
                    case BagItem(enumParam696):
                        var30 = enumParam696;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam697):
                        var30 = enumParam697;
                    case PreciousLoot(enumParam698):
                        var30 = enumParam698;
                    case Meta(enumParam699):
                        var30 = enumParam699;
                    case Perk(enumParam700):
                        var30 = enumParam700;
                    case Skin(enumParam701):
                        var30 = enumParam701;
                    case Head(enumParam702):
                        var30 = enumParam702;
                    case Aspect(enumParam703):
                        var30 = enumParam703;
                    case BossRushStatueUnlock(enumParam704):
                        var30 = enumParam704;
                }
                item7._itemData = dataItem5.byId.get(var30);
            }
            var93 = item7._itemData;
        }
        owner4.setAffectS(4, cast(var93.props.cooldown, Float));
        (cast this.owner : en.Hero).hasGravity = false;
        var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var95 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam705):
                        var30 = enumParam705;
                    case Active(enumParam706):
                        var30 = enumParam706;
                    case Talisman(enumParam707):
                        var30 = enumParam707;
                    case BagItem(enumParam708):
                        var30 = enumParam708;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam709):
                        var30 = enumParam709;
                    case PreciousLoot(enumParam710):
                        var30 = enumParam710;
                    case Meta(enumParam711):
                        var30 = enumParam711;
                    case Perk(enumParam712):
                        var30 = enumParam712;
                    case Skin(enumParam713):
                        var30 = enumParam713;
                    case Head(enumParam714):
                        var30 = enumParam714;
                    case Aspect(enumParam715):
                        var30 = enumParam715;
                    case BossRushStatueUnlock(enumParam716):
                        var30 = enumParam716;
                }
                item8._itemData = dataItem6.byId.get(var30);
            }
            var95 = item8._itemData;
        }
        var propsRange2: Null<Float> = var95.props.range;
        var var96: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var96 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item9.kind;
                switch (kind8) {
                    case Weapon(enumParam717):
                        var30 = enumParam717;
                    case Active(enumParam718):
                        var30 = enumParam718;
                    case Talisman(enumParam719):
                        var30 = enumParam719;
                    case BagItem(enumParam720):
                        var30 = enumParam720;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam721):
                        var30 = enumParam721;
                    case PreciousLoot(enumParam722):
                        var30 = enumParam722;
                    case Meta(enumParam723):
                        var30 = enumParam723;
                    case Perk(enumParam724):
                        var30 = enumParam724;
                    case Skin(enumParam725):
                        var30 = enumParam725;
                    case Head(enumParam726):
                        var30 = enumParam726;
                    case Aspect(enumParam727):
                        var30 = enumParam727;
                    case BossRushStatueUnlock(enumParam728):
                        var30 = enumParam728;
                }
                item9._itemData = dataItem7.byId.get(var30);
            }
            var96 = item9._itemData;
        }
        var frames_needed: Float = cast(propsRange2, Float) / cast(var96.props.speed, Float);
        var owner7: en.Hero = (cast this.owner : en.Hero);
        var var607: Float = frames_needed / 60.0;
        var var97: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var97 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = item10.kind;
                switch (kind9) {
                    case Weapon(enumParam729):
                        var30 = enumParam729;
                    case Active(enumParam730):
                        var30 = enumParam730;
                    case Talisman(enumParam731):
                        var30 = enumParam731;
                    case BagItem(enumParam732):
                        var30 = enumParam732;
                    case __D_Passive:
                        var30 = null;
                    case Consumable(enumParam733):
                        var30 = enumParam733;
                    case PreciousLoot(enumParam734):
                        var30 = enumParam734;
                    case Meta(enumParam735):
                        var30 = enumParam735;
                    case Perk(enumParam736):
                        var30 = enumParam736;
                    case Skin(enumParam737):
                        var30 = enumParam737;
                    case Head(enumParam738):
                        var30 = enumParam738;
                    case Aspect(enumParam739):
                        var30 = enumParam739;
                    case BossRushStatueUnlock(enumParam740):
                        var30 = enumParam740;
                }
                item10._itemData = dataItem8.byId.get(var30);
            }
            var97 = item10._itemData;
        }
        owner7.setAffectS(22, var607 + cast(var97.props.buff, Float));
        this.isDashing = true;
        if (isBack) {
            Boot.ME.cancelSlowMo();
        }
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).spr.get_anim().stopWithStateAnims();
        (cast this.owner : en.Hero).spr.get_anim().play("dash", null, null);
        if (!this.isBack) {
            (cast this.owner : en.Hero).transformInventoryItem(this.item, null);
            var var12: Boot = Boot.ME;
            var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            var var19: String;
            if (this.item == null) {
                var14 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam140):
                            var19 = enumParam140;
                        case Active(enumParam141):
                            var19 = enumParam141;
                        case Talisman(enumParam142):
                            var19 = enumParam142;
                        case BagItem(enumParam143):
                            var19 = enumParam143;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam144):
                            var19 = enumParam144;
                        case PreciousLoot(enumParam145):
                            var19 = enumParam145;
                        case Meta(enumParam146):
                            var19 = enumParam146;
                        case Perk(enumParam147):
                            var19 = enumParam147;
                        case Skin(enumParam148):
                            var19 = enumParam148;
                        case Head(enumParam149):
                            var19 = enumParam149;
                        case Aspect(enumParam150):
                            var19 = enumParam150;
                        case BossRushStatueUnlock(enumParam151):
                            var19 = enumParam151;
                    }
                    item3._itemData = dataItem.byId.get(var19);
                }
                var14 = item3._itemData;
            }
            var commonPropsAutoTransformAfter: Null<Float> = var14.commonProps.autoTransformAfter;
            var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var24 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam152):
                            var19 = enumParam152;
                        case Active(enumParam153):
                            var19 = enumParam153;
                        case Talisman(enumParam154):
                            var19 = enumParam154;
                        case BagItem(enumParam155):
                            var19 = enumParam155;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam156):
                            var19 = enumParam156;
                        case PreciousLoot(enumParam157):
                            var19 = enumParam157;
                        case Meta(enumParam158):
                            var19 = enumParam158;
                        case Perk(enumParam159):
                            var19 = enumParam159;
                        case Skin(enumParam160):
                            var19 = enumParam160;
                        case Head(enumParam161):
                            var19 = enumParam161;
                        case Aspect(enumParam162):
                            var19 = enumParam162;
                        case BossRushStatueUnlock(enumParam163):
                            var19 = enumParam163;
                    }
                    item4._itemData = dataItem2.byId.get(var19);
                }
                var24 = item4._itemData;
            }
            var12.slowMo(cast(commonPropsAutoTransformAfter, Float), cast(var24.props.speed2, Float), true, null);
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var var32: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var32 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam164):
                            var19 = enumParam164;
                        case Active(enumParam165):
                            var19 = enumParam165;
                        case Talisman(enumParam166):
                            var19 = enumParam166;
                        case BagItem(enumParam167):
                            var19 = enumParam167;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam168):
                            var19 = enumParam168;
                        case PreciousLoot(enumParam169):
                            var19 = enumParam169;
                        case Meta(enumParam170):
                            var19 = enumParam170;
                        case Perk(enumParam171):
                            var19 = enumParam171;
                        case Skin(enumParam172):
                            var19 = enumParam172;
                        case Head(enumParam173):
                            var19 = enumParam173;
                        case Aspect(enumParam174):
                            var19 = enumParam174;
                        case BossRushStatueUnlock(enumParam175):
                            var19 = enumParam175;
                    }
                    item5._itemData = dataItem3.byId.get(var19);
                }
                var32 = item5._itemData;
            }
            var var123: Float = Math.ffloor(cast(var32.commonProps.autoTransformAfter, Float) * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1946157056);
            if (get2 != null && var123 < get2.frames && false) {
            } else {
                if (var123 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var123;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(-1946157056, var123);
                        cd2.fastCheck.set(-1946157056, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function endDash(): Void {
        var owner2: Entity = this.owner;
        owner2.dx *= 0.3;
        this.isDashing = false;
        (cast this.owner : en.Hero).removeAllAffects(13);
        if (this.isBack) {
            var owner3: Entity = this.owner;
            if (owner3.collisionMode != CollisionMode.Ladder && owner3.collisionMode != CollisionMode.WallGrab) {
                this.owner.hasGravity = true;
            }
            (cast this.owner : en.Hero).removeAllAffects(4);
        }
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (!this.isDashing) {
            return;
        }
        var owner2: Entity = this.owner;
        var var64: Float = this.startX - (owner2.cx + owner2.xr) * 24.0;
        var owner3: Entity = this.owner;
        var var71: Float = this.prevX - (owner3.cx + owner3.xr) * 24.0;
        var w: Float = Math.min((var64 < 0.0 ? -var64 : var64), (var71 < 0.0 ? -var71 : var71)) + 24.0;
        var dashHitArea: tool.Area = new tool.Area(w, (cast this.owner : en.Hero).bodyHei * 24.0);
        dashHitArea.setRelativePos(this.owner, -(w / 2.0) + 12.0, 0.0);
        var owner5: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var var87: tool.Team = owner5._team;
            e = var87.opponentsIterator.reset(var87);
        }
        var var47: String;
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var93: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (dashHitArea.isCircle) {
                        var var96: Float;
                        if (dashHitArea.relativeTo == null) {
                            var96 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo2: Entity;
                            dashHitAreaRelativeTo2 = dashHitArea.relativeTo;
                            var cx2: Int;
                            cx2 = dashHitAreaRelativeTo2.cx;
                            var cx3: Float;
                            cx3 = dashHitAreaRelativeTo2.cx;
                            var xr2: Float;
                            xr2 = dashHitAreaRelativeTo2.xr;
                            var var103: Float;
                            var103 = (cx3 + dashHitAreaRelativeTo2.xr) * 24.0;
                            var dashHitAreaRelativeTo: Entity;
                            dashHitAreaRelativeTo = dashHitArea.relativeTo;
                            var96 = var103 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var112: Float;
                        var112 = (e1Cx2 + e1.xr) * 24.0;
                        var e1Radius: Float;
                        e1Radius = e1.radius;
                        var var114: Float;
                        var114 = var112 - e1.radius;
                        var dashHitAreaWidPx: Float;
                        dashHitAreaWidPx = dashHitArea.widPx;
                        var var27: Bool;
                        if (var96 >= var114 - dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var125: Float;
                            if (dashHitArea.relativeTo == null) {
                                var125 = dashHitArea.x;
                            } else {
                                var dashHitAreaRelativeTo3: Entity;
                                dashHitAreaRelativeTo3 = dashHitArea.relativeTo;
                                var cx4: Int;
                                cx4 = dashHitAreaRelativeTo3.cx;
                                var cx5: Float;
                                cx5 = dashHitAreaRelativeTo3.cx;
                                var xr3: Float;
                                xr3 = dashHitAreaRelativeTo3.xr;
                                var var132: Float;
                                var132 = (cx5 + dashHitAreaRelativeTo3.xr) * 24.0;
                                var dashHitAreaRelativeTo4: Entity;
                                dashHitAreaRelativeTo4 = dashHitArea.relativeTo;
                                var125 = var132 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var e1Cx3: Int;
                            e1Cx3 = e1.cx;
                            var e1Cx4: Float;
                            e1Cx4 = e1.cx;
                            var e1Xr2: Float;
                            e1Xr2 = e1.xr;
                            var var143: Float;
                            var143 = (e1Cx4 + e1.xr) * 24.0;
                            var e1Radius2: Float;
                            e1Radius2 = e1.radius;
                            var var145: Float;
                            var145 = var143 + e1.radius;
                            var dashHitAreaWidPx2: Float;
                            dashHitAreaWidPx2 = dashHitArea.widPx;
                            var27 = var125 < var145 + dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var27 = false;
                        }
                        var var31: Bool;
                        if (var27) {
                            var var156: Float;
                            if (dashHitArea.relativeTo == null) {
                                var156 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo5: Entity;
                                dashHitAreaRelativeTo5 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo6: Entity;
                                    dashHitAreaRelativeTo6 = dashHitArea.relativeTo;
                                    var cy2: Int;
                                    cy2 = dashHitAreaRelativeTo6.cy;
                                    var cy3: Float;
                                    cy3 = dashHitAreaRelativeTo6.cy;
                                    var yr2: Float;
                                    yr2 = dashHitAreaRelativeTo6.yr;
                                    var var169: Float;
                                    var169 = (cy3 + dashHitAreaRelativeTo6.yr) * 24.0;
                                    var dashHitAreaRelativeTo7: Entity;
                                    dashHitAreaRelativeTo7 = dashHitArea.relativeTo;
                                    var156 = var169 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo8: Entity;
                                    dashHitAreaRelativeTo8 = dashHitArea.relativeTo;
                                    var cy4: Int;
                                    cy4 = dashHitAreaRelativeTo8.cy;
                                    var cy5: Float;
                                    cy5 = dashHitAreaRelativeTo8.cy;
                                    var yr3: Float;
                                    yr3 = dashHitAreaRelativeTo8.yr;
                                    var var182: Float;
                                    var182 = (cy5 + dashHitAreaRelativeTo8.yr) * 24.0;
                                    var hei2: Float;
                                    hei2 = dashHitAreaRelativeTo8.hei;
                                    var156 = var182 - dashHitAreaRelativeTo8.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy: Int;
                            e1Cy = e1.cy;
                            var e1Cy2: Float;
                            e1Cy2 = e1.cy;
                            var e1Yr: Float;
                            e1Yr = e1.yr;
                            var var193: Float;
                            var193 = (e1Cy2 + e1.yr) * 24.0;
                            var e1Hei: Float;
                            e1Hei = e1.hei;
                            var var197: Float;
                            var197 = var193 - e1.hei * 0.5;
                            var e1Hei2: Float;
                            e1Hei2 = e1.hei;
                            var var201: Float;
                            var201 = var197 - e1.hei * 0.5;
                            var dashHitAreaWidPx3: Float;
                            dashHitAreaWidPx3 = dashHitArea.widPx;
                            var31 = var156 >= var201 - dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var31 = false;
                        }
                        if (var31) {
                            var var213: Float;
                            if (dashHitArea.relativeTo == null) {
                                var213 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo9: Entity;
                                dashHitAreaRelativeTo9 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo10: Entity;
                                    dashHitAreaRelativeTo10 = dashHitArea.relativeTo;
                                    var cy6: Int;
                                    cy6 = dashHitAreaRelativeTo10.cy;
                                    var cy7: Float;
                                    cy7 = dashHitAreaRelativeTo10.cy;
                                    var yr4: Float;
                                    yr4 = dashHitAreaRelativeTo10.yr;
                                    var var229: Float;
                                    var229 = (cy7 + dashHitAreaRelativeTo10.yr) * 24.0;
                                    var dashHitAreaRelativeTo11: Entity;
                                    dashHitAreaRelativeTo11 = dashHitArea.relativeTo;
                                    var213 = var229 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo12: Entity;
                                    dashHitAreaRelativeTo12 = dashHitArea.relativeTo;
                                    var cy8: Int;
                                    cy8 = dashHitAreaRelativeTo12.cy;
                                    var cy9: Float;
                                    cy9 = dashHitAreaRelativeTo12.cy;
                                    var yr5: Float;
                                    yr5 = dashHitAreaRelativeTo12.yr;
                                    var var242: Float;
                                    var242 = (cy9 + dashHitAreaRelativeTo12.yr) * 24.0;
                                    var hei3: Float;
                                    hei3 = dashHitAreaRelativeTo12.hei;
                                    var213 = var242 - dashHitAreaRelativeTo12.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy3: Int;
                            e1Cy3 = e1.cy;
                            var e1Cy4: Float;
                            e1Cy4 = e1.cy;
                            var e1Yr2: Float;
                            e1Yr2 = e1.yr;
                            var var253: Float;
                            var253 = (e1Cy4 + e1.yr) * 24.0;
                            var e1Hei3: Float;
                            e1Hei3 = e1.hei;
                            var var257: Float;
                            var257 = var253 - e1.hei * 0.5;
                            var e1Hei4: Float;
                            e1Hei4 = e1.hei;
                            var var261: Float;
                            var261 = var257 + e1.hei * 0.5;
                            var dashHitAreaWidPx4: Float;
                            dashHitAreaWidPx4 = dashHitArea.widPx;
                            var93 = var213 < var261 + dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var93 = false;
                        }
                    } else {
                        var var275: Float;
                        if (dashHitArea.relativeTo == null) {
                            var275 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo13: Entity;
                            dashHitAreaRelativeTo13 = dashHitArea.relativeTo;
                            var cx6: Int;
                            cx6 = dashHitAreaRelativeTo13.cx;
                            var cx7: Float;
                            cx7 = dashHitAreaRelativeTo13.cx;
                            var xr4: Float;
                            xr4 = dashHitAreaRelativeTo13.xr;
                            var var282: Float;
                            var282 = (cx7 + dashHitAreaRelativeTo13.xr) * 24.0;
                            var dashHitAreaRelativeTo14: Entity;
                            dashHitAreaRelativeTo14 = dashHitArea.relativeTo;
                            var275 = var282 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var e1Cx5: Int;
                        e1Cx5 = e1.cx;
                        var e1Cx6: Float;
                        e1Cx6 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var var293: Float;
                        var293 = (e1Cx6 + e1.xr) * 24.0;
                        var e1Radius3: Float;
                        e1Radius3 = e1.radius;
                        var var295: Float;
                        var295 = var293 - e1.radius;
                        var dashHitAreaWidPx5: Float;
                        dashHitAreaWidPx5 = dashHitArea.widPx;
                        var var326: Bool;
                        if (var275 >= var295 - dashHitArea.widPx * 0.5) {
                            var var301: Float;
                            if (dashHitArea.relativeTo == null) {
                                var301 = dashHitArea.x;
                            } else {
                                var dashHitAreaRelativeTo15: Entity;
                                dashHitAreaRelativeTo15 = dashHitArea.relativeTo;
                                var cx8: Int;
                                cx8 = dashHitAreaRelativeTo15.cx;
                                var cx9: Float;
                                cx9 = dashHitAreaRelativeTo15.cx;
                                var xr5: Float;
                                xr5 = dashHitAreaRelativeTo15.xr;
                                var var308: Float;
                                var308 = (cx9 + dashHitAreaRelativeTo15.xr) * 24.0;
                                var dashHitAreaRelativeTo16: Entity;
                                dashHitAreaRelativeTo16 = dashHitArea.relativeTo;
                                var301 = var308 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var e1Cx7: Int;
                            e1Cx7 = e1.cx;
                            var e1Cx8: Float;
                            e1Cx8 = e1.cx;
                            var e1Xr4: Float;
                            e1Xr4 = e1.xr;
                            var var319: Float;
                            var319 = (e1Cx8 + e1.xr) * 24.0;
                            var e1Radius4: Float;
                            e1Radius4 = e1.radius;
                            var var321: Float;
                            var321 = var319 + e1.radius;
                            var dashHitAreaWidPx6: Float;
                            dashHitAreaWidPx6 = dashHitArea.widPx;
                            var326 = var301 < var321 + dashHitArea.widPx * 0.5;
                        } else {
                            var326 = false;
                        }
                        var var381: Bool;
                        if (var326) {
                            var var328: Float;
                            if (dashHitArea.relativeTo == null) {
                                var328 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo17: Entity;
                                dashHitAreaRelativeTo17 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo18: Entity;
                                    dashHitAreaRelativeTo18 = dashHitArea.relativeTo;
                                    var cy10: Int;
                                    cy10 = dashHitAreaRelativeTo18.cy;
                                    var cy11: Float;
                                    cy11 = dashHitAreaRelativeTo18.cy;
                                    var yr6: Float;
                                    yr6 = dashHitAreaRelativeTo18.yr;
                                    var var344: Float;
                                    var344 = (cy11 + dashHitAreaRelativeTo18.yr) * 24.0;
                                    var dashHitAreaRelativeTo19: Entity;
                                    dashHitAreaRelativeTo19 = dashHitArea.relativeTo;
                                    var328 = var344 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo20: Entity;
                                    dashHitAreaRelativeTo20 = dashHitArea.relativeTo;
                                    var cy12: Int;
                                    cy12 = dashHitAreaRelativeTo20.cy;
                                    var cy13: Float;
                                    cy13 = dashHitAreaRelativeTo20.cy;
                                    var yr7: Float;
                                    yr7 = dashHitAreaRelativeTo20.yr;
                                    var var357: Float;
                                    var357 = (cy13 + dashHitAreaRelativeTo20.yr) * 24.0;
                                    var hei4: Float;
                                    hei4 = dashHitAreaRelativeTo20.hei;
                                    var328 = var357 - dashHitAreaRelativeTo20.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy5: Int;
                            e1Cy5 = e1.cy;
                            var e1Cy6: Float;
                            e1Cy6 = e1.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e1.yr;
                            var var368: Float;
                            var368 = (e1Cy6 + e1.yr) * 24.0;
                            var e1Hei5: Float;
                            e1Hei5 = e1.hei;
                            var var372: Float;
                            var372 = var368 - e1.hei * 0.5;
                            var e1Hei6: Float;
                            e1Hei6 = e1.hei;
                            var var376: Float;
                            var376 = var372 - e1.hei * 0.5;
                            var dashHitAreaHeiPx: Float;
                            dashHitAreaHeiPx = dashHitArea.heiPx;
                            var381 = var328 >= var376 - dashHitArea.heiPx * 0.5;
                        } else {
                            var381 = false;
                        }
                        if (var381) {
                            var var383: Float;
                            if (dashHitArea.relativeTo == null) {
                                var383 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo21: Entity;
                                dashHitAreaRelativeTo21 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo22: Entity;
                                    dashHitAreaRelativeTo22 = dashHitArea.relativeTo;
                                    var cy14: Int;
                                    cy14 = dashHitAreaRelativeTo22.cy;
                                    var cy15: Float;
                                    cy15 = dashHitAreaRelativeTo22.cy;
                                    var yr8: Float;
                                    yr8 = dashHitAreaRelativeTo22.yr;
                                    var var399: Float;
                                    var399 = (cy15 + dashHitAreaRelativeTo22.yr) * 24.0;
                                    var dashHitAreaRelativeTo23: Entity;
                                    dashHitAreaRelativeTo23 = dashHitArea.relativeTo;
                                    var383 = var399 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo24: Entity;
                                    dashHitAreaRelativeTo24 = dashHitArea.relativeTo;
                                    var cy16: Int;
                                    cy16 = dashHitAreaRelativeTo24.cy;
                                    var cy17: Float;
                                    cy17 = dashHitAreaRelativeTo24.cy;
                                    var yr9: Float;
                                    yr9 = dashHitAreaRelativeTo24.yr;
                                    var var412: Float;
                                    var412 = (cy17 + dashHitAreaRelativeTo24.yr) * 24.0;
                                    var hei5: Float;
                                    hei5 = dashHitAreaRelativeTo24.hei;
                                    var383 = var412 - dashHitAreaRelativeTo24.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy7: Int;
                            e1Cy7 = e1.cy;
                            var e1Cy8: Float;
                            e1Cy8 = e1.cy;
                            var e1Yr4: Float;
                            e1Yr4 = e1.yr;
                            var var423: Float;
                            var423 = (e1Cy8 + e1.yr) * 24.0;
                            var e1Hei7: Float;
                            e1Hei7 = e1.hei;
                            var var427: Float;
                            var427 = var423 - e1.hei * 0.5;
                            var e1Hei8: Float;
                            e1Hei8 = e1.hei;
                            var var431: Float;
                            var431 = var427 + e1.hei * 0.5;
                            var dashHitAreaHeiPx2: Float;
                            dashHitAreaHeiPx2 = dashHitArea.heiPx;
                            var93 = var383 < var431 + dashHitArea.heiPx * 0.5;
                        } else {
                            var93 = false;
                        }
                    }
                } else {
                    if (dashHitArea.isCircle) {
                        var var441: Float;
                        if (dashHitArea.relativeTo == null) {
                            var441 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo25: Entity;
                            dashHitAreaRelativeTo25 = dashHitArea.relativeTo;
                            var cx10: Int;
                            cx10 = dashHitAreaRelativeTo25.cx;
                            var cx11: Float;
                            cx11 = dashHitAreaRelativeTo25.cx;
                            var xr6: Float;
                            xr6 = dashHitAreaRelativeTo25.xr;
                            var var446: Float;
                            var446 = cx11 + dashHitAreaRelativeTo25.xr;
                            var dashHitAreaRelativeTo26: Entity;
                            dashHitAreaRelativeTo26 = dashHitArea.relativeTo;
                            var441 = var446 * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var var457: Float;
                        if (dashHitArea.relativeTo == null) {
                            var457 = dashHitArea.y;
                        } else {
                            var dashHitAreaRelativeTo27: Entity;
                            dashHitAreaRelativeTo27 = dashHitArea.relativeTo;
                            if (dashHitArea.relativeTo.affects[0].length > 0) {
                                var dashHitAreaRelativeTo28: Entity;
                                dashHitAreaRelativeTo28 = dashHitArea.relativeTo;
                                var cy18: Int;
                                cy18 = dashHitAreaRelativeTo28.cy;
                                var cy19: Float;
                                cy19 = dashHitAreaRelativeTo28.cy;
                                var yr10: Float;
                                yr10 = dashHitAreaRelativeTo28.yr;
                                var var471: Float;
                                var471 = cy19 + dashHitAreaRelativeTo28.yr;
                                var dashHitAreaRelativeTo29: Entity;
                                dashHitAreaRelativeTo29 = dashHitArea.relativeTo;
                                var457 = var471 * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo30: Entity;
                                dashHitAreaRelativeTo30 = dashHitArea.relativeTo;
                                var cy20: Int;
                                cy20 = dashHitAreaRelativeTo30.cy;
                                var cy21: Float;
                                cy21 = dashHitAreaRelativeTo30.cy;
                                var yr11: Float;
                                yr11 = dashHitAreaRelativeTo30.yr;
                                var var485: Float;
                                var485 = cy21 + dashHitAreaRelativeTo30.yr;
                                var hei6: Float;
                                hei6 = dashHitAreaRelativeTo30.hei;
                                var457 = var485 * 24.0 - dashHitAreaRelativeTo30.hei * 0.5 + dashHitArea.y;
                            }
                        }
                        var e1Cx9: Int;
                        e1Cx9 = e1.cx;
                        var e1Cx10: Float;
                        e1Cx10 = e1.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e1.xr;
                        var var499: Float;
                        var499 = (e1Cx10 + e1.xr) * 24.0;
                        var e1Cy9: Int;
                        e1Cy9 = e1.cy;
                        var e1Cy10: Float;
                        e1Cy10 = e1.cy;
                        var e1Yr5: Float;
                        e1Yr5 = e1.yr;
                        var var505: Float;
                        var505 = (e1Cy10 + e1.yr) * 24.0;
                        var e1Hei9: Float;
                        e1Hei9 = e1.hei;
                        var var509: Float;
                        var509 = var505 - e1.hei * 0.5;
                        var dashHitAreaWidPx7: Float;
                        dashHitAreaWidPx7 = dashHitArea.widPx;
                        var var522: Float;
                        var522 = dashHitArea.widPx / 24.0 * 24.0 * 0.5;
                        var e1Radius5: Float;
                        e1Radius5 = e1.radius;
                        var var524: Float;
                        var524 = var522 + e1.radius;
                        var dashHitAreaWidPx8: Float;
                        dashHitAreaWidPx8 = dashHitArea.widPx;
                        var var526: Float;
                        var526 = dashHitArea.widPx / 24.0;
                        var e1Radius6: Float;
                        e1Radius6 = e1.radius;
                        var93 = (var441 - var499) * (var441 - var499) + (var457 - var509) * (var457 - var509) <= var524 * (var526 * 24.0 * 0.5 + e1.radius);
                    } else {
                        var var537: Float;
                        if (dashHitArea.relativeTo == null) {
                            var537 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo31: Entity;
                            dashHitAreaRelativeTo31 = dashHitArea.relativeTo;
                            var cx12: Int;
                            cx12 = dashHitAreaRelativeTo31.cx;
                            var cx13: Float;
                            cx13 = dashHitAreaRelativeTo31.cx;
                            var xr7: Float;
                            xr7 = dashHitAreaRelativeTo31.xr;
                            var var542: Float;
                            var542 = cx13 + dashHitAreaRelativeTo31.xr;
                            var dashHitAreaRelativeTo32: Entity;
                            dashHitAreaRelativeTo32 = dashHitArea.relativeTo;
                            var537 = var542 * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var e1Cx11: Int;
                        e1Cx11 = e1.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e1.cx;
                        var e1Xr6: Float;
                        e1Xr6 = e1.xr;
                        var var556: Float;
                        var556 = (e1Cx12 + e1.xr) * 24.0;
                        var dashHitAreaWidPx9: Float;
                        dashHitAreaWidPx9 = dashHitArea.widPx;
                        var var560: Float;
                        var560 = var537 - dashHitArea.widPx * 0.5;
                        var e1Radius7: Float;
                        e1Radius7 = e1.radius;
                        var var595: Bool;
                        if (var556 >= var560 - e1.radius * 0.75) {
                            var var567: Float;
                            if (dashHitArea.relativeTo == null) {
                                var567 = dashHitArea.x;
                            } else {
                                var dashHitAreaRelativeTo33: Entity;
                                dashHitAreaRelativeTo33 = dashHitArea.relativeTo;
                                var cx14: Int;
                                cx14 = dashHitAreaRelativeTo33.cx;
                                var cx15: Float;
                                cx15 = dashHitAreaRelativeTo33.cx;
                                var xr8: Float;
                                xr8 = dashHitAreaRelativeTo33.xr;
                                var var572: Float;
                                var572 = cx15 + dashHitAreaRelativeTo33.xr;
                                var dashHitAreaRelativeTo34: Entity;
                                dashHitAreaRelativeTo34 = dashHitArea.relativeTo;
                                var567 = var572 * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var e1Cx13: Int;
                            e1Cx13 = e1.cx;
                            var e1Cx14: Float;
                            e1Cx14 = e1.cx;
                            var e1Xr7: Float;
                            e1Xr7 = e1.xr;
                            var var584: Float;
                            var584 = e1Cx14 + e1.xr;
                            var dashHitAreaWidPx10: Float;
                            dashHitAreaWidPx10 = dashHitArea.widPx;
                            var var590: Float;
                            var590 = var567 + dashHitArea.widPx * 0.5;
                            var e1Radius8: Float;
                            e1Radius8 = e1.radius;
                            var595 = var584 * 24.0 < var590 + e1.radius * 0.75;
                        } else {
                            var595 = false;
                        }
                        var var653: Bool;
                        if (var595) {
                            var var598: Float;
                            if (dashHitArea.relativeTo == null) {
                                var598 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo35: Entity;
                                dashHitAreaRelativeTo35 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo36: Entity;
                                    dashHitAreaRelativeTo36 = dashHitArea.relativeTo;
                                    var cy22: Int;
                                    cy22 = dashHitAreaRelativeTo36.cy;
                                    var cy23: Float;
                                    cy23 = dashHitAreaRelativeTo36.cy;
                                    var yr12: Float;
                                    yr12 = dashHitAreaRelativeTo36.yr;
                                    var var612: Float;
                                    var612 = cy23 + dashHitAreaRelativeTo36.yr;
                                    var dashHitAreaRelativeTo37: Entity;
                                    dashHitAreaRelativeTo37 = dashHitArea.relativeTo;
                                    var598 = var612 * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo38: Entity;
                                    dashHitAreaRelativeTo38 = dashHitArea.relativeTo;
                                    var cy24: Int;
                                    cy24 = dashHitAreaRelativeTo38.cy;
                                    var cy25: Float;
                                    cy25 = dashHitAreaRelativeTo38.cy;
                                    var yr13: Float;
                                    yr13 = dashHitAreaRelativeTo38.yr;
                                    var var626: Float;
                                    var626 = cy25 + dashHitAreaRelativeTo38.yr;
                                    var hei7: Float;
                                    hei7 = dashHitAreaRelativeTo38.hei;
                                    var598 = var626 * 24.0 - dashHitAreaRelativeTo38.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy11: Int;
                            e1Cy11 = e1.cy;
                            var e1Cy12: Float;
                            e1Cy12 = e1.cy;
                            var e1Yr6: Float;
                            e1Yr6 = e1.yr;
                            var var640: Float;
                            var640 = (e1Cy12 + e1.yr) * 24.0;
                            var e1Hei10: Float;
                            e1Hei10 = e1.hei;
                            var var644: Float;
                            var644 = var640 - e1.hei * 0.5;
                            var dashHitAreaHeiPx3: Float;
                            dashHitAreaHeiPx3 = dashHitArea.heiPx;
                            var var648: Float;
                            var648 = var598 - dashHitArea.heiPx * 0.5;
                            var e1Radius9: Float;
                            e1Radius9 = e1.radius;
                            var653 = var644 >= var648 - e1.radius * 0.75;
                        } else {
                            var653 = false;
                        }
                        if (var653) {
                            var var656: Float;
                            if (dashHitArea.relativeTo == null) {
                                var656 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo39: Entity;
                                dashHitAreaRelativeTo39 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo40: Entity;
                                    dashHitAreaRelativeTo40 = dashHitArea.relativeTo;
                                    var cy26: Int;
                                    cy26 = dashHitAreaRelativeTo40.cy;
                                    var cy27: Float;
                                    cy27 = dashHitAreaRelativeTo40.cy;
                                    var yr14: Float;
                                    yr14 = dashHitAreaRelativeTo40.yr;
                                    var var670: Float;
                                    var670 = cy27 + dashHitAreaRelativeTo40.yr;
                                    var dashHitAreaRelativeTo41: Entity;
                                    dashHitAreaRelativeTo41 = dashHitArea.relativeTo;
                                    var656 = var670 * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo42: Entity;
                                    dashHitAreaRelativeTo42 = dashHitArea.relativeTo;
                                    var cy28: Int;
                                    cy28 = dashHitAreaRelativeTo42.cy;
                                    var cy29: Float;
                                    cy29 = dashHitAreaRelativeTo42.cy;
                                    var yr15: Float;
                                    yr15 = dashHitAreaRelativeTo42.yr;
                                    var var684: Float;
                                    var684 = cy29 + dashHitAreaRelativeTo42.yr;
                                    var hei8: Float;
                                    hei8 = dashHitAreaRelativeTo42.hei;
                                    var656 = var684 * 24.0 - dashHitAreaRelativeTo42.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy13: Int;
                            e1Cy13 = e1.cy;
                            var e1Cy14: Float;
                            e1Cy14 = e1.cy;
                            var e1Yr7: Float;
                            e1Yr7 = e1.yr;
                            var var698: Float;
                            var698 = (e1Cy14 + e1.yr) * 24.0;
                            var e1Hei11: Float;
                            e1Hei11 = e1.hei;
                            var var702: Float;
                            var702 = var698 - e1.hei * 0.5;
                            var dashHitAreaHeiPx4: Float;
                            dashHitAreaHeiPx4 = dashHitArea.heiPx;
                            var var706: Float;
                            var706 = var656 + dashHitArea.heiPx * 0.5;
                            var e1Radius10: Float;
                            e1Radius10 = e1.radius;
                            var93 = var702 < var706 + e1.radius * 0.75;
                        } else {
                            var93 = false;
                        }
                    }
                }
            } else {
                var93 = false;
            }
            if (var93 && (!this.isBack && !e1.cd.fastCheck.exists(-1944059904 | (this.item.permanentId & 2097151)) || this.isBack && !e1.cd.fastCheck.exists(-1941962752 | (this.item.permanentId & 2097151)))) {
                if (this.isBack) {
                    var e1Cd2: tool.Cooldown;
                    e1Cd2 = e1.cd;
                    var item3: tool.InventItem;
                    item3 = this.item;
                    var var736: Int;
                    var736 = -1941962752 | (this.item.permanentId & 2097151);
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    var var742: Float;
                    var742 = Math.ffloor(e1.cd.baseFps * 1000.0) / 1000.0;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                    fastCheck2 = e1Cd2.fastCheck;
                    var get2: tool.Cooldown.CdInst;
                    get2 = e1Cd2.fastCheck.get(var736);
                    if (get2 != null && var742 < get2.frames && false) {
                    } else {
                        if (var742 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                var cdList2: Array<tool.Cooldown.CdInst>;
                                cdList2 = cast e1Cd2.cdList;
                                e1Cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var742;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(var736, var742);
                                var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                                fastCheck3 = e1Cd2.fastCheck;
                                e1Cd2.fastCheck.set(var736, cdInst);
                                e1Cd2.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    var e1Cd3: tool.Cooldown;
                    e1Cd3 = e1.cd;
                    var item4: tool.InventItem;
                    item4 = this.item;
                    var var763: Int;
                    var763 = -1944059904 | (this.item.permanentId & 2097151);
                    var e1Cd4: tool.Cooldown;
                    e1Cd4 = e1.cd;
                    var var770: Float;
                    var770 = Math.ffloor(e1.cd.baseFps * 1000.0) / 1000.0;
                    var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                    fastCheck4 = e1Cd3.fastCheck;
                    var get3: tool.Cooldown.CdInst;
                    get3 = e1Cd3.fastCheck.get(var763);
                    if (get3 != null && var770 < get3.frames && false) {
                    } else {
                        if (var770 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                var cdList3: Array<tool.Cooldown.CdInst>;
                                cdList3 = cast e1Cd3.cdList;
                                e1Cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var770;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(var763, var770);
                                var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                                fastCheck5 = e1Cd3.fastCheck;
                                e1Cd3.fastCheck.set(var763, cdInst2);
                                e1Cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                }
                e1.cancelVelocities();
                var owner6: Entity = this.owner;
                var item5: tool.InventItem = this.item;
                var var42: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var42 = null;
                } else {
                    var item6: tool.InventItem;
                    item6 = this.item;
                    if (item6._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item6.kind;
                        switch (kind2) {
                            case Weapon(enumParam991):
                                var47 = enumParam991;
                            case Active(enumParam992):
                                var47 = enumParam992;
                            case Talisman(enumParam993):
                                var47 = enumParam993;
                            case BagItem(enumParam994):
                                var47 = enumParam994;
                            case __D_Passive:
                                var47 = null;
                            case Consumable(enumParam995):
                                var47 = enumParam995;
                            case PreciousLoot(enumParam996):
                                var47 = enumParam996;
                            case Meta(enumParam997):
                                var47 = enumParam997;
                            case Perk(enumParam998):
                                var47 = enumParam998;
                            case Skin(enumParam999):
                                var47 = enumParam999;
                            case Head(enumParam1000):
                                var47 = enumParam1000;
                            case Aspect(enumParam1001):
                                var47 = enumParam1001;
                            case BossRushStatueUnlock(enumParam1002):
                                var47 = enumParam1002;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem.byId;
                        item6._itemData = dataItem.byId.get(var47);
                    }
                    var42 = item6._itemData;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var42.props;
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner6, item5, var42.props.power);
                atk.addTag(14);
                atk.addTag(7);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        var var819: Bool;
        if (this.owner._level != null) {
            var var54: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var819 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var819 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var54 != null) {
                        var819 = infosFlagsProps.gameplayFlags & 1 << cast(var54, Int) != 0;
                    } else {
                        if (null != null) {
                            var819 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var819 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var819 = false;
        }
        if (var819) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner4: Entity;
                owner4 = this.owner;
                if (entity.cx == this.owner.cx + this.dir && entity.cy == this.owner.cy) {
                    var owner7: Entity;
                    owner7 = this.owner;
                    var owner8: en.Hero;
                    owner8 = (cast this.owner : en.Hero);
                    var var861: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var861 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem2 = Data.item;
                            var kind3: tool.InventItemKind;
                            kind3 = item7.kind;
                            switch (kind3) {
                                case Weapon(enumParam1003):
                                    var47 = enumParam1003;
                                case Active(enumParam1004):
                                    var47 = enumParam1004;
                                case Talisman(enumParam1005):
                                    var47 = enumParam1005;
                                case BagItem(enumParam1006):
                                    var47 = enumParam1006;
                                case __D_Passive:
                                    var47 = null;
                                case Consumable(enumParam1007):
                                    var47 = enumParam1007;
                                case PreciousLoot(enumParam1008):
                                    var47 = enumParam1008;
                                case Meta(enumParam1009):
                                    var47 = enumParam1009;
                                case Perk(enumParam1010):
                                    var47 = enumParam1010;
                                case Skin(enumParam1011):
                                    var47 = enumParam1011;
                                case Head(enumParam1012):
                                    var47 = enumParam1012;
                                case Aspect(enumParam1013):
                                    var47 = enumParam1013;
                                case BossRushStatueUnlock(enumParam1014):
                                    var47 = enumParam1014;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem2.byId;
                            item7._itemData = dataItem2.byId.get(var47);
                        }
                        var861 = item7._itemData;
                    }
                    var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props3 = var861.props;
                    tool.atk.AttackUtils.createFromHeroAndHit(owner8, var861.props.power, null, entity);
                }
            }
        }
        var owner9: Entity = this.owner;
        var var895: Float = this.startX - (owner9.cx + owner9.xr) * 24.0;
        var left_to_dash: Float = this.range * 24.0 - (var895 < 0.0 ? -var895 : var895);
        var dir2: Int = this.dir;
        var var903: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var903 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item8.kind;
                switch (kind4) {
                    case Weapon(enumParam1015):
                        var47 = enumParam1015;
                    case Active(enumParam1016):
                        var47 = enumParam1016;
                    case Talisman(enumParam1017):
                        var47 = enumParam1017;
                    case BagItem(enumParam1018):
                        var47 = enumParam1018;
                    case __D_Passive:
                        var47 = null;
                    case Consumable(enumParam1019):
                        var47 = enumParam1019;
                    case PreciousLoot(enumParam1020):
                        var47 = enumParam1020;
                    case Meta(enumParam1021):
                        var47 = enumParam1021;
                    case Perk(enumParam1022):
                        var47 = enumParam1022;
                    case Skin(enumParam1023):
                        var47 = enumParam1023;
                    case Head(enumParam1024):
                        var47 = enumParam1024;
                    case Aspect(enumParam1025):
                        var47 = enumParam1025;
                    case BossRushStatueUnlock(enumParam1026):
                        var47 = enumParam1026;
                }
                item8._itemData = dataItem3.byId.get(var47);
            }
            var903 = item8._itemData;
        }
        var min2: Float = Math.min(cast(var903.props.speed, Float), left_to_dash / 24.0);
        this.owner.dx = dir2 * min2;
        this.owner.dy = 0.0;
        var ownerCy: Int = this.owner.cy;
        if (this.startCY < ownerCy) {
            this.owner.cy = this.startCY;
            this.owner.yr = 1.0;
        }
        var ownerDx: Float = this.owner.dx;
        if ((ownerDx < 0.0 ? -ownerDx : ownerDx) <= 0.1) {
            this.endDash();
        }
        super.fixedUpdate();
        var owner10: Entity = this.owner;
        var var957: Float = this.prevX - (owner10.cx + owner10.xr) * 24.0;
        var movedThisFrame: Bool = (var957 < 0.0 ? -var957 : var957) > 0.1;
        if (!movedThisFrame && this.didntMoveLastFrame || this.owner.dx == 0.0 || this.owner.isUnconscious() || this.owner.bdx != 0.0 || this.owner.bdy != 0.0) {
            this.endDash();
        }
        if (!movedThisFrame && !this.didntMoveLastFrame) {
            this.didntMoveLastFrame = true;
        } else {
            if (movedThisFrame && this.didntMoveLastFrame) {
                this.didntMoveLastFrame = false;
            }
        }
        var owner11: Entity = this.owner;
        this.prevX = (owner11.cx + owner11.xr) * 24.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.isDashing) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var37: Float = 0.01 * this.cd.baseFps;
        var var10: Bool;
        if (cd2.fastCheck.exists(-1939865600)) {
            var10 = true;
        } else {
            var var11: Float = Math.ffloor(var37 * 1000.0);
            var11 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1939865600);
            if (get2 != null && var11 < get2.frames && false) {
            } else {
                if (var11 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var11;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(-1939865600, var11);
                        cd2.fastCheck.set(-1939865600, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            tool.OnionSkin.fromEntity((cast this.owner : en.Hero), null, 16777011, 1.0, 0.3, false);
        }
        if (this.owner.dx != 0.0) {
            this.owner._level.fx.tailLine(this.owner, 15637265, 1.0, 4.0, 0.5);
            this.owner._level.fx.timeKeeperDash(this.startX, this.startY, this.range * 24.0, this.dir, 1.0, 15637265);
            var cd3: tool.Cooldown = this.cd;
            var var73: Float = 0.01 * this.cd.baseFps;
            var var35: Bool;
            if (cd3.fastCheck.exists(1795162112)) {
                var35 = true;
            } else {
                var var80: Float;
                var80 = Math.ffloor(var73 * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst;
                get3 = cd3.fastCheck.get(1795162112);
                if (get3 != null && var80 < get3.frames && false) {
                } else {
                    if (var80 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var80;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(1795162112, var80);
                            cd3.fastCheck.set(1795162112, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var35 = false;
            }
            if (!var35) {
                this.owner._level.fx.timeKeeperDashSparkDirect(this.owner, this.prevSprX);
                var owner2: Entity;
                owner2 = this.owner;
                var var107: Float;
                if (owner2.spr != null) {
                    var107 = owner2.spr.x;
                } else {
                    var107 = (owner2.cx + owner2.xr) * 24.0;
                }
                this.prevSprX = var107;
            }
        }
    }

    public override function getCLID(): Int {
        return pow.Dash.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isDashing = false;
        this.startCY = 0;
        this.startCX = 0;
        this.startX = 0.0;
        this.startY = 0.0;
        this.range = 0.0;
        this.prevSprX = 0.0;
        this.prevX = -1.0;
        this.didntMoveLastFrame = false;
        this.isBack = false;
        this.predictPixel = 0.0;
        this.predictCase = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
