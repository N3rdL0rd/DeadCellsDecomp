// This file has been completely decompiled.
package en.active;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

enum __ClosureCtx_8264 {
    Ctx(arg0: Array<Dynamic>, arg1: haxe.ds.IntMap<Dynamic>, arg2: en.active.CeilTurret);
}

class CeilTurret extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.CeilTurret);
    public static var __eclids: Array<Int> = [56728, 41031, 30318, 38538];

    public var rangeCase: Int;
    public var snapTimer: Float;
    public var snapped: Bool;
    public var floating: Bool;
    public var target: tool.CPoint;
    public var launchCy: Int;
    public var links: Array<HSprite>;
    public var balloons: Array<HSprite>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var item2: h2d.col.IPoint;
        var var23: LevelMap;
        var x2: Int;
        var var88: Int;
        var var28: LevelMap;
        var x3: Int;
        var y2: Int;
        var var120: Bool;
        var var122: LevelMap;
        var x4: Int;
        var var127: Int;
        var var35: Bool;
        var var132: Bool;
        var item3: h2d.col.IPoint;
        var var160: Bool;
        var dhElementsCount3: Int;
        var item4: h2d.col.IPoint;
        var var197: Bool;
        var var222: Float;
        var var224: Bool;
        var var241: LevelMap;
        var var263: LevelMap;
        var var283: Bool;
        var var286: tool.DecisionHelper.DecisionElement;
        var item5: h2d.col.IPoint;
        var var311: Float;
        var var318: Float;
        var var322: Float;
        var var325: Float;
        var var328: tool.DecisionHelper.DecisionElement;
        var var356: Int;
        var var359: tool.DecisionHelper.DecisionElement;
        super(h, cx, cy, i);
        this.hei = 14.399999999999999;
        this.radius = 12.0;
        this.hasGravity = false;
        this.floating = false;
        this.frict = 0.9;
        this.snapTimer = 0.0;
        this.snapped = false;
        this.rangeCase = Std.int(Std.int(cast 11) * 1.5);
        this.powerDistMul = 1.5;
        super.set_targetable(false);
        this.launchCy = cy;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(cx, cy, Std.int(Std.int(cast 11) * 0.7)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var77 in 0...dhElementsCount) {
            if (!dh.all[var77].out) {
                item2 = dh.all[var77].item;
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.map;
                }
                x2 = item2.x;
                var88 = item2.y - 1;
                if (x2 < 0 || x2 >= var23.wid || var88 < 0 || var88 >= var23.hei || var23.collisions[x2 + var88 * var23.wid] & 1 != 0) {
                    if (this._level == null) {
                        var28 = null;
                    } else {
                        var28 = this._level.map;
                    }
                    x3 = item2.x;
                    y2 = item2.y;
                    var120 = !(x3 < 0 || x3 >= var28.wid || y2 < 0 || y2 >= var28.hei || var28.collisions[x3 + y2 * var28.wid] & 1 != 0);
                } else {
                    var120 = false;
                }
                if (var120) {
                    if (this._level == null) {
                        var122 = null;
                    } else {
                        var122 = this._level.map;
                    }
                    x4 = item2.x;
                    var127 = item2.y - 1;
                    var35 = x4 >= 0 && x4 < var122.wid && var127 >= 0 && var127 < var122.hei;
                } else {
                    var35 = false;
                }
                var132 = !var35;
            } else {
                var132 = false;
            }
            if (var132) {
                dh.all[var77].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var142 in 0...dhElementsCount2) {
            if (!dh.all[var142].out) {
                item3 = dh.all[var142].item;
                var160 = !super.sightCheckCase(item3.x, item3.y, false, null) || cy < item3.y;
            } else {
                var160 = false;
            }
            if (var160) {
                dh.all[var142].out = true;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56728) : Array<en.active.CeilTurret>)) {
            if (e != this && e.target != null) {
                dhElementsCount3 = dh.elementsCount;
                for (var178 in 0...dhElementsCount3) {
                    if (!dh.all[var178].out) {
                        item4 = dh.all[var178].item;
                        var197 = item4.x == e.target.cx && item4.y == e.target.cy;
                    } else {
                        var197 = false;
                    }
                    if (var197) {
                        dh.all[var178].out = true;
                    }
                }
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var206 in 0...dhElementsCount4) {
            if (!dh.all[var206].out) {
                var222 = cx - (dh.all[var206].item : h2d.col.IPoint).x;
                var224 = (var222 < 0.0 ? -var222 : var222) > 4.0;
            } else {
                var224 = false;
            }
            if (var224) {
                dh.all[var206].out = true;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var233 in 0...dhElementsCount5) {
            if (!dh.all[var233].out) {
                if (this._level == null) {
                    var241 = null;
                } else {
                    var241 = this._level.map;
                }
                if (!(cx - 1 < 0 || cx - 1 >= var241.wid || cy < 0 || cy >= var241.hei || var241.collisions[cx - 1 + cy * var241.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var263 = null;
                    } else {
                        var263 = this._level.map;
                    }
                    var283 = cx + 1 < 0 || cx + 1 >= var263.wid || cy < 0 || cy >= var263.hei || var263.collisions[cx + 1 + cy * var263.wid] & 1 != 0;
                } else {
                    var283 = true;
                }
                var286 = dh.all[var233];
                var286.score += (var283 ? -4.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var294 in 0...dhElementsCount6) {
            if (!dh.all[var294].out) {
                item5 = dh.all[var294].item;
                var311 = this.cx + this.xr;
                var318 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var322 = item5.x + 0.5;
                var325 = item5.y + 0.5;
                var328 = dh.all[var294];
                var328.score += -Math.sqrt((var311 - var322) * (var311 - var322) + (var318 - var325) * (var318 - var325));
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var341 in 0...dhElementsCount7) {
            if (!dh.all[var341].out) {
                var356 = cx - (dh.all[var341].item : h2d.col.IPoint).x;
                var359 = dh.all[var341];
                var359.score += -(var356 < 0 ? -var356 : var356) * 2.5;
            }
        }
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt != null) {
            this.target = new tool.CPoint(pt.x, pt.y);
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_ceillingturret_deploy.wav", hxd.res.Sound) : hxd.res.Sound), cx * 24, cy * 24, 0.6, null, null);
    }

    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.CeilTurret {
        var e: en.active.CeilTurret = new en.active.CeilTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "ceilTurretCore", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.links = ([] : Array<HSprite>);
        this.balloons = ([] : Array<HSprite>);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements.groups.exists("ceilTurretBalloon") || (assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ceilTurretBalloon";
        }
        var var26: ((Int) -> Int) = (null == null ? Std.random : null);
        var var19: Int = (assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length;
        var19 = var26(var19);
        var var55: Null<Int> = var19;
        if (var55 == null) {
            var55 = 0;
        }
        var e: HSprite = new HSprite(assetsGameElements, "ceilTurretBalloon", var55, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
        this.balloons.push(e);
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 1.0;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (l in this.links) {
            l.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var e: HSprite = null;
        for (e_it in this.links) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.links = null;
        for (e in this.balloons) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.balloons = null;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 10.0;
    }

    public override function initStats(): Void {
        var var5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String = "";
        super.initStats();
        if (this.floating) {
            var shootCdS2: Float = this.shootCdS;
            if (this.item == null) {
                var5 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam38):
                            var11 = enumParam38;
                        case Active(enumParam39):
                            var11 = enumParam39;
                        case Talisman(enumParam40):
                            var11 = enumParam40;
                        case BagItem(enumParam41):
                            var11 = enumParam41;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam42):
                            var11 = enumParam42;
                        case PreciousLoot(enumParam43):
                            var11 = enumParam43;
                        case Meta(enumParam44):
                            var11 = enumParam44;
                        case Perk(enumParam45):
                            var11 = enumParam45;
                        case Skin(enumParam46):
                            var11 = enumParam46;
                        case Head(enumParam47):
                            var11 = enumParam47;
                        case Aspect(enumParam48):
                            var11 = enumParam48;
                        case BossRushStatueUnlock(enumParam49):
                            var11 = enumParam49;
                    }
                    item3._itemData = dataItem.byId.get(var11);
                }
                var5 = item3._itemData;
            }
            this.shootCdS = shootCdS2 * cast(var5.props.debuff, Float);
        }
        super.clearActiveCells();
        Bresenham.iterateDisc(0, 0, this.rangeCase, function(x: Int, y: Int) {
        if (this.sightCheckCase(this.cx + x, this.cy + y, false, null)) {
            this.addActiveCell(x, y);
        }
    });
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        return false;
    }

    public override function getAttackTarget(): Entity {
        var t: tool.TargetHelper;
        if (this.snapped || this.floating) {
            if (this.affects[37].length <= 0) {
                t = this._team.get_targetHelper().init(this);
                t.filterByDeltaCells(this.activeCells);
                t.filterBySight(null, false, null);
                t.filterInCollisions();
                t.filterUntargetables();
                t.filterByClass(en.Mob);
                t.importantMob(3.0);
                t.weaks(2.5);
                t.wounded(0.5);
                return t.getBest();
            }
        }
        return null;
    }

    public override function shoot(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String = "";
        var var114: Float;
        var var226: String;
        var var34: Array<Float>;
        var var129: Float;
        var var135: Float;
        var var140: Float;
        var var152: Float;
        var var165: Float;
        var var183: Float;
        var var199: Float;
        var var207: Float;
        var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var261: Float;
        var pivot2: SpritePivot;
        var var54: LibGroup;
        var var314: LibGroup;
        var var57: FrameData;
        var var364: Float;
        super.shoot(e);
        var cd2: tool.Cooldown = this.cd;
        var var81: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var81 >= get2.frames || !false) {
            if (var81 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var81;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var81);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item == null) {
            var16 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam394):
                        var21 = enumParam394;
                    case Active(enumParam395):
                        var21 = enumParam395;
                    case Talisman(enumParam396):
                        var21 = enumParam396;
                    case BagItem(enumParam397):
                        var21 = enumParam397;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam398):
                        var21 = enumParam398;
                    case PreciousLoot(enumParam399):
                        var21 = enumParam399;
                    case Meta(enumParam400):
                        var21 = enumParam400;
                    case Perk(enumParam401):
                        var21 = enumParam401;
                    case Skin(enumParam402):
                        var21 = enumParam402;
                    case Head(enumParam403):
                        var21 = enumParam403;
                    case Aspect(enumParam404):
                        var21 = enumParam404;
                    case BossRushStatueUnlock(enumParam405):
                        var21 = enumParam405;
                }
                item3._itemData = dataItem.byId.get(var21);
            }
            var16 = item3._itemData;
        }
        var propsDps: Dynamic = var16.props.dps;
        if (propsDps == null) {
            var114 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var114 = cast(propsDps, Float);
                case TBool:
                    var114 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var31):
                    if (var31 != hl.types.ArrayBase) {
                        if (var31 != String) {
                            var114 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var226 = null;
                            } else {
                                var226 = Std.string(propsDps);
                            }
                            var21 = var226.substr(1, 999);
                            var114 = cast(Std.parseInt("0x" + var21), Int);
                        }
                    } else {
                        var34 = propsDps;
                        if (var34.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var129 = var34[0];
                                if (null == null) {
                                    var135 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var140 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var140;
                                    var135 = 0.9 + ((Std.int(var140) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var152 = var129 * var135;
                                if (Type.typeof(var34[0]) == Type.ValueType.TInt) {
                                    var165 = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0)));
                                } else {
                                    var165 = var152;
                                }
                                var114 = var165;
                            } else {
                                var114 = var34[0];
                            }
                        } else {
                            if (false) {
                                var114 = (var34[0] + var34[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var183 = var34[0];
                                    var114 = var183 + Math.random() * (var34[1] - var183);
                                } else {
                                    var199 = var34[0];
                                    var207 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var207;
                                    var114 = var199 + ((Std.int(var207) & 1073741823) : Int) % 10007 / 10007.0 * (var34[1] - var199);
                                }
                            }
                        }
                    }
                default:
                    var114 = 0.0;
            }
        }
        if (this.item == null) {
            var44 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam406):
                        var21 = enumParam406;
                    case Active(enumParam407):
                        var21 = enumParam407;
                    case Talisman(enumParam408):
                        var21 = enumParam408;
                    case BagItem(enumParam409):
                        var21 = enumParam409;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam410):
                        var21 = enumParam410;
                    case PreciousLoot(enumParam411):
                        var21 = enumParam411;
                    case Meta(enumParam412):
                        var21 = enumParam412;
                    case Perk(enumParam413):
                        var21 = enumParam413;
                    case Skin(enumParam414):
                        var21 = enumParam414;
                    case Head(enumParam415):
                        var21 = enumParam415;
                    case Aspect(enumParam416):
                        var21 = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        var21 = enumParam417;
                }
                item4._itemData = dataItem2.byId.get(var21);
            }
            var44 = item4._itemData;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var114 * cast(var44.props.effectCD, Float));
        atk.breachBonus = -1.0;
        if (e == null) {
            var261 = 0.0;
        } else {
            var261 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        var b: en.Bullet = new en.Bullet(this, atk, var261, 1.0, "smallArrow");
        b.init();
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "organicArrow") {
            bSpr.groupName = "organicArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var54 = lib3.currentGroup;
            } else {
                var54 = lib3.groups.get(groupName2);
            }
            bSpr.group = var54;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var314 = lib2.currentGroup;
            } else {
                var314 = lib2.groups.get(groupName3);
            }
            if (var314 == null) {
                var57 = null;
            } else {
                var57 = var314.frames[0];
            }
            bSpr.frameData = var57;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        b.addAllAffixesFrom(this.item);
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(4370515, 0.5, null);
        b.beforeHit = (e, atk) -> atk.setTag(2, e.affects[90].length > 0);
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        if (e == null) {
            var364 = 0.0;
        } else {
            var364 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        fx2.shoot(shootX, shootY, var364, b.getTailColor());
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_ceillingturret_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
        this.dy = 0.0;
        if (this.target == null && !this.snapped) {
            this.snap();
        }
    }

    public override function postUpdate(): Void {
        var spr6: HSprite;
        var var91: Float;
        var spr7: HSprite;
        var var103: Float;
        var spr8: HSprite;
        var var115: Float;
        var spr9: HSprite;
        var var127: Float;
        var var134: pr.Game;
        var ftime2: Float;
        var var141: Float;
        var r: Float;
        var var161: Float;
        var var175: Float;
        var var184: Float;
        var var203: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(413138944)) {
            var spr2: HSprite = this.spr;
            var var38: Float = tool.Cooldown.inlineL243(spr2.x, Math.random() * 2.0 * (Std.random(2) * 2 - 1), this.cd, 413138944);
            spr2.posChanged = true;
            spr2.x = var38;
            var spr3: HSprite = this.spr;
            var var55: Float = tool.Cooldown.inlineL243(spr3.y, Math.random() * (Std.random(2) * 2 - 1), this.cd, 413138944);
            spr3.posChanged = true;
            spr3.y = var55;
        }
        if (!this.snapped && !this.floating) {
            var spr4: HSprite = this.spr;
            var var66: Float = spr4.scaleX + 0.2 * Math.cos(pr.Game.ME.ftime * 0.6);
            spr4.posChanged = true;
            spr4.scaleX = var66;
            var spr5: HSprite = this.spr;
            var var78: Float = spr5.scaleY + 0.3 * Math.sin(pr.Game.ME.ftime * 0.6);
            spr5.posChanged = true;
            spr5.scaleY = var78;
        } else {
            if (this.floating) {
                spr6 = this.spr;
                var91 = spr6.scaleX + 0.07 * Math.cos(pr.Game.ME.ftime * 0.1);
                spr6.posChanged = true;
                spr6.scaleX = var91;
                spr7 = this.spr;
                var103 = spr7.scaleY + 0.05 * Math.sin(pr.Game.ME.ftime * 0.1);
                spr7.posChanged = true;
                spr7.scaleY = var103;
                spr8 = this.spr;
                var115 = spr8.x + 3.0 * Math.cos(pr.Game.ME.ftime * 0.028);
                spr8.posChanged = true;
                spr8.x = var115;
                spr9 = this.spr;
                var127 = spr9.y + 7.0 * Math.cos(pr.Game.ME.ftime * 0.017);
                spr9.posChanged = true;
                spr9.y = var127;
            }
        }
        var i: Int = 0;
        var e: HSprite = null;
        for (e_it in this.links) {
            e = e_it;
            var134 = pr.Game.ME;
            ftime2 = var134.ftime;
            var141 = Math.cos(var134.ftime * 0.1 + i * 2);
            e.posChanged = true;
            e.scaleY = 1.0 + 0.1 * var141;
            i++;
        }
        i = 0;
        var w: Int = 15;
        for (e in this.balloons) {
            if (this.balloons.length == 1) {
                r = 0.5;
            } else {
                r = i / (this.balloons.length - 1);
            }
            e.posChanged = true;
            if (this.spr != null) {
                var161 = this.spr.x;
            } else {
                var161 = (this.cx + this.xr) * 24.0;
            }
            e.x = var161 - w * 0.5 + w * r;
            if (this.spr != null) {
                var175 = this.spr.y;
            } else {
                var175 = (this.cy + this.yr) * 24.0;
            }
            var184 = Math.cos(i);
            e.posChanged = true;
            e.y = var175 - 20.0 + var184 * 2.0;
            var203 = Math.cos(i * 2 + pr.Game.ME.ftime * (0.04 + i * 0.02));
            e.posChanged = true;
            e.rotation = -0.1 + 0.2 * r + var203 * 0.1;
            i++;
        }
    }

    public function startFloating(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String = "";
        var cdInst2: tool.Cooldown.CdInst;
        var e: HSprite;
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        var var51: Float = Math.ffloor(0.7 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var51 >= get2.frames || !false) {
            if (var51 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var51;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var51);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.floating = true;
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam305):
                        var20 = enumParam305;
                    case Active(enumParam306):
                        var20 = enumParam306;
                    case Talisman(enumParam307):
                        var20 = enumParam307;
                    case BagItem(enumParam308):
                        var20 = enumParam308;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam309):
                        var20 = enumParam309;
                    case PreciousLoot(enumParam310):
                        var20 = enumParam310;
                    case Meta(enumParam311):
                        var20 = enumParam311;
                    case Perk(enumParam312):
                        var20 = enumParam312;
                    case Skin(enumParam313):
                        var20 = enumParam313;
                    case Head(enumParam314):
                        var20 = enumParam314;
                    case Aspect(enumParam315):
                        var20 = enumParam315;
                    case BossRushStatueUnlock(enumParam316):
                        var20 = enumParam316;
                }
                item3._itemData = dataItem.byId.get(var20);
            }
            var15 = item3._itemData;
        }
        var var91: Float = Math.ffloor(cast(var15.props.duration, Float) * cd4.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1881145344);
        if (get3 == null || var91 >= get3.frames || !false) {
            if (var91 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var91;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1881145344, var91);
                    cd3.fastCheck.set(-1881145344, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var e: HSprite = null;
        for (e_it in this.balloons) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.balloons = ([] : Array<HSprite>);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements.groups.exists("ceilTurretBalloon") || (assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ceilTurretBalloon";
        }
        var var34: ((Int) -> Int) = (null == null ? Std.random : null);
        var var24: Int = (assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length;
        var24 = var34(var24);
        var var35: Null<Int> = var24;
        if (var35 == null) {
            var35 = 0;
        }
        e = new HSprite(assetsGameElements, "ceilTurretBalloon", var35, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
        this.balloons.push(e);
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 1.0;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        var var150: Float = 0.6 + Math.random() * 0.20000000000000007;
        e.posChanged = true;
        e.scaleX = var150;
        e.posChanged = true;
        e.scaleY = var150;
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements2.groups.exists("ceilTurretBalloon") || (assetsGameElements2.groups.get("ceilTurretBalloon") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ceilTurretBalloon";
        }
        var var169: ((Int) -> Int) = (null == null ? Std.random : null);
        var var25: Int = (assetsGameElements2.groups.get("ceilTurretBalloon") : LibGroup).frames.length;
        var25 = var169(var25);
        var var175: Null<Int> = var25;
        if (var175 == null) {
            var175 = 0;
        }
        var e1: HSprite = new HSprite(assetsGameElements2, "ceilTurretBalloon", var175, null);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = 0.0;
        e1Pivot.centerFactorY = 0.0;
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_FRONT_HERO);
        this.balloons.push(e1);
        var e1Pivot2: SpritePivot = e1.pivot;
        e1Pivot2.centerFactorX = 0.5;
        e1Pivot2.centerFactorY = 1.0;
        e1Pivot2.usingFactor = true;
        e1Pivot2.isUndefined = false;
        var var199: Float = 0.9 + Math.random() * 0.09999999999999998;
        e1.posChanged = true;
        e1.scaleX = var199;
        e1.posChanged = true;
        e1.scaleY = var199;
        var assetsGameElements3: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements3.groups.exists("ceilTurretBalloon") || (assetsGameElements3.groups.get("ceilTurretBalloon") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ceilTurretBalloon";
        }
        var var218: ((Int) -> Int) = (null == null ? Std.random : null);
        var var44: Int = (assetsGameElements3.groups.get("ceilTurretBalloon") : LibGroup).frames.length;
        var44 = var218(var44);
        var var224: Null<Int> = var44;
        if (var224 == null) {
            var224 = 0;
        }
        var e11: HSprite = new HSprite(assetsGameElements3, "ceilTurretBalloon", var224, null);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = 0.0;
        e11Pivot.centerFactorY = 0.0;
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_FRONT_HERO);
        this.balloons.push(e11);
        var e11Pivot2: SpritePivot = e11.pivot;
        e11Pivot2.centerFactorX = 0.5;
        e11Pivot2.centerFactorY = 1.0;
        e11Pivot2.usingFactor = true;
        e11Pivot2.isUndefined = false;
        var var248: Float = 0.9 + Math.random() * 0.09999999999999998;
        e11.posChanged = true;
        e11.scaleX = var248;
        e11.posChanged = true;
        e11.scaleY = var248;
        var assetsGameElements4: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements4.groups.exists("ceilTurretBalloon") || (assetsGameElements4.groups.get("ceilTurretBalloon") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ceilTurretBalloon";
        }
        var var267: ((Int) -> Int) = (null == null ? Std.random : null);
        var var45: Int = (assetsGameElements4.groups.get("ceilTurretBalloon") : LibGroup).frames.length;
        var45 = var267(var45);
        var var273: Null<Int> = var45;
        if (var273 == null) {
            var273 = 0;
        }
        e = new HSprite(assetsGameElements4, "ceilTurretBalloon", var273, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot3: SpritePivot = e.pivot;
        ePivot3.centerFactorX = 0.0;
        ePivot3.centerFactorY = 0.0;
        ePivot3.usingFactor = true;
        ePivot3.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
        this.balloons.push(e);
        var ePivot4: SpritePivot = e.pivot;
        ePivot4.centerFactorX = 0.5;
        ePivot4.centerFactorY = 1.0;
        ePivot4.usingFactor = true;
        ePivot4.isUndefined = false;
        var var299: Float = 0.6 + Math.random() * 0.20000000000000007;
        e.posChanged = true;
        e.scaleX = var299;
        e.posChanged = true;
        e.scaleY = var299;
        this.initStats();
    }

    public function snap(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var e: HSprite;
        var item2: tool.CPoint;
        var var142: Float;
        var var149: Float;
        var var152: Float;
        var var154: Float;
        var var157: tool.DecisionHelper.DecisionElement;
        var item3: tool.CPoint;
        var var187: Float;
        var var194: Float;
        var var197: Float;
        var var200: Float;
        var var203: tool.DecisionHelper.DecisionElement;
        var var228: tool.DecisionHelper.DecisionElement;
        var pt: tool.CPoint;
        var eFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var70: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        this._level.fx.ceilTurretSnap((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        var var94: Float = Math.ffloor(0.7 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var94 >= get2.frames || !false) {
            if (var94 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var94;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var94);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.snapped = true;
        this.floating = false;
        this.snapTimer = 0.0;
        this.initStats();
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_ceillingturret_deploy.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
        var e: HSprite = null;
        for (e_it in this.balloons) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.balloons = ([] : Array<HSprite>);
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var marks: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        Bresenham.iterateDisc(this.cx, this.cy, 4, (__anon_21598).bind(__ClosureCtx_8264.Ctx(pts, marks, this), _, _));
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var130 in 0...dhElementsCount) {
            if (!dh.all[var130].out) {
                item2 = dh.all[var130].item;
                var142 = this.cx + this.xr;
                var149 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var152 = item2.cx + 0.5;
                var154 = item2.cy + 0.5;
                var157 = dh.all[var130];
                var157.score += (Math.sqrt((var142 - var152) * (var142 - var152) + (var149 - var154) * (var149 - var154)) <= 2.0 ? -3.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var171 in 0...dhElementsCount2) {
            if (!dh.all[var171].out) {
                item3 = dh.all[var171].item;
                var187 = this.cx + this.xr;
                var194 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var197 = item3.cx + 0.5;
                var200 = item3.cy + 0.5;
                var203 = dh.all[var171];
                var203.score += -Math.sqrt((var187 - var197) * (var187 - var197) + (var194 - var200) * (var194 - var200));
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var219 in 0...dhElementsCount3) {
            if (!dh.all[var219].out) {
                var228 = dh.all[var219];
                var228.score += ((dh.all[var219].item : tool.CPoint).cy < this.cy ? 0.5 : 0.0);
            }
        }
        var i: Int = 0;
        while (i < 5) {
            i++;
            pt = dh.getBest();
            if (pt != null) {
                var tx: Float = (pt.cx + 0.5) * 24.0 + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                var ty: Float = (pt.cy + 0.5) * 24.0 + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                var var38: Int = dh.elementsCount;
                for (var274 in 0...var38) {
                    if (!dh.all[var274].out) {
                        if (dh.all[var274].item == pt) {
                            dh.all[var274].out = true;
                        }
                    }
                }
                var assetsGameElements: SpriteLib = Assets.gameElements;
                if (0 < 0 || !assetsGameElements.groups.exists("ceilTurretLink") || (assetsGameElements.groups.get("ceilTurretLink") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "ceilTurretLink";
                }
                var var58: ((Int) -> Int) = (null == null ? Std.random : null);
                var38 = (assetsGameElements.groups.get("ceilTurretLink") : LibGroup).frames.length;
                var38 = var58(var38);
                var var59: Null<Int> = var38;
                if (var59 == null) {
                    var59 = 0;
                }
                e = new HSprite(assetsGameElements, "ceilTurretLink", var59, null);
                if (null != null) {
                    null.addChild(e);
                }
                var ePivot: SpritePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
                var ePivot2: SpritePivot = e.pivot;
                ePivot2.centerFactorX = 0.05;
                ePivot2.centerFactorY = 0.5;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                var var336: Float = (this.cx + this.xr) * 24.0 + Math.random() * 6.0 * (Std.random(2) * 2 - 1);
                var var358: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                e.posChanged = true;
                e.x = var336;
                e.posChanged = true;
                e.y = var358;
                var var365: Float = Math.atan2(ty - e.y, tx - e.x);
                e.posChanged = true;
                e.rotation = var365;
                var eX: Float = e.x;
                var eY: Float = e.y;
                var var376: Float = Math.sqrt((eX - tx) * (eX - tx) + (eY - ty) * (eY - ty));
                if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                    eFrameData = e.frameData;
                    e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                    e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                    realX2 = eFrameData.realX;
                    realY2 = eFrameData.realY;
                    realWid2 = eFrameData.realWid;
                    realHei2 = eFrameData.realHei;
                    var70 = new h2d.col.IPoint();
                    if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                        var70.x = -Std.int(e.pivot.coordX + realX2);
                        var70.y = -Std.int(e.pivot.coordY + realY2);
                    } else {
                        if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                            var70.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                            var70.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    rawTileWidth = e.rawTile.width;
                    rawTileHeight = e.rawTile.height;
                    var70 = new h2d.col.IPoint();
                    if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                        var70.x = -Std.int(e.pivot.coordX);
                        var70.y = -Std.int(e.pivot.coordY);
                    } else {
                        if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                            var70.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                            var70.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                        }
                    }
                }
                e.rawTile.dx = var70.x;
                e.rawTile.dy = var70.y;
                e.posChanged = true;
                e.scaleX = var376 / e.rawTile.width;
                this.links.push(e);
            }
        }
        this._level.scroller.over(this.spr);
    }

    public function explode(): Void {
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7121686, 9506575, 0.5);
        this._level.fx.gibExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        var var4: LevelMap;
        var cx2: Int;
        var var33: Int;
        var var46: Bool;
        var var64: LevelMap;
        var cx3: Int;
        var var69: Int;
        var var17: Bool;
        var cd2: tool.Cooldown;
        var var89: Float;
        var var21: Bool;
        var var95: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var a: Float;
        var var189: LevelMap;
        var var214: Bool;
        super.fixedUpdate();
        if (!this.snapped && !this.floating) {
            if (this.target == null) {
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                cx2 = this.cx;
                var33 = this.cy - 1;
                var46 = !(cx2 < 0 || cx2 >= var4.wid || var33 < 0 || var33 >= var4.hei || var4.collisions[cx2 + var33 * var4.wid] & 1 != 0) || this.yr > 0.0;
            } else {
                var46 = false;
            }
            if (var46) {
                this.snapTimer += 1.0;
                this.dy -= this.gravity;
            }
            if (this.target == null && (this.launchCy - this.cy >= 5 || super.distToGroundCase() >= 8.0)) {
                this.startFloating();
            }
            if (!this.snapped && this.target == null && this.dy < 0.0) {
                if (this._level == null) {
                    var64 = null;
                } else {
                    var64 = this._level.map;
                }
                cx3 = this.cx;
                var69 = this.cy - 1;
                var17 = cx3 < 0 || cx3 >= var64.wid || var69 < 0 || var69 >= var64.hei || var64.collisions[cx3 + var69 * var64.wid] & 1 != 0;
            } else {
                var17 = false;
            }
            if (var17) {
                this.snap();
            }
            if (this.target != null) {
                cd2 = this.cd;
                var89 = 99999.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(914358272)) {
                    var21 = true;
                } else {
                    var95 = Math.ffloor(var89 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(914358272);
                    if (get2 == null || var95 >= get2.frames || !false) {
                        if (var95 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var95;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(914358272, var95);
                                cd2.fastCheck.set(914358272, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var21 = false;
                }
                if (!var21) {
                    this._level.fx.trapShine((this.target.cx + 0.5) * 24.0, (this.target.cy + 0.5) * 24.0, 8635452);
                }
                a = Math.atan2((this.target.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.target.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * this.gravity;
                this.dy += Math.sin(a) * this.gravity;
                if (this.cx == this.target.cx && this.cy == this.target.cy) {
                    this.snap();
                    super.setPosCase(this.target.cx, this.target.cy, 0.5, cast 1);
                }
            }
        }
        if (this.floating && !this.cd.fastCheck.exists(-1881145344)) {
            this.explode();
        }
        if (this.snapped && this.target != null) {
            if (this._level == null) {
                var189 = null;
            } else {
                var189 = this._level.map;
            }
            var targetCx: Int = this.target.cx;
            var var196: Int = this.target.cy - 1;
            var214 = !(targetCx < 0 || targetCx >= var189.wid || var196 < 0 || var196 >= var189.hei || var189.collisions[targetCx + var196 * var189.wid] & 1 != 0);
        } else {
            var214 = false;
        }
        if (var214) {
            this.explode();
        }
        if (this.snapTimer >= 75.0) {
            this.explode();
        }
    }

    public override function getCLID(): Int {
        return en.active.CeilTurret.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rangeCase2: Int = this.rangeCase;
        if (rangeCase2 >= 0 && rangeCase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rangeCase2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rangeCase2);
            @:privateAccess out4.pos += 4;
        }
        var snapTimer2: Float = this.snapTimer;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), snapTimer2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, snapTimer2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var var64: Int = (this.snapped ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var64;
        var var74: Int = (this.floating ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out7.b);
        var pos5: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos5 + 1;
        b5[pos5] = var74;
        __ctx.addKnownRef(this.target);
        var launchCy2: Int = this.launchCy;
        if (launchCy2 >= 0 && launchCy2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = launchCy2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), launchCy2);
            @:privateAccess out10.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rangeCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("snapTimer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("snapped");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("floating");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("launchCy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.CeilTurret.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var15: Int = input2.get(inPos2);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeCase = var15;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.snapTimer = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.snapped = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.floating = input4.get(inPos4) != 0;
        this.target = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var43: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var45: Int = input5.get(inPos5);
        if (var45 == 128) {
            var45 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.launchCy = var45;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.CeilTurret.__eclids;
    }

    public static function __anon_21598(pts: __ClosureCtx_8264, marks: Int, this_: Int): Void {
        var var4: LevelMap;
        var map2: LevelMap;
        var var38: Bool;
        var map3: LevelMap;
        if ((switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level == null) {
            var4 = null;
        } else {
            var4 = (switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level.map;
        }
        if (marks < 0 || marks >= var4.wid || this_ < 0 || this_ >= var4.hei || var4.collisions[marks + this_ * var4.wid] & 1 != 0) {
            if ((switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level != null) {
                map2 = (switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level.map;
            }
            var coordId2: Int = Const.coordId(marks, this_);
            var38 = !(switch (pts) { case __ClosureCtx_8264.Ctx(_, __param, _): __param; }).exists(coordId2);
        } else {
            var38 = false;
        }
        if (var38) {
            if ((switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level != null) {
                map3 = (switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level.map;
            }
            var coordId3: Int = Const.coordId(marks, this_);
            (switch (pts) { case __ClosureCtx_8264.Ctx(_, __param, _): __param; }).set(coordId3, true);
            (switch (pts) { case __ClosureCtx_8264.Ctx(__param, _, _): __param; }).push(new tool.CPoint(marks, this_));
        }
    }
}
