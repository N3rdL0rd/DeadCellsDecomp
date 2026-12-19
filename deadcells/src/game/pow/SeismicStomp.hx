// This file has been completely decompiled.
package pow;

import level.LevelMap;
import libs.heaps.HParticle;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class SeismicStomp extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.SeismicStomp);

    public var offsetCx: Int;
    public var stompStart: Float;
    public var stompRight: Float;
    public var stompLeft: Float;
    public var stompY: Int;
    public var startY: Float;
    public var fxRc: Int;
    public var fxC: Int;
    public var fxBigRockTile: tool.FxTileCache.FxTile;
    public var fxSmallRockTile: tool.FxTileCache.FxTile;
    public var diveSkill: tool.mainSkills.DiveAttack;

    public function new(o: Entity, i: tool.InventItem, isDown: Bool, noJump: Bool = false, offsetCx: Int = 0, fxRc: Null<Int> = 5840463, fxC: Null<Int> = 16204843, fxBigRockTile: tool.FxTileCache.FxTile, fxSmallRockTile: tool.FxTileCache.FxTile) {
        this.startY = -1.0;
        this.stompY = -1;
        this.stompLeft = -1.0;
        this.stompRight = -1.0;
        this.stompStart = -1.0;
        this.offsetCx = 0;
        super(o, i);
        super.setDurationS(4.0);
        var var34: Bool;
        if (!o.cd.fastCheck.exists(39845888)) {
            if (o._level != null) {
                var var21: LevelMap;
                if (o._level == null) {
                    var21 = null;
                } else {
                    var21 = o._level.map;
                }
                if (var21 != null) {
                    var var98: LevelMap;
                    if (o._level == null) {
                        var98 = null;
                    } else {
                        var98 = o._level.map;
                    }
                    var oCx: Int;
                    oCx = o.cx;
                    var var101: Int;
                    var101 = o.cy + 1;
                    var var126: LevelMap;
                    var var128: Int;
                    var var129: Int;
                    if (oCx < 0 || oCx >= var98.wid || var101 < 0 || var101 >= var98.hei || var98.collisions[oCx + var101 * var98.wid] & 1 != 0) {
                        var oYr: Float;
                        oYr = o.yr;
                        var var25: LevelMap;
                        if (o._level == null) {
                            var25 = null;
                        } else {
                            var25 = o._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var25.getGroundYr(o.cx, o.cy, o.xr, o.yr);
                        if (oYr >= groundYr && o.dy == 0.0) {
                            var34 = true;
                        } else {
                            if (!o.ignoreSlopes && Math.abs(o.dy) < 0.1) {
                                if (o._level == null) {
                                    var126 = null;
                                } else {
                                    var126 = o._level.map;
                                }
                                var128 = o.cx;
                                var129 = o.cy;
                                var34 = var128 >= 0 && var128 < var126.wid && var129 >= 0 && var129 < var126.hei && var126.collisions[var128 + var129 * var126.wid] & 512 != 0;
                            } else {
                                var34 = false;
                            }
                        }
                    } else {
                        if (!o.ignoreSlopes && Math.abs(o.dy) < 0.1) {
                            if (o._level == null) {
                                var126 = null;
                            } else {
                                var126 = o._level.map;
                            }
                            var128 = o.cx;
                            var129 = o.cy;
                            var34 = var128 >= 0 && var128 < var126.wid && var129 >= 0 && var129 < var126.hei && var126.collisions[var128 + var129 * var126.wid] & 512 != 0;
                        } else {
                            var34 = false;
                        }
                    }
                } else {
                    var34 = false;
                }
            } else {
                var34 = false;
            }
        } else {
            var34 = true;
        }
        var inAir: Bool = !var34;
        var oDx: Float = o.dx;
        var var43: String;
        var bX: Float;
        if ((oDx < 0.0 ? -oDx : oDx) > 0.0) {
            var oDir: Int = o.dir;
            var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var38 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam417):
                            var43 = enumParam417;
                        case Active(enumParam418):
                            var43 = enumParam418;
                        case Talisman(enumParam419):
                            var43 = enumParam419;
                        case BagItem(enumParam420):
                            var43 = enumParam420;
                        case __D_Passive:
                            var43 = null;
                        case Consumable(enumParam421):
                            var43 = enumParam421;
                        case PreciousLoot(enumParam422):
                            var43 = enumParam422;
                        case Meta(enumParam423):
                            var43 = enumParam423;
                        case Perk(enumParam424):
                            var43 = enumParam424;
                        case Skin(enumParam425):
                            var43 = enumParam425;
                        case Head(enumParam426):
                            var43 = enumParam426;
                        case Aspect(enumParam427):
                            var43 = enumParam427;
                        case BossRushStatueUnlock(enumParam428):
                            var43 = enumParam428;
                    }
                    item3._itemData = dataItem.byId.get(var43);
                }
                var38 = item3._itemData;
            }
            bX = oDir * cast(var38.props.speed2, Float);
        } else {
            bX = 0.0;
        }
        var var168: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var168 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam429):
                        var43 = enumParam429;
                    case Active(enumParam430):
                        var43 = enumParam430;
                    case Talisman(enumParam431):
                        var43 = enumParam431;
                    case BagItem(enumParam432):
                        var43 = enumParam432;
                    case __D_Passive:
                        var43 = null;
                    case Consumable(enumParam433):
                        var43 = enumParam433;
                    case PreciousLoot(enumParam434):
                        var43 = enumParam434;
                    case Meta(enumParam435):
                        var43 = enumParam435;
                    case Perk(enumParam436):
                        var43 = enumParam436;
                    case Skin(enumParam437):
                        var43 = enumParam437;
                    case Head(enumParam438):
                        var43 = enumParam438;
                    case Aspect(enumParam439):
                        var43 = enumParam439;
                    case BossRushStatueUnlock(enumParam440):
                        var43 = enumParam440;
                }
                item4._itemData = dataItem2.byId.get(var43);
            }
            var168 = item4._itemData;
        }
        var bY: Float = -cast(var168.props.speed2, Float) / (isDown && inAir ? 2.0 : 1.0);
        var owner2: Entity = this.owner;
        this.startY = (owner2.cy + owner2.yr) * 24.0;
        this.offsetCx = offsetCx;
        this.fxRc = cast(fxRc, Int);
        this.fxC = cast(fxC, Int);
        this.fxBigRockTile = fxBigRockTile;
        this.fxSmallRockTile = fxSmallRockTile;
        if (noJump) {
            this.onOwnerDiveAttackLand();
        } else {
            o.bump(bX, bY, true);
            var audioTmp1 = this.owner._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/hero/jump2.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
            if (inAir) {
                var owner4: Entity;
                owner4 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                var p: HParticle;
                p = this.owner._level.fx.playAnimOld("fxAirDash", (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, 1, 0.5, cast 1, true);
                var var234: Float;
                var234 = 16777215 >>> 16;
                var var240: Float;
                var240 = var234 + ((16776960 >>> 16) - var234) * 1.0;
                p.r = Std.int((var240 > 0.0 ? var240 + 0.5 : (var240 < 0.0 ? var240 - 0.5 : 0.0))) / 255.0;
                var var254: Float;
                var254 = 16777215 >>> 8 & 255;
                var var262: Float;
                var262 = var254 + ((16776960 >>> 8 & 255) - var254) * 1.0;
                p.g = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) / 255.0;
                var var274: Float;
                var274 = 16777215 & 255;
                var var280: Float;
                var280 = var274 + ((16776960 & 255) - var274) * 1.0;
                p.b = Std.int((var280 > 0.0 ? var280 + 0.5 : (var280 < 0.0 ? var280 - 0.5 : 0.0))) / 255.0;
                p.a = 0.4;
                var pT: h2d.Tile;
                pT = p.t;
                pT.dx = -Std.int(0.5 * pT.width);
                pT.dy = -Std.int(0.7 * pT.height);
                p.animXr = 0.5;
                p.animYr = 0.7;
            }
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var74 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam441):
                            var43 = enumParam441;
                        case Active(enumParam442):
                            var43 = enumParam442;
                        case Talisman(enumParam443):
                            var43 = enumParam443;
                        case BagItem(enumParam444):
                            var43 = enumParam444;
                        case __D_Passive:
                            var43 = null;
                        case Consumable(enumParam445):
                            var43 = enumParam445;
                        case PreciousLoot(enumParam446):
                            var43 = enumParam446;
                        case Meta(enumParam447):
                            var43 = enumParam447;
                        case Perk(enumParam448):
                            var43 = enumParam448;
                        case Skin(enumParam449):
                            var43 = enumParam449;
                        case Head(enumParam450):
                            var43 = enumParam450;
                        case Aspect(enumParam451):
                            var43 = enumParam451;
                        case BossRushStatueUnlock(enumParam452):
                            var43 = enumParam452;
                    }
                    item5._itemData = dataItem3.byId.get(var43);
                }
                var74 = item5._itemData;
            }
            var var339: Float = Math.ffloor(cast(var74.props.duration, Float) / (isDown && inAir ? 2.0 : 1.0) * cd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd3.fastCheck.get(1382023168);
            if (get2 != null && var339 < get2.frames && false) {
            } else {
                if (var339 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd3.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd3.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var339;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1382023168, var339);
                        cd3.fastCheck.set(1382023168, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            var var357: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var357 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam453):
                            var43 = enumParam453;
                        case Active(enumParam454):
                            var43 = enumParam454;
                        case Talisman(enumParam455):
                            var43 = enumParam455;
                        case BagItem(enumParam456):
                            var43 = enumParam456;
                        case __D_Passive:
                            var43 = null;
                        case Consumable(enumParam457):
                            var43 = enumParam457;
                        case PreciousLoot(enumParam458):
                            var43 = enumParam458;
                        case Meta(enumParam459):
                            var43 = enumParam459;
                        case Perk(enumParam460):
                            var43 = enumParam460;
                        case Skin(enumParam461):
                            var43 = enumParam461;
                        case Head(enumParam462):
                            var43 = enumParam462;
                        case Aspect(enumParam463):
                            var43 = enumParam463;
                        case BossRushStatueUnlock(enumParam464):
                            var43 = enumParam464;
                    }
                    item6._itemData = dataItem4.byId.get(var43);
                }
                var357 = item6._itemData;
            }
            o.setAffectS(13, cast(var357.props.duration, Float) / (isDown && inAir ? 2.0 : 1.0) + 0.5);
            (cast this.owner : en.Hero).setAffectS(22, 4.0);
        }
        var diveAttackData: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.getDiveAttackData();
        this.diveSkill = new tool.mainSkills.ForcedDiveAttack((cast this.owner : en.Hero), this.owner._level.game, diveAttackData);
        (cast this.owner : en.Hero).heroSignals.diveCanceledSignal.add(this.destroy, true, null, null);
        (cast this.owner : en.Hero).heroSignals.diveAttackLandSignal.add(this.onOwnerDiveAttackLand, null, null, null);
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(22);
        (cast this.owner : en.Hero).removeAllAffects(12);
    }

    public function onOwnerDiveAttackLand(): Void {
        (cast this.owner : en.Hero).removeAllAffects(12);
        this.owner.dx = this.owner.bdx = 0.0;
        this.stompStart = this.owner.cx + this.offsetCx;
        this.stompY = this.owner.cy;
        var ownerCx: Int = this.owner.cx;
        this.stompLeft = this.stompRight = ownerCx + 0.5;
        var map2: LevelMap = this.owner._level.map;
        var var60: Int = this.owner.cx - 1;
        var stompY2: Int = this.stompY;
        var var96: Bool;
        if (!(var60 < 0 || var60 >= map2.wid || stompY2 < 0 || stompY2 >= map2.hei || map2.collisions[var60 + stompY2 * map2.wid] & 1 != 0)) {
            var map3: LevelMap = this.owner._level.map;
            var var78: Int = this.owner.cx - 1;
            var var81: Int = this.stompY + 1;
            var96 = !(var78 < 0 || var78 >= map3.wid || var81 < 0 || var81 >= map3.hei || map3.collisions[var78 + var81 * map3.wid] & 1 != 0);
        } else {
            var96 = true;
        }
        if (var96) {
            this.stompLeft = -1.0;
        }
        var map5: LevelMap = this.owner._level.map;
        var var104: Int = this.owner.cx + 1;
        var stompY3: Int = this.stompY;
        var var146: Bool;
        if (!(var104 < 0 || var104 >= map5.wid || stompY3 < 0 || stompY3 >= map5.hei || map5.collisions[var104 + stompY3 * map5.wid] & 1 != 0)) {
            var map4: LevelMap = this.owner._level.map;
            var var128: Int = this.owner.cx + 1;
            var var131: Int = this.stompY + 1;
            var146 = !(var128 < 0 || var128 >= map4.wid || var131 < 0 || var131 >= map4.hei || map4.collisions[var128 + var131 * map4.wid] & 1 != 0);
        } else {
            var146 = true;
        }
        if (var146) {
            this.stompRight = -1.0;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1377828864);
        var cd3: tool.Cooldown = this.cd;
        var var161: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1379926016);
        if (get3 != null && var161 < get3.frames && false) {
        } else {
            if (var161 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var161;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(1379926016, var161);
                    cd3.fastCheck.set(1379926016, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        (cast this.owner : en.Hero).removeAllAffects(22);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var34 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var39: String;
                switch (kind2) {
                    case Weapon(enumParam205):
                        var39 = enumParam205;
                    case Active(enumParam206):
                        var39 = enumParam206;
                    case Talisman(enumParam207):
                        var39 = enumParam207;
                    case BagItem(enumParam208):
                        var39 = enumParam208;
                    case __D_Passive:
                        var39 = null;
                    case Consumable(enumParam209):
                        var39 = enumParam209;
                    case PreciousLoot(enumParam210):
                        var39 = enumParam210;
                    case Meta(enumParam211):
                        var39 = enumParam211;
                    case Perk(enumParam212):
                        var39 = enumParam212;
                    case Skin(enumParam213):
                        var39 = enumParam213;
                    case Head(enumParam214):
                        var39 = enumParam214;
                    case Aspect(enumParam215):
                        var39 = enumParam215;
                    case BossRushStatueUnlock(enumParam216):
                        var39 = enumParam216;
                }
                item3._itemData = dataItem.byId.get(var39);
            }
            var34 = item3._itemData;
        }
        owner2.setAffectS(22, cast(var34.props.buff, Float));
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1382023168) && this.owner.dy >= 0.0) {
            this.owner.dy = 0.0;
        }
        var var19: String;
        if (!this.cd.fastCheck.exists(1382023168) && !this.cd.fastCheck.exists(1377828864) && !this.cd.fastCheck.exists(1379926016)) {
            var prevDx: Float = this.owner.dx;
            var prevBdx: Float = this.owner.bdx;
            var owner5: Entity = this.owner;
            var var73: Float = this.startY - (owner5.cy + owner5.yr) * 24.0;
            var dist: Float = (var73 < 0.0 ? -var73 : var73);
            var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
                        case Weapon(enumParam611):
                            var19 = enumParam611;
                        case Active(enumParam612):
                            var19 = enumParam612;
                        case Talisman(enumParam613):
                            var19 = enumParam613;
                        case BagItem(enumParam614):
                            var19 = enumParam614;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam615):
                            var19 = enumParam615;
                        case PreciousLoot(enumParam616):
                            var19 = enumParam616;
                        case Meta(enumParam617):
                            var19 = enumParam617;
                        case Perk(enumParam618):
                            var19 = enumParam618;
                        case Skin(enumParam619):
                            var19 = enumParam619;
                        case Head(enumParam620):
                            var19 = enumParam620;
                        case Aspect(enumParam621):
                            var19 = enumParam621;
                        case BossRushStatueUnlock(enumParam622):
                            var19 = enumParam622;
                    }
                    item3._itemData = dataItem.byId.get(var19);
                }
                var14 = item3._itemData;
            }
            var tie: Float = cast(var14.props.height, Float) * 24.0;
            this.diveSkill.overrideHeightIgnored((dist < tie ? 0 : 1));
            this.diveSkill.prepare();
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var28 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam623):
                            var19 = enumParam623;
                        case Active(enumParam624):
                            var19 = enumParam624;
                        case Talisman(enumParam625):
                            var19 = enumParam625;
                        case BagItem(enumParam626):
                            var19 = enumParam626;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam627):
                            var19 = enumParam627;
                        case PreciousLoot(enumParam628):
                            var19 = enumParam628;
                        case Meta(enumParam629):
                            var19 = enumParam629;
                        case Perk(enumParam630):
                            var19 = enumParam630;
                        case Skin(enumParam631):
                            var19 = enumParam631;
                        case Head(enumParam632):
                            var19 = enumParam632;
                        case Aspect(enumParam633):
                            var19 = enumParam633;
                        case BossRushStatueUnlock(enumParam634):
                            var19 = enumParam634;
                    }
                    item4._itemData = dataItem2.byId.get(var19);
                }
                var28 = item4._itemData;
            }
            owner2.disableRepellingForS(cast(var28.props.duration2, Float), null);
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var31 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam635):
                            var19 = enumParam635;
                        case Active(enumParam636):
                            var19 = enumParam636;
                        case Talisman(enumParam637):
                            var19 = enumParam637;
                        case BagItem(enumParam638):
                            var19 = enumParam638;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam639):
                            var19 = enumParam639;
                        case PreciousLoot(enumParam640):
                            var19 = enumParam640;
                        case Meta(enumParam641):
                            var19 = enumParam641;
                        case Perk(enumParam642):
                            var19 = enumParam642;
                        case Skin(enumParam643):
                            var19 = enumParam643;
                        case Head(enumParam644):
                            var19 = enumParam644;
                        case Aspect(enumParam645):
                            var19 = enumParam645;
                        case BossRushStatueUnlock(enumParam646):
                            var19 = enumParam646;
                    }
                    item5._itemData = dataItem3.byId.get(var19);
                }
                var31 = item5._itemData;
            }
            owner3.setAffectS(11, cast(var31.props.duration2, Float));
            var owner4: en.Hero = (cast this.owner : en.Hero);
            var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var34 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam647):
                            var19 = enumParam647;
                        case Active(enumParam648):
                            var19 = enumParam648;
                        case Talisman(enumParam649):
                            var19 = enumParam649;
                        case BagItem(enumParam650):
                            var19 = enumParam650;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam651):
                            var19 = enumParam651;
                        case PreciousLoot(enumParam652):
                            var19 = enumParam652;
                        case Meta(enumParam653):
                            var19 = enumParam653;
                        case Perk(enumParam654):
                            var19 = enumParam654;
                        case Skin(enumParam655):
                            var19 = enumParam655;
                        case Head(enumParam656):
                            var19 = enumParam656;
                        case Aspect(enumParam657):
                            var19 = enumParam657;
                        case BossRushStatueUnlock(enumParam658):
                            var19 = enumParam658;
                    }
                    item6._itemData = dataItem4.byId.get(var19);
                }
                var34 = item6._itemData;
            }
            owner4.setAffectS(12, cast(var34.props.duration2, Float));
            this.owner.dx = prevDx;
            var owner6: Entity = this.owner;
            var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var35 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var kind6: tool.InventItemKind;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam659):
                            var19 = enumParam659;
                        case Active(enumParam660):
                            var19 = enumParam660;
                        case Talisman(enumParam661):
                            var19 = enumParam661;
                        case BagItem(enumParam662):
                            var19 = enumParam662;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam663):
                            var19 = enumParam663;
                        case PreciousLoot(enumParam664):
                            var19 = enumParam664;
                        case Meta(enumParam665):
                            var19 = enumParam665;
                        case Perk(enumParam666):
                            var19 = enumParam666;
                        case Skin(enumParam667):
                            var19 = enumParam667;
                        case Head(enumParam668):
                            var19 = enumParam668;
                        case Aspect(enumParam669):
                            var19 = enumParam669;
                        case BossRushStatueUnlock(enumParam670):
                            var19 = enumParam670;
                    }
                    item7._itemData = dataItem5.byId.get(var19);
                }
                var35 = item7._itemData;
            }
            owner6.bump(prevBdx, cast(var35.props.power2, Float), null);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1382023168);
            var cd3: tool.Cooldown = this.cd;
            var var224: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1377828864);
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
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1377828864, var224);
                        cd3.fastCheck.set(1377828864, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
        }
        var var309: Bool;
        if (this.cd.fastCheck.exists(1379926016) && (this.stompLeft != -1.0 || this.stompRight != -1.0)) {
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var var254: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var254 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam671):
                            var19 = enumParam671;
                        case Active(enumParam672):
                            var19 = enumParam672;
                        case Talisman(enumParam673):
                            var19 = enumParam673;
                        case BagItem(enumParam674):
                            var19 = enumParam674;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam675):
                            var19 = enumParam675;
                        case PreciousLoot(enumParam676):
                            var19 = enumParam676;
                        case Meta(enumParam677):
                            var19 = enumParam677;
                        case Perk(enumParam678):
                            var19 = enumParam678;
                        case Skin(enumParam679):
                            var19 = enumParam679;
                        case Head(enumParam680):
                            var19 = enumParam680;
                        case Aspect(enumParam681):
                            var19 = enumParam681;
                        case BossRushStatueUnlock(enumParam682):
                            var19 = enumParam682;
                    }
                    item8._itemData = dataItem6.byId.get(var19);
                }
                var254 = item8._itemData;
            }
            var var281: Float = cast(var254.props.tick, Float) * cd5.baseFps;
            var var41: Bool;
            if (cd4.fastCheck.exists(1384120320)) {
                var41 = true;
            } else {
                var var289: Float;
                var289 = Math.ffloor(var281 * 1000.0) / 1000.0;
                var get4: tool.Cooldown.CdInst;
                get4 = cd4.fastCheck.get(1384120320);
                if (get4 != null && var289 < get4.frames && false) {
                } else {
                    if (var289 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var289;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(1384120320, var289);
                            cd4.fastCheck.set(1384120320, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                var41 = false;
            }
            var309 = !var41;
        } else {
            var309 = false;
        }
        if (var309) {
            var var312: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var312 = null;
            } else {
                var item9: tool.InventItem;
                item9 = this.item;
                if (item9._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem7 = Data.item;
                    var kind8: tool.InventItemKind;
                    kind8 = item9.kind;
                    switch (kind8) {
                        case Weapon(enumParam683):
                            var19 = enumParam683;
                        case Active(enumParam684):
                            var19 = enumParam684;
                        case Talisman(enumParam685):
                            var19 = enumParam685;
                        case BagItem(enumParam686):
                            var19 = enumParam686;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam687):
                            var19 = enumParam687;
                        case PreciousLoot(enumParam688):
                            var19 = enumParam688;
                        case Meta(enumParam689):
                            var19 = enumParam689;
                        case Perk(enumParam690):
                            var19 = enumParam690;
                        case Skin(enumParam691):
                            var19 = enumParam691;
                        case Head(enumParam692):
                            var19 = enumParam692;
                        case Aspect(enumParam693):
                            var19 = enumParam693;
                        case BossRushStatueUnlock(enumParam694):
                            var19 = enumParam694;
                    }
                    item9._itemData = dataItem7.byId.get(var19);
                }
                var312 = item9._itemData;
            }
            this.stompHit(var312, this.stompLeft, this.stompY, -1);
            var var338: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var338 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                if (item10._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem8 = Data.item;
                    var kind9: tool.InventItemKind;
                    kind9 = item10.kind;
                    switch (kind9) {
                        case Weapon(enumParam695):
                            var19 = enumParam695;
                        case Active(enumParam696):
                            var19 = enumParam696;
                        case Talisman(enumParam697):
                            var19 = enumParam697;
                        case BagItem(enumParam698):
                            var19 = enumParam698;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam699):
                            var19 = enumParam699;
                        case PreciousLoot(enumParam700):
                            var19 = enumParam700;
                        case Meta(enumParam701):
                            var19 = enumParam701;
                        case Perk(enumParam702):
                            var19 = enumParam702;
                        case Skin(enumParam703):
                            var19 = enumParam703;
                        case Head(enumParam704):
                            var19 = enumParam704;
                        case Aspect(enumParam705):
                            var19 = enumParam705;
                        case BossRushStatueUnlock(enumParam706):
                            var19 = enumParam706;
                    }
                    item10._itemData = dataItem8.byId.get(var19);
                }
                var338 = item10._itemData;
            }
            this.stompHit(var338, this.stompRight, this.stompY, 1);
            if (this.stompLeft != -1.0) {
                var stompLeft2: Float;
                stompLeft2 = this.stompLeft;
                var var368: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var368 = null;
                } else {
                    var item11: tool.InventItem;
                    item11 = this.item;
                    if (item11._itemData == null) {
                        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem9 = Data.item;
                        var kind10: tool.InventItemKind;
                        kind10 = item11.kind;
                        switch (kind10) {
                            case Weapon(enumParam707):
                                var19 = enumParam707;
                            case Active(enumParam708):
                                var19 = enumParam708;
                            case Talisman(enumParam709):
                                var19 = enumParam709;
                            case BagItem(enumParam710):
                                var19 = enumParam710;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam711):
                                var19 = enumParam711;
                            case PreciousLoot(enumParam712):
                                var19 = enumParam712;
                            case Meta(enumParam713):
                                var19 = enumParam713;
                            case Perk(enumParam714):
                                var19 = enumParam714;
                            case Skin(enumParam715):
                                var19 = enumParam715;
                            case Head(enumParam716):
                                var19 = enumParam716;
                            case Aspect(enumParam717):
                                var19 = enumParam717;
                            case BossRushStatueUnlock(enumParam718):
                                var19 = enumParam718;
                        }
                        item11._itemData = dataItem9.byId.get(var19);
                    }
                    var368 = item11._itemData;
                }
                this.stompLeft = stompLeft2 - cast(var368.props.speed, Float);
                var stompLeft3: Float;
                stompLeft3 = this.stompLeft;
                var stompStart2: Float;
                stompStart2 = this.stompStart;
                var var398: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var398 = null;
                } else {
                    var item12: tool.InventItem;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem10 = Data.item;
                        var kind11: tool.InventItemKind;
                        kind11 = item12.kind;
                        switch (kind11) {
                            case Weapon(enumParam719):
                                var19 = enumParam719;
                            case Active(enumParam720):
                                var19 = enumParam720;
                            case Talisman(enumParam721):
                                var19 = enumParam721;
                            case BagItem(enumParam722):
                                var19 = enumParam722;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam723):
                                var19 = enumParam723;
                            case PreciousLoot(enumParam724):
                                var19 = enumParam724;
                            case Meta(enumParam725):
                                var19 = enumParam725;
                            case Perk(enumParam726):
                                var19 = enumParam726;
                            case Skin(enumParam727):
                                var19 = enumParam727;
                            case Head(enumParam728):
                                var19 = enumParam728;
                            case Aspect(enumParam729):
                                var19 = enumParam729;
                            case BossRushStatueUnlock(enumParam730):
                                var19 = enumParam730;
                        }
                        item12._itemData = dataItem10.byId.get(var19);
                    }
                    var398 = item12._itemData;
                }
                var var445: Bool;
                if (!(stompStart2 - cast(var398.props.distance, Float) >= stompLeft3)) {
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var stompLeft4: Int;
                    stompLeft4 = Std.int(this.stompLeft);
                    var stompY2: Int;
                    stompY2 = this.stompY;
                    var445 = stompLeft4 < 0 || stompLeft4 >= map2.wid || stompY2 < 0 || stompY2 >= map2.hei || map2.collisions[stompLeft4 + stompY2 * map2.wid] & 1 != 0 && !this.checkIfCanDestroyCollision(Std.int(this.stompLeft), this.stompY);
                } else {
                    var445 = true;
                }
                var var470: Bool;
                if (!var445) {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var stompLeft5: Int;
                    stompLeft5 = Std.int(this.stompLeft);
                    var var453: Int;
                    var453 = this.stompY + 1;
                    var470 = !(stompLeft5 < 0 || stompLeft5 >= map3.wid || var453 < 0 || var453 >= map3.hei || map3.collisions[stompLeft5 + var453 * map3.wid] & 1 != 0);
                } else {
                    var470 = true;
                }
                if (var470) {
                    this.stompLeft = -1.0;
                }
            }
            if (this.stompRight != -1.0) {
                var stompRight2: Float;
                stompRight2 = this.stompRight;
                var var476: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var476 = null;
                } else {
                    var item13: tool.InventItem;
                    item13 = this.item;
                    if (item13._itemData == null) {
                        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem11 = Data.item;
                        var kind12: tool.InventItemKind;
                        kind12 = item13.kind;
                        switch (kind12) {
                            case Weapon(enumParam731):
                                var19 = enumParam731;
                            case Active(enumParam732):
                                var19 = enumParam732;
                            case Talisman(enumParam733):
                                var19 = enumParam733;
                            case BagItem(enumParam734):
                                var19 = enumParam734;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam735):
                                var19 = enumParam735;
                            case PreciousLoot(enumParam736):
                                var19 = enumParam736;
                            case Meta(enumParam737):
                                var19 = enumParam737;
                            case Perk(enumParam738):
                                var19 = enumParam738;
                            case Skin(enumParam739):
                                var19 = enumParam739;
                            case Head(enumParam740):
                                var19 = enumParam740;
                            case Aspect(enumParam741):
                                var19 = enumParam741;
                            case BossRushStatueUnlock(enumParam742):
                                var19 = enumParam742;
                        }
                        item13._itemData = dataItem11.byId.get(var19);
                    }
                    var476 = item13._itemData;
                }
                this.stompRight = stompRight2 + cast(var476.props.speed, Float);
                var stompRight3: Float;
                stompRight3 = this.stompRight;
                var stompStart3: Float;
                stompStart3 = this.stompStart;
                var var506: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var506 = null;
                } else {
                    var item14: tool.InventItem;
                    item14 = this.item;
                    if (item14._itemData == null) {
                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem12 = Data.item;
                        var kind13: tool.InventItemKind;
                        kind13 = item14.kind;
                        switch (kind13) {
                            case Weapon(enumParam743):
                                var19 = enumParam743;
                            case Active(enumParam744):
                                var19 = enumParam744;
                            case Talisman(enumParam745):
                                var19 = enumParam745;
                            case BagItem(enumParam746):
                                var19 = enumParam746;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam747):
                                var19 = enumParam747;
                            case PreciousLoot(enumParam748):
                                var19 = enumParam748;
                            case Meta(enumParam749):
                                var19 = enumParam749;
                            case Perk(enumParam750):
                                var19 = enumParam750;
                            case Skin(enumParam751):
                                var19 = enumParam751;
                            case Head(enumParam752):
                                var19 = enumParam752;
                            case Aspect(enumParam753):
                                var19 = enumParam753;
                            case BossRushStatueUnlock(enumParam754):
                                var19 = enumParam754;
                        }
                        item14._itemData = dataItem12.byId.get(var19);
                    }
                    var506 = item14._itemData;
                }
                var var560: Bool;
                if (!(stompRight3 >= stompStart3 + cast(var506.props.distance, Float))) {
                    var map4: LevelMap;
                    map4 = this.owner._level.map;
                    var stompRight4: Int;
                    stompRight4 = Std.int(this.stompRight);
                    var stompY3: Int;
                    stompY3 = this.stompY;
                    var560 = stompRight4 < 0 || stompRight4 >= map4.wid || stompY3 < 0 || stompY3 >= map4.hei || map4.collisions[stompRight4 + stompY3 * map4.wid] & 1 != 0 && !this.checkIfCanDestroyCollision(Std.int(this.stompRight), this.stompY);
                } else {
                    var560 = true;
                }
                var var586: Bool;
                if (!var560) {
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var stompRight5: Int;
                    stompRight5 = Std.int(this.stompRight);
                    var var568: Int;
                    var568 = this.stompY + 1;
                    var586 = !(stompRight5 < 0 || stompRight5 >= map5.wid || var568 < 0 || var568 >= map5.hei || map5.collisions[stompRight5 + var568 * map5.wid] & 1 != 0);
                } else {
                    var586 = true;
                }
                if (var586) {
                    this.stompRight = -1.0;
                }
            }
        }
        if (this.stompLeft == -1.0 && this.stompRight == -1.0 && !this.cd.fastCheck.exists(1382023168) && !this.cd.fastCheck.exists(1377828864) && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function checkIfCanDestroyCollision(caseX: Int, caseY: Int): Bool {
        var destroyedCollision: Bool = false;
        var var15: Bool;
        if (this.owner._level != null) {
            var var9: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var15 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var15 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var9 != null) {
                        var15 = infosFlagsProps.gameplayFlags & 1 << cast(var9, Int) != 0;
                    } else {
                        if (null != null) {
                            var15 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var15 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var15 = false;
        }
        if (var15) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == caseX && entity.cy == caseY) {
                    var owner2: en.Hero;
                    owner2 = (cast this.owner : en.Hero);
                    var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    var var30: String;
                    if (this.item == null) {
                        var25 = null;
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
                                    var30 = enumParam140;
                                case Active(enumParam141):
                                    var30 = enumParam141;
                                case Talisman(enumParam142):
                                    var30 = enumParam142;
                                case BagItem(enumParam143):
                                    var30 = enumParam143;
                                case __D_Passive:
                                    var30 = null;
                                case Consumable(enumParam144):
                                    var30 = enumParam144;
                                case PreciousLoot(enumParam145):
                                    var30 = enumParam145;
                                case Meta(enumParam146):
                                    var30 = enumParam146;
                                case Perk(enumParam147):
                                    var30 = enumParam147;
                                case Skin(enumParam148):
                                    var30 = enumParam148;
                                case Head(enumParam149):
                                    var30 = enumParam149;
                                case Aspect(enumParam150):
                                    var30 = enumParam150;
                                case BossRushStatueUnlock(enumParam151):
                                    var30 = enumParam151;
                            }
                            item3._itemData = dataItem.byId.get(var30);
                        }
                        var25 = item3._itemData;
                    }
                    tool.atk.AttackUtils.createFromHeroAndHit(owner2, var25.props.power, null, entity);
                    if (Std.is(entity, en.inter.BreakableTile)) {
                        destroyedCollision = true;
                    }
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == caseX && nearEntity.cy == caseY - 1 || nearEntity.cx == caseX && nearEntity.cy == caseY - 2) {
                            var owner3: en.Hero;
                            owner3 = (cast this.owner : en.Hero);
                            var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                            if (this.item == null) {
                                var39 = null;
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
                                            var30 = enumParam152;
                                        case Active(enumParam153):
                                            var30 = enumParam153;
                                        case Talisman(enumParam154):
                                            var30 = enumParam154;
                                        case BagItem(enumParam155):
                                            var30 = enumParam155;
                                        case __D_Passive:
                                            var30 = null;
                                        case Consumable(enumParam156):
                                            var30 = enumParam156;
                                        case PreciousLoot(enumParam157):
                                            var30 = enumParam157;
                                        case Meta(enumParam158):
                                            var30 = enumParam158;
                                        case Perk(enumParam159):
                                            var30 = enumParam159;
                                        case Skin(enumParam160):
                                            var30 = enumParam160;
                                        case Head(enumParam161):
                                            var30 = enumParam161;
                                        case Aspect(enumParam162):
                                            var30 = enumParam162;
                                        case BossRushStatueUnlock(enumParam163):
                                            var30 = enumParam163;
                                    }
                                    item4._itemData = dataItem2.byId.get(var30);
                                }
                                var39 = item4._itemData;
                            }
                            tool.atk.AttackUtils.createFromHeroAndHit(owner3, var39.props.power, null, nearEntity);
                        }
                    }
                }
            }
        }
        return destroyedCollision;
    }

    public function stompHit(inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }, scx: Float, scy: Int, dir: Int): Void {
        if (inf.props.distance != null) {
            var var8: Float = scx - this.stompStart;
            1.0 - (var8 < 0.0 ? -var8 : var8) / cast(inf.props.distance, Float);
        }
        this.owner._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, this.fxRc, this.fxC, this.fxBigRockTile, this.fxSmallRockTile);
        var audioTmp2 = this.owner._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/active/stomp_char3.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this.owner._level.viewport.shakeS(0.0, 0.3, 1.0);
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var91: tool.Team = owner2._team;
            e = var91.opponentsIterator.reset(var91);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner) && e1.cy >= scy - 1 && scy >= e1.cy) {
                var var109: Float = (e1.cx + e1.xr) * 24.0 - scx * 24.0;
                var var140: Bool;
                if ((var109 < 0.0 ? -var109 : var109) <= 48.0) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    var var117: Int;
                    var117 = 1386217472 | (this.item.permanentId & 2097151);
                    var var122: Float;
                    var122 = cast(inf.props.effectCD, Float) * e1.cd.baseFps;
                    var var42: Bool;
                    if (e1Cd.fastCheck.exists(var117)) {
                        var42 = true;
                    } else {
                        var var127: Float;
                        var127 = Math.ffloor(var122 * 1000.0) / 1000.0;
                        var get2: tool.Cooldown.CdInst;
                        get2 = e1Cd.fastCheck.get(var117);
                        if (get2 != null && var127 < get2.frames && false) {
                        } else {
                            if (var127 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var127;
                                } else {
                                    var cdInst: tool.Cooldown.CdInst;
                                    cdInst = new tool.Cooldown.CdInst(var117, var127);
                                    e1Cd.fastCheck.set(var117, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var42 = false;
                    }
                    var140 = !var42;
                } else {
                    var140 = false;
                }
                if (var140) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroItem((cast this.owner : en.Hero), this.item, inf.props.power);
                    a.addTag(7);
                    a.addTag(9);
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var owner3: Entity;
                        owner3 = this.owner;
                        var var150: Int;
                        if (e1 == null) {
                            var150 = owner3.dir;
                        } else {
                            var150 = ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
                        }
                        e1.bump(var150 * cast(inf.props.bump, Float), 0.3, null);
                    }
                }
            }
        }
        var var182: Bool;
        if (this.owner._level != null) {
            var var52: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var182 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var182 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var52 != null) {
                        var182 = infosFlagsProps.gameplayFlags & 1 << cast(var52, Int) != 0;
                    } else {
                        if (null != null) {
                            var182 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var182 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var182 = false;
        }
        if (var182) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == Std.int(scx + dir) && entity.cy == scy) {
                    tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), inf.props.power, null, entity);
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == Std.int(scx + dir) && nearEntity.cy == scy - 1 || nearEntity.cx == Std.int(scx + dir) && nearEntity.cy == scy - 2) {
                            tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), inf.props.power, null, nearEntity);
                        }
                    }
                }
            }
        }
    }

    public function getDiveAttackData(): { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } {
        for (skill in (cast (cast Data.hero.byId.get("Beheaded") : { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<Dynamic>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; }).skills : Array<{ var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }>)) {
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/pow/SeismicStomp.hx", lineNumber: 213, className: "pow.SeismicStomp", methodName: "getDiveAttackData" });
        return null;
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var32: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var48: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(1377828864)) {
            var cd2: tool.Cooldown = this.cd;
            var var6: Float = 0.001 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1388314624)) {
                var9 = true;
            } else {
                var32 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1388314624);
                if (get2 != null && var32 < get2.frames && false) {
                } else {
                    if (var32 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var32;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1388314624, var32);
                            cd2.fastCheck.set(1388314624, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var48 = !var9;
        } else {
            var48 = false;
        }
        if (var48) {
            tool.OnionSkin.fromEntity(this.owner, null, 16737860, cast 1, 0.5);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        (cast this.owner : en.Hero).heroSignals.diveCanceledSignal.remove(this.destroy);
        (cast this.owner : en.Hero).heroSignals.diveAttackLandSignal.remove(this.onOwnerDiveAttackLand);
    }

    public override function getCLID(): Int {
        return pow.SeismicStomp.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var offsetCx2: Int = this.offsetCx;
        if (offsetCx2 >= 0 && offsetCx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = offsetCx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), offsetCx2);
            @:privateAccess out4.pos += 4;
        }
        var stompStart2: Float = this.stompStart;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), stompStart2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, stompStart2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var stompRight2: Float = this.stompRight;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), stompRight2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, stompRight2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var stompLeft2: Float = this.stompLeft;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), stompLeft2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, stompLeft2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var stompY2: Int = this.stompY;
        if (stompY2 >= 0 && stompY2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out8.b);
            var pos4: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos4 + 1;
            b4[pos4] = stompY2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), stompY2);
            @:privateAccess out10.pos += 4;
        }
        var startY2: Float = this.startY;
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
            (@:privateAccess out11.__expand(0));
        }
        if ((@:privateAccess out11.pos) & 3 == 0) {
            (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), startY2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, startY2);
            ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out11.pos += 4;
        var fxRc2: Int = this.fxRc;
        if (fxRc2 >= 0 && fxRc2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out12.b);
            var pos6: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos6 + 1;
            b6[pos6] = fxRc2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out13.b);
            var pos7: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos7 + 1;
            b7[pos7] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), fxRc2);
            @:privateAccess out14.pos += 4;
        }
        var fxC2: Int = this.fxC;
        if (fxC2 >= 0 && fxC2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out15.b);
            var pos8: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos8 + 1;
            b8[pos8] = fxC2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out16.b);
            var pos9: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos9 + 1;
            b9[pos9] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), fxC2);
            @:privateAccess out17.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("offsetCx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("stompStart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("startY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("fxRc");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("fxC");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.SeismicStomp.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.offsetCx = 0;
        this.stompStart = -1.0;
        this.stompRight = -1.0;
        this.stompLeft = -1.0;
        this.stompY = -1;
        this.startY = -1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offsetCx = v;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompStart = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompRight = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompLeft = float3;
        var v2: Int = __ctx.input.get(__ctx.inPos++);
        if (v2 == 128) {
            v2 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompY = v2;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.startY = float4;
        var v3: Int = __ctx.input.get(__ctx.inPos++);
        if (v3 == 128) {
            v3 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fxRc = v3;
        var v4: Int = __ctx.input.get(__ctx.inPos++);
        if (v4 == 128) {
            v4 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fxC = v4;
    }
}
