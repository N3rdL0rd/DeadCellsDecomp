// This file has been completely decompiled.
package en.active;

import libs.Delayer;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class HorizontalTurret extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.HorizontalTurret);
    public static var __eclids: Array<Int> = [39015, 41031, 30318, 38538];

    public var rangeCase: Int;
    public var bow0: HSprite;
    public var bow1: HSprite;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
        this.set_leftBow(false);
        this.set_rightBow(false);
    }

    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.HorizontalTurret {
        var e: en.active.HorizontalTurret = new en.active.HorizontalTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "horizontalTurret", 0.5, 0.5, null, null, null, null);
        var var34: Null<Int> = 0;
        var var36: Null<Float> = 0.5;
        var var38: Null<Float> = 0.5;
        if (var38 == null) {
            var38 = 0.0;
        }
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var34 == null) {
            var34 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "turretBow", var34, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var36, Float);
        pivot2.centerFactorY = cast(var38, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.bow0 = hSprite;
        var var50: Null<Int> = 0;
        var var52: Null<Float> = 0.5;
        var var23: Null<Float> = 0.5;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var50 == null) {
            var50 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "turretBow", var50, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var52, Float);
        pivot3.centerFactorY = cast(var23, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.bow1 = hSprite2;
        this._level.scroller.addChildAt(this.bow0, Const.DP_ROOM_MAIN);
        this._level.scroller.addChildAt(this.bow1, Const.DP_ROOM_MAIN);
        var bow02: HSprite = this.bow0;
        var bow12: HSprite = this.bow1;
        bow12.posChanged = true;
        bow02.posChanged = true;
        bow02.scaleY = bow12.scaleY = 0.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.bow0 != null) {
            this.bow0.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.bow1 != null) {
            this.bow1.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var bow02: HSprite = this.bow0;
        if (bow02 != null && bow02.parent != null) {
            bow02.parent.removeChild(bow02);
        }
        var bow12: HSprite = this.bow1;
        if (bow12 != null && bow12.parent != null) {
            bow12.parent.removeChild(bow12);
        }
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int(Std.int(cast 11) * 1.5);
        var var15: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var15) {
            super.addActiveCell(x, -1);
            if ((x < 0 ? -x : x) >= 3) {
                super.addActiveCell(x, -2);
            }
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public function get_leftBow(): Bool {
        return this.cd.fastCheck.exists(-1958739968);
    }

    public function set_leftBow(v: Bool): Bool {
        var cdInst: tool.Cooldown.CdInst;
        if (v) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1958739968);
            if (get2 == null || var19 >= get2.frames || !false) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1958739968, var19);
                        cd2.fastCheck.set(-1958739968, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1958739968);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        if (this.get_leftBow() && this.get_rightBow()) {
            this.set_rightBow(false);
        }
        return this.get_leftBow();
    }

    public function get_rightBow(): Bool {
        return this.cd.fastCheck.exists(-1960837120);
    }

    public function set_rightBow(v: Bool): Bool {
        var cdInst: tool.Cooldown.CdInst;
        if (v) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1960837120);
            if (get2 == null || var19 >= get2.frames || !false) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1960837120, var19);
                        cd2.fastCheck.set(-1960837120, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1960837120);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        if (this.get_leftBow() && this.get_rightBow()) {
            this.set_leftBow(false);
        }
        return this.get_rightBow();
    }

    public override function getAttackTarget(): Entity {
        return this.pickTurretTarget(null);
    }

    public function pickTurretTarget(avoid: Entity): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, false, null);
        t.filterUntargetables();
        t.filterByClass(en.Mob);
        t.importantMob(3.0);
        t.weaks(2.5);
        if (avoid != null) {
            t.same(avoid, cast -10);
        }
        t.wounded(0.5);
        return t.getBest();
    }

    public override function shoot(e: Entity): Void {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String = "";
        super.shoot(e);
        this.subShoot(e, 1.0);
        var delayer2: Delayer = this.delayer;
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam51):
                        var12 = enumParam51;
                    case Active(enumParam52):
                        var12 = enumParam52;
                    case Talisman(enumParam53):
                        var12 = enumParam53;
                    case BagItem(enumParam54):
                        var12 = enumParam54;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam55):
                        var12 = enumParam55;
                    case PreciousLoot(enumParam56):
                        var12 = enumParam56;
                    case Meta(enumParam57):
                        var12 = enumParam57;
                    case Perk(enumParam58):
                        var12 = enumParam58;
                    case Skin(enumParam59):
                        var12 = enumParam59;
                    case Head(enumParam60):
                        var12 = enumParam60;
                    case Aspect(enumParam61):
                        var12 = enumParam61;
                    case BossRushStatueUnlock(enumParam62):
                        var12 = enumParam62;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        delayer2.addS(null, () -> {
        var var14: Bool;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var parent2: Entity = this.parent;
            var14 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var14 = true;
        }
        if (var14) {
            return;
        }
        var pickTurretTarget2: Entity = this.pickTurretTarget(e);
        this.subShoot(pickTurretTarget2, -2.0);
        return;
    }, cast(var6.props.duration2, Float));
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_turret_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
    }

    public function subShoot(e: Entity, offY: Float): Void {
        var sdir: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String = "";
        var var126: Float;
        var var239: String;
        var var37: Array<Float>;
        var var142: Float;
        var var148: Float;
        var var153: Float;
        var var165: Float;
        var var178: Float;
        var var196: Float;
        var var212: Float;
        var var220: Float;
        var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var274: Float;
        var var317: Float;
        if (e == null) {
            return;
        }
        if (e == null) {
            sdir = this.dir;
        } else {
            sdir = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (sdir == -1) {
            this.set_leftBow(true);
            var bow02: HSprite = this.bow0;
            bow02.posChanged = true;
            bow02.scaleX = 0.5;
            var bow03: HSprite = this.bow0;
            bow03.posChanged = true;
            bow03.scaleY += 0.5;
        }
        if (sdir == 1) {
            this.set_rightBow(true);
            var bow12: HSprite = this.bow1;
            bow12.posChanged = true;
            bow12.scaleX = 0.5;
            var bow13: HSprite = this.bow1;
            bow13.posChanged = true;
            bow13.scaleY += 0.5;
        }
        var cd2: tool.Cooldown = this.cd;
        var var92: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var92 >= get2.frames || !false) {
            if (var92 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var92;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var92);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item == null) {
            var20 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam341):
                        var25 = enumParam341;
                    case Active(enumParam342):
                        var25 = enumParam342;
                    case Talisman(enumParam343):
                        var25 = enumParam343;
                    case BagItem(enumParam344):
                        var25 = enumParam344;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam345):
                        var25 = enumParam345;
                    case PreciousLoot(enumParam346):
                        var25 = enumParam346;
                    case Meta(enumParam347):
                        var25 = enumParam347;
                    case Perk(enumParam348):
                        var25 = enumParam348;
                    case Skin(enumParam349):
                        var25 = enumParam349;
                    case Head(enumParam350):
                        var25 = enumParam350;
                    case Aspect(enumParam351):
                        var25 = enumParam351;
                    case BossRushStatueUnlock(enumParam352):
                        var25 = enumParam352;
                }
                item3._itemData = dataItem.byId.get(var25);
            }
            var20 = item3._itemData;
        }
        var propsDps: Dynamic = var20.props.dps;
        if (propsDps == null) {
            var126 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var126 = cast(propsDps, Float);
                case TBool:
                    var126 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var34):
                    if (var34 != hl.types.ArrayBase) {
                        if (var34 != String) {
                            var126 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var239 = null;
                            } else {
                                var239 = Std.string(propsDps);
                            }
                            var25 = var239.substr(1, 999);
                            var126 = cast(Std.parseInt("0x" + var25), Int);
                        }
                    } else {
                        var37 = propsDps;
                        if (var37.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var142 = var37[0];
                                if (null == null) {
                                    var148 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var153 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var153;
                                    var148 = 0.9 + ((Std.int(var153) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var165 = var142 * var148;
                                if (Type.typeof(var37[0]) == Type.ValueType.TInt) {
                                    var178 = Std.int((var165 > 0.0 ? var165 + 0.5 : (var165 < 0.0 ? var165 - 0.5 : 0.0)));
                                } else {
                                    var178 = var165;
                                }
                                var126 = var178;
                            } else {
                                var126 = var37[0];
                            }
                        } else {
                            if (false) {
                                var126 = (var37[0] + var37[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var196 = var37[0];
                                    var126 = var196 + Math.random() * (var37[1] - var196);
                                } else {
                                    var212 = var37[0];
                                    var220 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var220;
                                    var126 = var212 + ((Std.int(var220) & 1073741823) : Int) % 10007 / 10007.0 * (var37[1] - var212);
                                }
                            }
                        }
                    }
                default:
                    var126 = 0.0;
            }
        }
        if (this.item == null) {
            var46 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam353):
                        var25 = enumParam353;
                    case Active(enumParam354):
                        var25 = enumParam354;
                    case Talisman(enumParam355):
                        var25 = enumParam355;
                    case BagItem(enumParam356):
                        var25 = enumParam356;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam357):
                        var25 = enumParam357;
                    case PreciousLoot(enumParam358):
                        var25 = enumParam358;
                    case Meta(enumParam359):
                        var25 = enumParam359;
                    case Perk(enumParam360):
                        var25 = enumParam360;
                    case Skin(enumParam361):
                        var25 = enumParam361;
                    case Head(enumParam362):
                        var25 = enumParam362;
                    case Aspect(enumParam363):
                        var25 = enumParam363;
                    case BossRushStatueUnlock(enumParam364):
                        var25 = enumParam364;
                }
                item4._itemData = dataItem2.byId.get(var25);
            }
            var46 = item4._itemData;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var126 * cast(var46.props.effectCD, Float));
        atk.breachBonus = -1.0;
        if (e == null) {
            var274 = 0.0;
        } else {
            var274 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        var b: en.Bullet = new en.Bullet(this, atk, var274, 1.0, "smallArrow");
        b.init();
        b.offsetOrigin(0.0, offY);
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(11952445, 0.5, null);
        b.addAllAffixesFrom(this.item);
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), sdir, null, null, null);
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        if (e == null) {
            var317 = 0.0;
        } else {
            var317 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        fx2.shoot(shootX, shootY, var317, b.getTailColor());
    }

    public override function postUpdate(): Void {
        var d: Float;
        var var43: Float;
        var var88: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(413138944)) {
            d = -(Math.random() * 2.0);
        } else {
            d = 0.0;
        }
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += d;
        var bow02: HSprite = this.bow0;
        var var20: Float = this.get_shootX() - 10.0;
        var var22: Float = this.get_shootY() + d;
        bow02.posChanged = true;
        bow02.x = var20;
        bow02.posChanged = true;
        bow02.y = var22;
        var bow03: HSprite = this.bow0;
        bow03.posChanged = true;
        bow03.rotation = 3.14;
        var bow04: HSprite = this.bow0;
        bow04.posChanged = true;
        var scaleX2: Float = bow04.scaleX;
        var var34: Float = (1.0 - this.bow0.scaleX) * 0.6;
        bow04.scaleX = scaleX2 + var34;
        var bow05: HSprite = this.bow0;
        var scaleY2: Float = bow05.scaleY;
        if (this.get_leftBow()) {
            var43 = (1.0 - this.bow0.scaleY) * 0.5;
        } else {
            var43 = (0.0 - this.bow0.scaleY) * 0.35;
        }
        bow05.posChanged = true;
        bow05.scaleY = scaleY2 + var43;
        var bow12: HSprite = this.bow1;
        var var54: Float = this.get_shootX() + 10.0;
        var var56: Float = this.get_shootY() + d;
        bow12.posChanged = true;
        bow12.x = var54;
        bow12.posChanged = true;
        bow12.y = var56;
        var bow13: HSprite = this.bow1;
        bow13.posChanged = true;
        var scaleX3: Float = bow13.scaleX;
        var var67: Float = (1.0 - this.bow1.scaleX) * 0.5;
        bow13.scaleX = scaleX3 + var67;
        var bow14: HSprite = this.bow1;
        var scaleY3: Float = bow14.scaleY;
        var var72: Int = (this.get_rightBow() ? 1 : 0);
        bow14.posChanged = true;
        var bow1ScaleY: Float = this.bow1.scaleY;
        bow14.scaleY = scaleY3 + (var72 - bow1ScaleY) * 0.5;
        var bow15: HSprite = this.bow1;
        var scaleY4: Float = bow15.scaleY;
        if (this.get_rightBow()) {
            var88 = (1.0 - this.bow1.scaleY) * 0.5;
        } else {
            var88 = (0.0 - this.bow1.scaleY) * 0.35;
        }
        bow15.posChanged = true;
        bow15.scaleY = scaleY4 + var88;
    }

    public override function getCLID(): Int {
        return en.active.HorizontalTurret.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rangeCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.HorizontalTurret.__clid);
        return schema;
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
        this.rangeCase = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.HorizontalTurret.__eclids;
    }
}
