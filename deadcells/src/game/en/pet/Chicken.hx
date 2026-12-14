// This file has been completely decompiled.
package en.pet;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;
class Chicken extends en.Pet {
    public static var __eclids: Array<Int> = [23224, 48197, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.pet.Chicken);

    public var color: Int;
    public var tx: Float;
    public var ty: Float;
    public var delayedDirVal: Int;
    public var shoot: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var cdInst: tool.Cooldown.CdInst;
        this.delayedDirVal = 0;
        this.color = 2415519;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        var var37: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(689963008);
        if (get2 == null || var37 >= get2.frames || !false) {
            if (var37 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var37;
                } else {
                    cdInst = new tool.Cooldown.CdInst(689963008, var37);
                    cd2.fastCheck.set(689963008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.stopFlight();
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim("chickenFlyFront", 4, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18 && this.delayedDirVal != 0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("chickenFlySide", 3, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18;
    }, true, null);
        this.spr.get_anim().registerStateAnim("chickenPick", 2, null, () -> this.cd.fastCheck.exists(-1902116864), true, null);
        this.spr.get_anim().registerStateAnim("chickenIdleFront", 1, null, () -> this.delayedDirVal != 0, true, null);
        this.spr.get_anim().registerStateAnim("chickenIdleSide", 0, null, null, true, null);
        this.sprScaleX = this.sprScaleY = 1.5;
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var11: String = "";
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        var shoot2: OldSkill = this.shoot;
        if (this._baseInfCache == null) {
            var item20: tool.InventItem = this.item;
            if (item20._itemData == null) {
                dataItem11 = Data.item;
                kind12 = item20.kind;
                switch (kind12) {
                    case Weapon(enumParam78):
                        var11 = enumParam78;
                    case Active(enumParam79):
                        var11 = enumParam79;
                    case Talisman(enumParam80):
                        var11 = enumParam80;
                    case BagItem(enumParam81):
                        var11 = enumParam81;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam82):
                        var11 = enumParam82;
                    case PreciousLoot(enumParam83):
                        var11 = enumParam83;
                    case Meta(enumParam84):
                        var11 = enumParam84;
                    case Perk(enumParam85):
                        var11 = enumParam85;
                    case Skin(enumParam86):
                        var11 = enumParam86;
                    case Head(enumParam87):
                        var11 = enumParam87;
                    case Aspect(enumParam88):
                        var11 = enumParam88;
                    case BossRushStatueUnlock(enumParam89):
                        var11 = enumParam89;
                }
                item20._itemData = dataItem11.byId.get(var11);
            }
            var14 = item20._itemData;
            this._baseInfCache = var14;
        } else {
            var14 = this._baseInfCache;
        }
        var propsEffectCharge2: Null<Float> = var14.props.effectCharge;
        if (this._baseInfCache == null) {
            var item21: tool.InventItem = this.item;
            if (item21._itemData == null) {
                dataItem12 = Data.item;
                kind13 = item21.kind;
                switch (kind13) {
                    case Weapon(enumParam90):
                        var11 = enumParam90;
                    case Active(enumParam91):
                        var11 = enumParam91;
                    case Talisman(enumParam92):
                        var11 = enumParam92;
                    case BagItem(enumParam93):
                        var11 = enumParam93;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam94):
                        var11 = enumParam94;
                    case PreciousLoot(enumParam95):
                        var11 = enumParam95;
                    case Meta(enumParam96):
                        var11 = enumParam96;
                    case Perk(enumParam97):
                        var11 = enumParam97;
                    case Skin(enumParam98):
                        var11 = enumParam98;
                    case Head(enumParam99):
                        var11 = enumParam99;
                    case Aspect(enumParam100):
                        var11 = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        var11 = enumParam101;
                }
                item21._itemData = dataItem12.byId.get(var11);
            }
            var17 = item21._itemData;
            this._baseInfCache = var17;
        } else {
            var17 = this._baseInfCache;
        }
        shoot2.setTimers(cast(propsEffectCharge2, Float), cast(var17.props.effectCD, Float), null);
        var shootAng: Array<Float> = [0.0];
        this.shoot.dynOnChargeStart = () -> {
        var var4: Float;
        var target2: Entity = this.target;
        if (target2 == null) {
            var4 = 0.0;
        } else {
            var4 = Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - this.get_shootY(), (target2.cx + target2.xr) * 24.0 - this.get_shootX());
        }
        var var8: Array<Float> = shootAng;
        var8[0] = var4;
        return;
    };
        this.shoot.dynOnExecute = (this_) -> {
        var var62: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var81: en.pet.Chicken;
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var109: en.pet.Chicken;
        var var110: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var138: en.pet.Chicken;
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var140: en.pet.Chicken;
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var146: tool.InventItem;
        var var149: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var150: tool.InventItemKind;
        var var168: en.pet.Chicken;
        var var169: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var183: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var209: en.pet.Chicken;
        var var210: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps4: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item10: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var239: en.pet.Chicken;
        var var240: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var268: en.pet.Chicken;
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var270: en.pet.Chicken;
        var commonProps5: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var276: tool.InventItem;
        var var279: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var280: tool.InventItemKind;
        var var298: en.pet.Chicken;
        var var299: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var317: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var342: en.pet.Chicken;
        var var343: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps6: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item16: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var372: en.pet.Chicken;
        var var373: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item17: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var401: en.pet.Chicken;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var403: en.pet.Chicken;
        var commonProps7: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var409: tool.InventItem;
        var var412: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var413: tool.InventItemKind;
        var var431: en.pet.Chicken;
        var var432: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var438: Float;
        var var549: String;
        var var41: Array<Float>;
        var var453: Float;
        var var45: Float;
        var var463: Float;
        var var475: Float;
        var var488: Float;
        var var506: Float;
        var var522: Float;
        var var530: Float;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var605: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        this.cancelVelocities();
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var62 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam629):
                                    var16 = enumParam629;
                                case Active(enumParam630):
                                    var16 = enumParam630;
                                case Talisman(enumParam631):
                                    var16 = enumParam631;
                                case BagItem(enumParam632):
                                    var16 = enumParam632;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam633):
                                    var16 = enumParam633;
                                case PreciousLoot(enumParam634):
                                    var16 = enumParam634;
                                case Meta(enumParam635):
                                    var16 = enumParam635;
                                case Perk(enumParam636):
                                    var16 = enumParam636;
                                case Skin(enumParam637):
                                    var16 = enumParam637;
                                case Head(enumParam638):
                                    var16 = enumParam638;
                                case Aspect(enumParam639):
                                    var16 = enumParam639;
                                case BossRushStatueUnlock(enumParam640):
                                    var16 = enumParam640;
                            }
                            item3._itemData = dataItem.byId.get(var16);
                        }
                        var81 = this;
                        var19 = item3._itemData;
                        var81._baseInfCache = var19;
                    } else {
                        var19 = this._baseInfCache;
                    }
                    commonProps2 = var19.commonProps;
                    item5 = (commonProps2 : Data.Item_commonProps).item;
                    if (item5 == null) {
                        if (this._baseInfCache == null) {
                            item6 = this.item;
                            if (item6._itemData == null) {
                                dataItem2 = Data.item;
                                kind3 = item6.kind;
                                switch (kind3) {
                                    case Weapon(enumParam641):
                                        var16 = enumParam641;
                                    case Active(enumParam642):
                                        var16 = enumParam642;
                                    case Talisman(enumParam643):
                                        var16 = enumParam643;
                                    case BagItem(enumParam644):
                                        var16 = enumParam644;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam645):
                                        var16 = enumParam645;
                                    case PreciousLoot(enumParam646):
                                        var16 = enumParam646;
                                    case Meta(enumParam647):
                                        var16 = enumParam647;
                                    case Perk(enumParam648):
                                        var16 = enumParam648;
                                    case Skin(enumParam649):
                                        var16 = enumParam649;
                                    case Head(enumParam650):
                                        var16 = enumParam650;
                                    case Aspect(enumParam651):
                                        var16 = enumParam651;
                                    case BossRushStatueUnlock(enumParam652):
                                        var16 = enumParam652;
                                }
                                item6._itemData = dataItem2.byId.get(var16);
                            }
                            var109 = this;
                            var110 = item6._itemData;
                            var109._baseInfCache = var110;
                            var62 = var110;
                        } else {
                            var62 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = item7.kind;
                                switch (kind4) {
                                    case Weapon(enumParam653):
                                        var16 = enumParam653;
                                    case Active(enumParam654):
                                        var16 = enumParam654;
                                    case Talisman(enumParam655):
                                        var16 = enumParam655;
                                    case BagItem(enumParam656):
                                        var16 = enumParam656;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam657):
                                        var16 = enumParam657;
                                    case PreciousLoot(enumParam658):
                                        var16 = enumParam658;
                                    case Meta(enumParam659):
                                        var16 = enumParam659;
                                    case Perk(enumParam660):
                                        var16 = enumParam660;
                                    case Skin(enumParam661):
                                        var16 = enumParam661;
                                    case Head(enumParam662):
                                        var16 = enumParam662;
                                    case Aspect(enumParam663):
                                        var16 = enumParam663;
                                    case BossRushStatueUnlock(enumParam664):
                                        var16 = enumParam664;
                                }
                                item7._itemData = dataItem3.byId.get(var16);
                            }
                            var138 = this;
                            var21 = item7._itemData;
                            var138._baseInfCache = var21;
                        } else {
                            var21 = this._baseInfCache;
                        }
                        var140 = this;
                        commonProps3 = var21.commonProps;
                        item8 = (commonProps3 : Data.Item_commonProps).item;
                        var140._buffedInfCache = item8;
                        var62 = item8;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    var146 = this.item;
                    if (var146._itemData == null) {
                        var149 = Data.item;
                        var150 = var146.kind;
                        switch (var150) {
                            case Weapon(enumParam665):
                                var16 = enumParam665;
                            case Active(enumParam666):
                                var16 = enumParam666;
                            case Talisman(enumParam667):
                                var16 = enumParam667;
                            case BagItem(enumParam668):
                                var16 = enumParam668;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam669):
                                var16 = enumParam669;
                            case PreciousLoot(enumParam670):
                                var16 = enumParam670;
                            case Meta(enumParam671):
                                var16 = enumParam671;
                            case Perk(enumParam672):
                                var16 = enumParam672;
                            case Skin(enumParam673):
                                var16 = enumParam673;
                            case Head(enumParam674):
                                var16 = enumParam674;
                            case Aspect(enumParam675):
                                var16 = enumParam675;
                            case BossRushStatueUnlock(enumParam676):
                                var16 = enumParam676;
                        }
                        var146._itemData = var149.byId.get(var16);
                    }
                    var168 = this;
                    var169 = var146._itemData;
                    var168._baseInfCache = var169;
                    var62 = var169;
                } else {
                    var62 = this._baseInfCache;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                var146 = this.item;
                if (var146._itemData == null) {
                    var149 = Data.item;
                    var150 = var146.kind;
                    switch (var150) {
                        case Weapon(enumParam677):
                            var16 = enumParam677;
                        case Active(enumParam678):
                            var16 = enumParam678;
                        case Talisman(enumParam679):
                            var16 = enumParam679;
                        case BagItem(enumParam680):
                            var16 = enumParam680;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam681):
                            var16 = enumParam681;
                        case PreciousLoot(enumParam682):
                            var16 = enumParam682;
                        case Meta(enumParam683):
                            var16 = enumParam683;
                        case Perk(enumParam684):
                            var16 = enumParam684;
                        case Skin(enumParam685):
                            var16 = enumParam685;
                        case Head(enumParam686):
                            var16 = enumParam686;
                        case Aspect(enumParam687):
                            var16 = enumParam687;
                        case BossRushStatueUnlock(enumParam688):
                            var16 = enumParam688;
                    }
                    var146._itemData = var149.byId.get(var16);
                }
                var168 = this;
                var169 = var146._itemData;
                var168._baseInfCache = var169;
                var62 = var169;
            } else {
                var62 = this._baseInfCache;
            }
        }
        var propsEffectCharge: Null<Float> = var62.props.effectCharge;
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var183 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item9 = this.item;
                        if (item9._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item9.kind;
                            switch (kind5) {
                                case Weapon(enumParam689):
                                    var16 = enumParam689;
                                case Active(enumParam690):
                                    var16 = enumParam690;
                                case Talisman(enumParam691):
                                    var16 = enumParam691;
                                case BagItem(enumParam692):
                                    var16 = enumParam692;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam693):
                                    var16 = enumParam693;
                                case PreciousLoot(enumParam694):
                                    var16 = enumParam694;
                                case Meta(enumParam695):
                                    var16 = enumParam695;
                                case Perk(enumParam696):
                                    var16 = enumParam696;
                                case Skin(enumParam697):
                                    var16 = enumParam697;
                                case Head(enumParam698):
                                    var16 = enumParam698;
                                case Aspect(enumParam699):
                                    var16 = enumParam699;
                                case BossRushStatueUnlock(enumParam700):
                                    var16 = enumParam700;
                            }
                            item9._itemData = dataItem4.byId.get(var16);
                        }
                        var209 = this;
                        var210 = item9._itemData;
                        var209._baseInfCache = var210;
                    } else {
                        var210 = this._baseInfCache;
                    }
                    commonProps4 = var210.commonProps;
                    item10 = (commonProps4 : Data.Item_commonProps).item;
                    if (item10 == null) {
                        if (this._baseInfCache == null) {
                            item11 = this.item;
                            if (item11._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item11.kind;
                                switch (kind6) {
                                    case Weapon(enumParam701):
                                        var16 = enumParam701;
                                    case Active(enumParam702):
                                        var16 = enumParam702;
                                    case Talisman(enumParam703):
                                        var16 = enumParam703;
                                    case BagItem(enumParam704):
                                        var16 = enumParam704;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam705):
                                        var16 = enumParam705;
                                    case PreciousLoot(enumParam706):
                                        var16 = enumParam706;
                                    case Meta(enumParam707):
                                        var16 = enumParam707;
                                    case Perk(enumParam708):
                                        var16 = enumParam708;
                                    case Skin(enumParam709):
                                        var16 = enumParam709;
                                    case Head(enumParam710):
                                        var16 = enumParam710;
                                    case Aspect(enumParam711):
                                        var16 = enumParam711;
                                    case BossRushStatueUnlock(enumParam712):
                                        var16 = enumParam712;
                                }
                                item11._itemData = dataItem5.byId.get(var16);
                            }
                            var239 = this;
                            var240 = item11._itemData;
                            var239._baseInfCache = var240;
                            var183 = var240;
                        } else {
                            var183 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item12 = this.item;
                            if (item12._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item12.kind;
                                switch (kind7) {
                                    case Weapon(enumParam713):
                                        var16 = enumParam713;
                                    case Active(enumParam714):
                                        var16 = enumParam714;
                                    case Talisman(enumParam715):
                                        var16 = enumParam715;
                                    case BagItem(enumParam716):
                                        var16 = enumParam716;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam717):
                                        var16 = enumParam717;
                                    case PreciousLoot(enumParam718):
                                        var16 = enumParam718;
                                    case Meta(enumParam719):
                                        var16 = enumParam719;
                                    case Perk(enumParam720):
                                        var16 = enumParam720;
                                    case Skin(enumParam721):
                                        var16 = enumParam721;
                                    case Head(enumParam722):
                                        var16 = enumParam722;
                                    case Aspect(enumParam723):
                                        var16 = enumParam723;
                                    case BossRushStatueUnlock(enumParam724):
                                        var16 = enumParam724;
                                }
                                item12._itemData = dataItem6.byId.get(var16);
                            }
                            var268 = this;
                            var24 = item12._itemData;
                            var268._baseInfCache = var24;
                        } else {
                            var24 = this._baseInfCache;
                        }
                        var270 = this;
                        commonProps5 = var24.commonProps;
                        item13 = (commonProps5 : Data.Item_commonProps).item;
                        var270._buffedInfCache = item13;
                        var183 = item13;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    var276 = this.item;
                    if (var276._itemData == null) {
                        var279 = Data.item;
                        var280 = var276.kind;
                        switch (var280) {
                            case Weapon(enumParam725):
                                var16 = enumParam725;
                            case Active(enumParam726):
                                var16 = enumParam726;
                            case Talisman(enumParam727):
                                var16 = enumParam727;
                            case BagItem(enumParam728):
                                var16 = enumParam728;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam729):
                                var16 = enumParam729;
                            case PreciousLoot(enumParam730):
                                var16 = enumParam730;
                            case Meta(enumParam731):
                                var16 = enumParam731;
                            case Perk(enumParam732):
                                var16 = enumParam732;
                            case Skin(enumParam733):
                                var16 = enumParam733;
                            case Head(enumParam734):
                                var16 = enumParam734;
                            case Aspect(enumParam735):
                                var16 = enumParam735;
                            case BossRushStatueUnlock(enumParam736):
                                var16 = enumParam736;
                        }
                        var276._itemData = var279.byId.get(var16);
                    }
                    var298 = this;
                    var299 = var276._itemData;
                    var298._baseInfCache = var299;
                    var183 = var299;
                } else {
                    var183 = this._baseInfCache;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                var276 = this.item;
                if (var276._itemData == null) {
                    var279 = Data.item;
                    var280 = var276.kind;
                    switch (var280) {
                        case Weapon(enumParam737):
                            var16 = enumParam737;
                        case Active(enumParam738):
                            var16 = enumParam738;
                        case Talisman(enumParam739):
                            var16 = enumParam739;
                        case BagItem(enumParam740):
                            var16 = enumParam740;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam741):
                            var16 = enumParam741;
                        case PreciousLoot(enumParam742):
                            var16 = enumParam742;
                        case Meta(enumParam743):
                            var16 = enumParam743;
                        case Perk(enumParam744):
                            var16 = enumParam744;
                        case Skin(enumParam745):
                            var16 = enumParam745;
                        case Head(enumParam746):
                            var16 = enumParam746;
                        case Aspect(enumParam747):
                            var16 = enumParam747;
                        case BossRushStatueUnlock(enumParam748):
                            var16 = enumParam748;
                    }
                    var276._itemData = var279.byId.get(var16);
                }
                var298 = this;
                var299 = var276._itemData;
                var298._baseInfCache = var299;
                var183 = var299;
            } else {
                var183 = this._baseInfCache;
            }
        }
        var t: Float = cast(propsEffectCharge, Float) + cast(var183.props.effectCD, Float);
        var parent2: Entity = this.parent;
        var item14: tool.InventItem = this.item;
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    var317 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = item4.kind;
                            switch (kind8) {
                                case Weapon(enumParam749):
                                    var16 = enumParam749;
                                case Active(enumParam750):
                                    var16 = enumParam750;
                                case Talisman(enumParam751):
                                    var16 = enumParam751;
                                case BagItem(enumParam752):
                                    var16 = enumParam752;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam753):
                                    var16 = enumParam753;
                                case PreciousLoot(enumParam754):
                                    var16 = enumParam754;
                                case Meta(enumParam755):
                                    var16 = enumParam755;
                                case Perk(enumParam756):
                                    var16 = enumParam756;
                                case Skin(enumParam757):
                                    var16 = enumParam757;
                                case Head(enumParam758):
                                    var16 = enumParam758;
                                case Aspect(enumParam759):
                                    var16 = enumParam759;
                                case BossRushStatueUnlock(enumParam760):
                                    var16 = enumParam760;
                            }
                            item4._itemData = dataItem7.byId.get(var16);
                        }
                        var342 = this;
                        var343 = item4._itemData;
                        var342._baseInfCache = var343;
                    } else {
                        var343 = this._baseInfCache;
                    }
                    commonProps6 = var343.commonProps;
                    item15 = (commonProps6 : Data.Item_commonProps).item;
                    if (item15 == null) {
                        if (this._baseInfCache == null) {
                            item16 = this.item;
                            if (item16._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = item16.kind;
                                switch (kind9) {
                                    case Weapon(enumParam761):
                                        var16 = enumParam761;
                                    case Active(enumParam762):
                                        var16 = enumParam762;
                                    case Talisman(enumParam763):
                                        var16 = enumParam763;
                                    case BagItem(enumParam764):
                                        var16 = enumParam764;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam765):
                                        var16 = enumParam765;
                                    case PreciousLoot(enumParam766):
                                        var16 = enumParam766;
                                    case Meta(enumParam767):
                                        var16 = enumParam767;
                                    case Perk(enumParam768):
                                        var16 = enumParam768;
                                    case Skin(enumParam769):
                                        var16 = enumParam769;
                                    case Head(enumParam770):
                                        var16 = enumParam770;
                                    case Aspect(enumParam771):
                                        var16 = enumParam771;
                                    case BossRushStatueUnlock(enumParam772):
                                        var16 = enumParam772;
                                }
                                item16._itemData = dataItem8.byId.get(var16);
                            }
                            var372 = this;
                            var373 = item16._itemData;
                            var372._baseInfCache = var373;
                            var317 = var373;
                        } else {
                            var317 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item17 = this.item;
                            if (item17._itemData == null) {
                                dataItem9 = Data.item;
                                kind10 = item17.kind;
                                switch (kind10) {
                                    case Weapon(enumParam773):
                                        var16 = enumParam773;
                                    case Active(enumParam774):
                                        var16 = enumParam774;
                                    case Talisman(enumParam775):
                                        var16 = enumParam775;
                                    case BagItem(enumParam776):
                                        var16 = enumParam776;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam777):
                                        var16 = enumParam777;
                                    case PreciousLoot(enumParam778):
                                        var16 = enumParam778;
                                    case Meta(enumParam779):
                                        var16 = enumParam779;
                                    case Perk(enumParam780):
                                        var16 = enumParam780;
                                    case Skin(enumParam781):
                                        var16 = enumParam781;
                                    case Head(enumParam782):
                                        var16 = enumParam782;
                                    case Aspect(enumParam783):
                                        var16 = enumParam783;
                                    case BossRushStatueUnlock(enumParam784):
                                        var16 = enumParam784;
                                }
                                item17._itemData = dataItem9.byId.get(var16);
                            }
                            var401 = this;
                            var30 = item17._itemData;
                            var401._baseInfCache = var30;
                        } else {
                            var30 = this._baseInfCache;
                        }
                        var403 = this;
                        commonProps7 = var30.commonProps;
                        item18 = (commonProps7 : Data.Item_commonProps).item;
                        var403._buffedInfCache = item18;
                        var317 = item18;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    var409 = this.item;
                    if (var409._itemData == null) {
                        var412 = Data.item;
                        var413 = var409.kind;
                        switch (var413) {
                            case Weapon(enumParam785):
                                var16 = enumParam785;
                            case Active(enumParam786):
                                var16 = enumParam786;
                            case Talisman(enumParam787):
                                var16 = enumParam787;
                            case BagItem(enumParam788):
                                var16 = enumParam788;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam789):
                                var16 = enumParam789;
                            case PreciousLoot(enumParam790):
                                var16 = enumParam790;
                            case Meta(enumParam791):
                                var16 = enumParam791;
                            case Perk(enumParam792):
                                var16 = enumParam792;
                            case Skin(enumParam793):
                                var16 = enumParam793;
                            case Head(enumParam794):
                                var16 = enumParam794;
                            case Aspect(enumParam795):
                                var16 = enumParam795;
                            case BossRushStatueUnlock(enumParam796):
                                var16 = enumParam796;
                        }
                        var409._itemData = var412.byId.get(var16);
                    }
                    var431 = this;
                    var432 = var409._itemData;
                    var431._baseInfCache = var432;
                    var317 = var432;
                } else {
                    var317 = this._baseInfCache;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                var409 = this.item;
                if (var409._itemData == null) {
                    var412 = Data.item;
                    var413 = var409.kind;
                    switch (var413) {
                        case Weapon(enumParam797):
                            var16 = enumParam797;
                        case Active(enumParam798):
                            var16 = enumParam798;
                        case Talisman(enumParam799):
                            var16 = enumParam799;
                        case BagItem(enumParam800):
                            var16 = enumParam800;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam801):
                            var16 = enumParam801;
                        case PreciousLoot(enumParam802):
                            var16 = enumParam802;
                        case Meta(enumParam803):
                            var16 = enumParam803;
                        case Perk(enumParam804):
                            var16 = enumParam804;
                        case Skin(enumParam805):
                            var16 = enumParam805;
                        case Head(enumParam806):
                            var16 = enumParam806;
                        case Aspect(enumParam807):
                            var16 = enumParam807;
                        case BossRushStatueUnlock(enumParam808):
                            var16 = enumParam808;
                    }
                    var409._itemData = var412.byId.get(var16);
                }
                var431 = this;
                var432 = var409._itemData;
                var431._baseInfCache = var432;
                var317 = var432;
            } else {
                var317 = this._baseInfCache;
            }
        }
        var propsDps: Dynamic = var317.props.dps;
        if (propsDps == null) {
            var438 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var438 = cast(propsDps, Float);
                case TBool:
                    var438 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var438 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var549 = null;
                            } else {
                                var549 = Std.string(propsDps);
                            }
                            var16 = var549.substr(1, 999);
                            var438 = cast(Std.parseInt("0x" + var16), Int);
                        }
                    } else {
                        var41 = propsDps;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var453 = var41[0];
                                if (null == null) {
                                    var45 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var463 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var463;
                                    var45 = 0.9 + ((Std.int(var463) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var475 = var453 * var45;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var488 = Std.int((var475 > 0.0 ? var475 + 0.5 : (var475 < 0.0 ? var475 - 0.5 : 0.0)));
                                } else {
                                    var488 = var475;
                                }
                                var438 = var488;
                            } else {
                                var438 = var41[0];
                            }
                        } else {
                            if (false) {
                                var438 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var506 = var41[0];
                                    var438 = var506 + Math.random() * (var41[1] - var506);
                                } else {
                                    var522 = var41[0];
                                    var530 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var530;
                                    var438 = var522 + ((Std.int(var530) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var522);
                                }
                            }
                        }
                    }
                default:
                    var438 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent2, item14, var438 * t * (1.0 + this.item.getDamageBonus()));
        var var564: Null<Float> = 0.8;
        if (var564 == null) {
            var564 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.parent, atk, shootAng[0], var564, "smallArrow");
        b.init();
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        b.initOrigin(shootX, shootY);
        if (this._baseInfCache == null) {
            var item19: tool.InventItem = this.item;
            if (item19._itemData == null) {
                dataItem10 = Data.item;
                kind11 = item19.kind;
                switch (kind11) {
                    case Weapon(enumParam809):
                        var16 = enumParam809;
                    case Active(enumParam810):
                        var16 = enumParam810;
                    case Talisman(enumParam811):
                        var16 = enumParam811;
                    case BagItem(enumParam812):
                        var16 = enumParam812;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam813):
                        var16 = enumParam813;
                    case PreciousLoot(enumParam814):
                        var16 = enumParam814;
                    case Meta(enumParam815):
                        var16 = enumParam815;
                    case Perk(enumParam816):
                        var16 = enumParam816;
                    case Skin(enumParam817):
                        var16 = enumParam817;
                    case Head(enumParam818):
                        var16 = enumParam818;
                    case Aspect(enumParam819):
                        var16 = enumParam819;
                    case BossRushStatueUnlock(enumParam820):
                        var16 = enumParam820;
                }
                item19._itemData = dataItem10.byId.get(var16);
            }
            var var604: en.pet.Chicken = this;
            var605 = item19._itemData;
            var604._baseInfCache = var605;
        } else {
            var605 = this._baseInfCache;
        }
        b.maxDist = cast(var605.props.distance, Float) * 2.0 * 24.0;
        b.onScreenPadding = 150;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            b.tail = en.BulletTail.Line(16728064, 1.0, cast 2);
        }
        return;
    };
    }

    public function startFlight(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String = "";
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(838860800);
        if (get2 == null || var31 >= get2.frames || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(838860800, var31);
                    cd2.fastCheck.set(838860800, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam70):
                        var21 = enumParam70;
                    case Active(enumParam71):
                        var21 = enumParam71;
                    case Talisman(enumParam72):
                        var21 = enumParam72;
                    case BagItem(enumParam73):
                        var21 = enumParam73;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam74):
                        var21 = enumParam74;
                    case PreciousLoot(enumParam75):
                        var21 = enumParam75;
                    case Meta(enumParam76):
                        var21 = enumParam76;
                    case Perk(enumParam77):
                        var21 = enumParam77;
                    case Skin(enumParam78):
                        var21 = enumParam78;
                    case Head(enumParam79):
                        var21 = enumParam79;
                    case Aspect(enumParam80):
                        var21 = enumParam80;
                    case BossRushStatueUnlock(enumParam81):
                        var21 = enumParam81;
                }
                item3._itemData = dataItem.byId.get(var21);
            }
            var23 = item3._itemData;
            this._baseInfCache = var23;
        } else {
            var23 = this._baseInfCache;
        }
        var propsFrict: Null<Float> = var23.props.frict;
        this.frict = cast(propsFrict, Float);
        this.dx *= 0.3;
        this.dy *= 0.3;
        super.setDepth(Const.DP_FOREGROUND);
    }

    public function stopFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(838860800);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.3;
        if (this.spr != null) {
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public function getBeneathPf(): Platform {
        var var2: LevelMap;
        var var28: LevelMap;
        var cx2: Int;
        var var30: Int;
        var yr2: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var var74: LevelMap;
        var var78: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                cx2 = this.cx;
                var30 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[cx2 + var30 * var28.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return super.get_pf();
        }
        if (super.distToGroundCase() <= 3.0) {
            if (this._level == null) {
                var74 = null;
            } else {
                var74 = this._level.map;
            }
        } else {
            return null;
        }
        var cx3: Int = this.cx;
        if (this._level == null) {
            var78 = null;
        } else {
            var78 = this._level.map;
        }
        var groundY: Int = var78.getGroundY(this.cx, this.cy);
        return var74.platformGrid[cx3 + groundY * var74.wid];
    }

    public function delayedDir(d: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.dir == d || d == this.delayedDirVal || d == 0) {
            return;
        }
        this.delayedDirVal = d;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1218445312);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1218445312, var21);
                    cd2.fastCheck.set(1218445312, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "delayedDir") {
            var var8: Int = (this.delayedDirVal >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var8) {
                this.onDirChange(var8);
            }
            this.dir = var8;
            this.delayedDirVal = 0;
        }
    }

    public override function depop(): Void {
        var var23: Int;
        super.depop();
        var parent2: Entity = this.parent;
        var fx2: Fx = this._level.fx;
        var var12: Float = this.cx + this.xr;
        var var22: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (parent2 == null) {
            var23 = this.dir;
        } else {
            var23 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.frostExplosion(var12 * 24.0, var22, -var23, 24.0, this.color);
    }

    public override function onBuff(buffItem: tool.InventItem): Void {
        var cdInst: tool.Cooldown.CdInst;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var24: String = "";
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var37: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var cd2: tool.Cooldown = this.cd;
        var var45: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
        if (get2 == null || var45 >= get2.frames || !false) {
            if (var45 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var45;
                } else {
                    cdInst = new tool.Cooldown.CdInst(134217728, var45);
                    cd2.fastCheck.set(134217728, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var item3: tool.InventItem = this.item;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem = Data.item;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam172):
                        var24 = enumParam172;
                    case Active(enumParam173):
                        var24 = enumParam173;
                    case Talisman(enumParam174):
                        var24 = enumParam174;
                    case BagItem(enumParam175):
                        var24 = enumParam175;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam176):
                        var24 = enumParam176;
                    case PreciousLoot(enumParam177):
                        var24 = enumParam177;
                    case Meta(enumParam178):
                        var24 = enumParam178;
                    case Perk(enumParam179):
                        var24 = enumParam179;
                    case Skin(enumParam180):
                        var24 = enumParam180;
                    case Head(enumParam181):
                        var24 = enumParam181;
                    case Aspect(enumParam182):
                        var24 = enumParam182;
                    case BossRushStatueUnlock(enumParam183):
                        var24 = enumParam183;
                }
                item4._itemData = dataItem.byId.get(var24);
            }
            var26 = item4._itemData;
            this._baseInfCache = var26;
        } else {
            var26 = this._baseInfCache;
        }
        parent2.startCooldownForItem(item3, var26.props.lock);
        this.startFlight();
        super.disableAllPhysics();
        if (this.target == null) {
            var parent3: Entity = this.parent;
            this.tx = (parent3.cx + parent3.xr) * 24.0 + this.parent.dir * 24 * 5;
            var parent4: Entity = this.parent;
            this.ty = (parent4.cy + parent4.yr) * 24.0;
        } else {
            var target2: Entity = this.target;
            this.tx = (target2.cx + target2.xr) * 24.0;
            var target3: Entity = this.target;
            this.ty = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5;
        }
        var a: Float = 3.14 + Math.atan2(this.ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.tx - (this.cx + this.xr) * 24.0);
        super.bump(Math.cos(a) * 0.4, Math.sin(a) * 0.4 - 0.3, null);
        var fx2: Fx = this._level.fx;
        var tx2: Float = this.tx;
        var ty2: Float = this.ty;
        if (this._baseInfCache == null) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam184):
                        var24 = enumParam184;
                    case Active(enumParam185):
                        var24 = enumParam185;
                    case Talisman(enumParam186):
                        var24 = enumParam186;
                    case BagItem(enumParam187):
                        var24 = enumParam187;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam188):
                        var24 = enumParam188;
                    case PreciousLoot(enumParam189):
                        var24 = enumParam189;
                    case Meta(enumParam190):
                        var24 = enumParam190;
                    case Perk(enumParam191):
                        var24 = enumParam191;
                    case Skin(enumParam192):
                        var24 = enumParam192;
                    case Head(enumParam193):
                        var24 = enumParam193;
                    case Aspect(enumParam194):
                        var24 = enumParam194;
                    case BossRushStatueUnlock(enumParam195):
                        var24 = enumParam195;
                }
                item5._itemData = dataItem2.byId.get(var24);
            }
            var37 = item5._itemData;
            this._baseInfCache = var37;
        } else {
            var37 = this._baseInfCache;
        }
        fx2.chargeCircleS(tx2, ty2, cast(var37.props.range, Float) * 24.0, 0.5, null);
    }

    public function goto(x: Float, y: Float): Void {
        this.tx = x;
        this.ty = y;
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.goto((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public override function initTarget(): Void {
        var e: tool.Team.TeamIterator;
        var var13: Float;
        var var88: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var91: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var95: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var99: Float;
        var hei2: Float;
        var var101: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var105: Float;
        var e1Hei: Float;
        var var108: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var27: String = "";
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var31: Bool;
        var var40: Bool;
        var var38: LevelMap;
        var e1Cx3: Int;
        var e1Cy3: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var149: Int;
        var e1Cy4: Int;
        var var159: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var168: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var174: Float;
        var hei3: Float;
        var var181: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var190: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var196: Float;
        var e1Hei2: Float;
        var var203: Int;
        var var204: Int;
        var var50: Int;
        var var51: Int;
        var var52: Int;
        var var206: LevelMap;
        var wid3: Int;
        var var225: Bool;
        var wid5: Int;
        var var43: LevelMap;
        var var58: Bool;
        var var292: LevelMap;
        var var294: Int;
        var wid6: Int;
        var var297: Int;
        var var61: Bool;
        var var62: SpotFlags;
        var var303: Int;
        var var309: LevelMap;
        var wid7: Int;
        var var331: Bool;
        var wid8: Int;
        var var56: LevelMap;
        var var64: Bool;
        var var400: LevelMap;
        var var402: Int;
        var wid9: Int;
        var var405: Int;
        var var65: Bool;
        var var410: SpotFlags;
        var var414: Int;
        var var419: Bool;
        var var422: Int;
        var var423: Int;
        var var425: Int;
        var var427: Int;
        var var428: Bool;
        var var429: Int;
        var var430: Int;
        var var431: Int;
        var var432: Int;
        var var434: Int;
        var var438: Int;
        var var69: Int;
        var var70: Int;
        var var439: Bool;
        var var72: Int;
        var var442: LevelMap;
        var wid4: Int;
        var var461: Bool;
        var wid10: Int;
        var var475: LevelMap;
        var var78: Bool;
        var var529: LevelMap;
        var var531: Int;
        var wid11: Int;
        var var534: Int;
        var var80: Bool;
        var var539: SpotFlags;
        var var543: Int;
        var var549: Int;
        var var555: Int;
        var var558: LevelMap;
        var wid12: Int;
        var var580: Bool;
        var wid13: Int;
        var var594: LevelMap;
        var var649: Bool;
        var var651: LevelMap;
        var var653: Int;
        var wid14: Int;
        var var656: Int;
        var var659: Bool;
        var var662: SpotFlags;
        var var666: Int;
        var var672: Int;
        var var676: Int;
        var var677: Int;
        var var678: Int;
        var var679: Int;
        var var81: ((Int, Int) -> Bool);
        var var683: Int;
        var var684: Int;
        var var686: Int;
        var var688: Int;
        var var689: Bool;
        var var690: Int;
        var var691: Int;
        var var692: Int;
        var var693: Int;
        var var697: Int;
        var var701: Int;
        var var702: Int;
        var var703: Int;
        var var704: Bool;
        var var707: Int;
        var var711: Int;
        var var717: Int;
        var var721: Int;
        var var726: Bool;
        super.initTarget();
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var82: tool.Team = parent2._team;
            e = var82.opponentsIterator.reset(var82);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.parent) && Std.is(e1, en.Mob)) {
                var parent3: Entity = this.parent;
                if (e1 == null) {
                    var13 = 99999.0;
                } else {
                    if (e1 == null) {
                        var88 = 99999.0;
                    } else {
                        cx3 = parent3.cx;
                        cx2 = parent3.cx;
                        xr2 = parent3.xr;
                        var91 = cx2 + parent3.xr;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var95 = var91 - (e1Cx2 + e1.xr);
                        cy2 = parent3.cy;
                        cy3 = parent3.cy;
                        yr2 = parent3.yr;
                        var99 = cy3 + parent3.yr;
                        hei2 = parent3.hei;
                        var101 = var99 - 0.020833333333333332 * parent3.hei;
                        e1Cy = e1.cy;
                        e1Cy2 = e1.cy;
                        e1Yr = e1.yr;
                        var105 = e1Cy2 + e1.yr;
                        e1Hei = e1.hei;
                        var108 = var101 - (var105 - 0.020833333333333332 * e1.hei);
                        var88 = var95 * var95 + var108 * var108;
                    }
                    var13 = Math.sqrt(var88);
                }
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam729):
                                var27 = enumParam729;
                            case Active(enumParam730):
                                var27 = enumParam730;
                            case Talisman(enumParam731):
                                var27 = enumParam731;
                            case BagItem(enumParam732):
                                var27 = enumParam732;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam733):
                                var27 = enumParam733;
                            case PreciousLoot(enumParam734):
                                var27 = enumParam734;
                            case Meta(enumParam735):
                                var27 = enumParam735;
                            case Perk(enumParam736):
                                var27 = enumParam736;
                            case Skin(enumParam737):
                                var27 = enumParam737;
                            case Head(enumParam738):
                                var27 = enumParam738;
                            case Aspect(enumParam739):
                                var27 = enumParam739;
                            case BossRushStatueUnlock(enumParam740):
                                var27 = enumParam740;
                        }
                        byId2 = dataItem.byId;
                        item3._itemData = dataItem.byId.get(var27);
                    }
                    var30 = item3._itemData;
                    this._baseInfCache = var30;
                } else {
                    var30 = this._baseInfCache;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var30.props;
                var31 = var13 > cast(var30.props.distance, Float);
            } else {
                var31 = true;
            }
            if (!var31) {
                var parent4: Entity = this.parent;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var40 = false;
                } else {
                    if (parent4._level == null) {
                        var38 = null;
                    } else {
                        var38 = parent4._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var38.wid && e1Cy3 >= 0 && e1Cy3 < var38.hei) {
                        wid2 = var38.wid;
                        var40 = var38.collisions[e1Cx3 + e1Cy3 * var38.wid] & 1 != 0;
                    } else {
                        var40 = true;
                    }
                }
                if (var40) {
                    e1Cx4 = e1.cx;
                    var149 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var159 = parent4.sightCheckCase(var149, e1.cy, false, null) || parent4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx4 = parent4.cx;
                    cx5 = parent4.cx;
                    xr3 = parent4.xr;
                    var168 = Std.int((cx5 + parent4.xr) * 24.0 / 24.0);
                    cy4 = parent4.cy;
                    cy5 = parent4.cy;
                    yr3 = parent4.yr;
                    var174 = (cy5 + parent4.yr) * 24.0;
                    hei3 = parent4.hei;
                    var181 = Std.int((var174 - parent4.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var190 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var196 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var203 = Std.int((var196 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var204 = var168;
                        var50 = var181;
                        var51 = var190;
                        var52 = var203;
                        if (parent4._level == null) {
                            var206 = null;
                        } else {
                            var206 = parent4._level.map;
                        }
                        if (var168 >= 0 && var168 < var206.wid && var181 >= 0 && var181 < var206.hei) {
                            if (var168 >= 0 && var168 < var206.wid && var181 >= 0 && var181 < var206.hei) {
                                wid3 = var206.wid;
                                var225 = var206.collisions[var168 + var181 * var206.wid] & 1 != 0;
                            } else {
                                var225 = true;
                            }
                            if (var225) {
                                wid5 = var206.wid;
                                if (var206.collisions[var168 + var181 * var206.wid] & 4 == 0) {
                                    if (false) {
                                        if (parent4._level == null) {
                                            var43 = null;
                                        } else {
                                            var43 = parent4._level.map;
                                        }
                                        if (var168 >= 0 && var168 < var43.wid && var181 >= 0 && var181 < var43.hei) {
                                            if (var43.collisions[var168 + var181 * var43.wid] & 8 != 0) {
                                                if (var168 < 0 || var168 >= var43.wid || var181 + 1 < 0 || var181 + 1 >= var43.hei || var43.collisions[var168 + (var181 + 1) * var43.wid] & 1 != 0) {
                                                    var58 = var168 >= 0 && var168 < var43.wid && var181 - 1 >= 0 && var181 - 1 < var43.hei && var43.collisions[var168 + (var181 - 1) * var43.wid] & 512 != 0;
                                                } else {
                                                    var58 = true;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = true;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            if (false) {
                                if (parent4._level == null) {
                                    var43 = null;
                                } else {
                                    var43 = parent4._level.map;
                                }
                                if (var168 >= 0 && var168 < var43.wid && var181 >= 0 && var181 < var43.hei) {
                                    if (var43.collisions[var168 + var181 * var43.wid] & 8 != 0) {
                                        if (var168 < 0 || var168 >= var43.wid || var181 + 1 < 0 || var181 + 1 >= var43.hei || var43.collisions[var168 + (var181 + 1) * var43.wid] & 1 != 0) {
                                            var58 = var168 >= 0 && var168 < var43.wid && var181 - 1 >= 0 && var181 - 1 < var43.hei && var43.collisions[var168 + (var181 - 1) * var43.wid] & 512 != 0;
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        }
                        if (!var58) {
                            if (parent4._level == null) {
                                var292 = null;
                            } else {
                                var292 = parent4._level.map;
                            }
                            var294 = cast(null, Int);
                            wid6 = var292.wid;
                            var297 = var168 + var181 * var292.wid;
                            if (var297 >= var292.fastSpots.length) {
                                var61 = false;
                            } else {
                                var62 = var292.fastSpots[var297];
                                if (var62 != null) {
                                    if (var294 > 31) {
                                        var303 = var62.high;
                                    } else {
                                        var303 = var62.low;
                                    }
                                    var61 = var303 & 1 << var294 != 0;
                                } else {
                                    var61 = false;
                                }
                            }
                        } else {
                            var61 = true;
                        }
                        if (var61) {
                            if (parent4._level == null) {
                                var309 = null;
                            } else {
                                var309 = parent4._level.map;
                            }
                            if (var190 >= 0 && var190 < var309.wid && var203 >= 0 && var203 < var309.hei) {
                                if (var190 >= 0 && var190 < var309.wid && var203 >= 0 && var203 < var309.hei) {
                                    wid7 = var309.wid;
                                    var331 = var309.collisions[var190 + var203 * var309.wid] & 1 != 0;
                                } else {
                                    var331 = true;
                                }
                                if (var331) {
                                    wid8 = var309.wid;
                                    if (var309.collisions[var190 + var203 * var309.wid] & 4 == 0) {
                                        if (false) {
                                            if (parent4._level == null) {
                                                var56 = null;
                                            } else {
                                                var56 = parent4._level.map;
                                            }
                                            if (var190 >= 0 && var190 < var56.wid && var203 >= 0 && var203 < var56.hei) {
                                                if (var56.collisions[var190 + var203 * var56.wid] & 8 != 0) {
                                                    if (var190 < 0 || var190 >= var56.wid || var203 + 1 < 0 || var203 + 1 >= var56.hei || var56.collisions[var190 + (var203 + 1) * var56.wid] & 1 != 0) {
                                                        var64 = var190 >= 0 && var190 < var56.wid && var203 - 1 >= 0 && var203 - 1 < var56.hei && var56.collisions[var190 + (var203 - 1) * var56.wid] & 512 != 0;
                                                    } else {
                                                        var64 = true;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    var64 = true;
                                }
                            } else {
                                if (false) {
                                    if (parent4._level == null) {
                                        var56 = null;
                                    } else {
                                        var56 = parent4._level.map;
                                    }
                                    if (var190 >= 0 && var190 < var56.wid && var203 >= 0 && var203 < var56.hei) {
                                        if (var56.collisions[var190 + var203 * var56.wid] & 8 != 0) {
                                            if (var190 < 0 || var190 >= var56.wid || var203 + 1 < 0 || var203 + 1 >= var56.hei || var56.collisions[var190 + (var203 + 1) * var56.wid] & 1 != 0) {
                                                var64 = var190 >= 0 && var190 < var56.wid && var203 - 1 >= 0 && var203 - 1 < var56.hei && var56.collisions[var190 + (var203 - 1) * var56.wid] & 512 != 0;
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            }
                            if (!var64) {
                                if (parent4._level == null) {
                                    var400 = null;
                                } else {
                                    var400 = parent4._level.map;
                                }
                                var402 = cast(null, Int);
                                wid9 = var400.wid;
                                var405 = var190 + var203 * var400.wid;
                                if (var405 >= var400.fastSpots.length) {
                                    var65 = false;
                                } else {
                                    var410 = var400.fastSpots[var405];
                                    if (var410 != null) {
                                        if (var402 > 31) {
                                            var414 = var410.high;
                                        } else {
                                            var414 = var410.low;
                                        }
                                        var65 = var414 & 1 << var402 != 0;
                                    } else {
                                        var65 = false;
                                    }
                                }
                            } else {
                                var65 = true;
                            }
                            var419 = !var65;
                        } else {
                            var419 = true;
                        }
                        if (var419) {
                            var159 = false;
                        } else {
                            var422 = var203 - var181;
                            var423 = var190 - var168;
                            var425 = (var422 < 0 ? -var422 : var422);
                            var427 = (var423 < 0 ? -var423 : var423);
                            var428 = var425 > var427;
                            if (var425 > var427) {
                                var204 = var181;
                                var50 = var168;
                                var51 = var203;
                                var52 = var190;
                            }
                            if (var51 < var204) {
                                var429 = var204;
                                var204 = var51;
                                var51 = var429;
                                var430 = var50;
                                var50 = var52;
                                var52 = var430;
                            }
                            var431 = var51 - var204;
                            var432 = var52 - var50;
                            var434 = Math.floor((var52 - var50 < 0 ? -var432 : var432));
                            var438 = Math.floor(var431 / 2.0);
                            var69 = var50;
                            var70 = (var50 < var52 ? 1 : -1);
                            var439 = true;
                            if (var428) {
                                var72 = var51 + 1;
                                for (var440 in var204...var72) {
                                    if (parent4._level == null) {
                                        var442 = null;
                                    } else {
                                        var442 = parent4._level.map;
                                    }
                                    if (var69 >= 0 && var69 < var442.wid && var440 >= 0 && var440 < var442.hei) {
                                        if (var69 >= 0 && var69 < var442.wid && var440 >= 0 && var440 < var442.hei) {
                                            wid4 = var442.wid;
                                            var461 = var442.collisions[var69 + var440 * var442.wid] & 1 != 0;
                                        } else {
                                            var461 = true;
                                        }
                                        if (var461) {
                                            wid10 = var442.wid;
                                            if (var442.collisions[var69 + var440 * var442.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent4._level == null) {
                                                        var475 = null;
                                                    } else {
                                                        var475 = parent4._level.map;
                                                    }
                                                    if (var69 >= 0 && var69 < var475.wid && var440 >= 0 && var440 < var475.hei) {
                                                        if (var475.collisions[var69 + var440 * var475.wid] & 8 != 0) {
                                                            if (var69 < 0 || var69 >= var475.wid || var440 + 1 < 0 || var440 + 1 >= var475.hei || var475.collisions[var69 + (var440 + 1) * var475.wid] & 1 != 0) {
                                                                var78 = var69 >= 0 && var69 < var475.wid && var440 - 1 >= 0 && var440 - 1 < var475.hei && var475.collisions[var69 + (var440 - 1) * var475.wid] & 512 != 0;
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
                                            if (parent4._level == null) {
                                                var475 = null;
                                            } else {
                                                var475 = parent4._level.map;
                                            }
                                            if (var69 >= 0 && var69 < var475.wid && var440 >= 0 && var440 < var475.hei) {
                                                if (var475.collisions[var69 + var440 * var475.wid] & 8 != 0) {
                                                    if (var69 < 0 || var69 >= var475.wid || var440 + 1 < 0 || var440 + 1 >= var475.hei || var475.collisions[var69 + (var440 + 1) * var475.wid] & 1 != 0) {
                                                        var78 = var69 >= 0 && var69 < var475.wid && var440 - 1 >= 0 && var440 - 1 < var475.hei && var475.collisions[var69 + (var440 - 1) * var475.wid] & 512 != 0;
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
                                        if (parent4._level == null) {
                                            var529 = null;
                                        } else {
                                            var529 = parent4._level.map;
                                        }
                                        var531 = cast(null, Int);
                                        wid11 = var529.wid;
                                        var534 = var69 + var440 * var529.wid;
                                        if (var534 >= var529.fastSpots.length) {
                                            var80 = false;
                                        } else {
                                            var539 = var529.fastSpots[var534];
                                            if (var539 != null) {
                                                if (var531 > 31) {
                                                    var543 = var539.high;
                                                } else {
                                                    var543 = var539.low;
                                                }
                                                var80 = var543 & 1 << var531 != 0;
                                            } else {
                                                var80 = false;
                                            }
                                        }
                                    } else {
                                        var80 = true;
                                    }
                                    if (!var80) {
                                        var439 = false;
                                        break;
                                    }
                                    var549 = var438 - var434;
                                    var438 = var549;
                                    if (var549 < 0) {
                                        var69 += var70;
                                        var438 += var431;
                                    }
                                }
                            } else {
                                var555 = var51 + 1;
                                for (var556 in var204...var555) {
                                    if (parent4._level == null) {
                                        var558 = null;
                                    } else {
                                        var558 = parent4._level.map;
                                    }
                                    if (var556 >= 0 && var556 < var558.wid && var69 >= 0 && var69 < var558.hei) {
                                        if (var556 >= 0 && var556 < var558.wid && var69 >= 0 && var69 < var558.hei) {
                                            wid12 = var558.wid;
                                            var580 = var558.collisions[var556 + var69 * var558.wid] & 1 != 0;
                                        } else {
                                            var580 = true;
                                        }
                                        if (var580) {
                                            wid13 = var558.wid;
                                            if (var558.collisions[var556 + var69 * var558.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent4._level == null) {
                                                        var594 = null;
                                                    } else {
                                                        var594 = parent4._level.map;
                                                    }
                                                    if (var556 >= 0 && var556 < var594.wid && var69 >= 0 && var69 < var594.hei) {
                                                        if (var594.collisions[var556 + var69 * var594.wid] & 8 != 0) {
                                                            if (var556 < 0 || var556 >= var594.wid || var69 + 1 < 0 || var69 + 1 >= var594.hei || var594.collisions[var556 + (var69 + 1) * var594.wid] & 1 != 0) {
                                                                var649 = var556 >= 0 && var556 < var594.wid && var69 - 1 >= 0 && var69 - 1 < var594.hei && var594.collisions[var556 + (var69 - 1) * var594.wid] & 512 != 0;
                                                            } else {
                                                                var649 = true;
                                                            }
                                                        } else {
                                                            var649 = false;
                                                        }
                                                    } else {
                                                        var649 = false;
                                                    }
                                                } else {
                                                    var649 = false;
                                                }
                                            } else {
                                                var649 = true;
                                            }
                                        } else {
                                            var649 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent4._level == null) {
                                                var594 = null;
                                            } else {
                                                var594 = parent4._level.map;
                                            }
                                            if (var556 >= 0 && var556 < var594.wid && var69 >= 0 && var69 < var594.hei) {
                                                if (var594.collisions[var556 + var69 * var594.wid] & 8 != 0) {
                                                    if (var556 < 0 || var556 >= var594.wid || var69 + 1 < 0 || var69 + 1 >= var594.hei || var594.collisions[var556 + (var69 + 1) * var594.wid] & 1 != 0) {
                                                        var649 = var556 >= 0 && var556 < var594.wid && var69 - 1 >= 0 && var69 - 1 < var594.hei && var594.collisions[var556 + (var69 - 1) * var594.wid] & 512 != 0;
                                                    } else {
                                                        var649 = true;
                                                    }
                                                } else {
                                                    var649 = false;
                                                }
                                            } else {
                                                var649 = false;
                                            }
                                        } else {
                                            var649 = false;
                                        }
                                    }
                                    if (!var649) {
                                        if (parent4._level == null) {
                                            var651 = null;
                                        } else {
                                            var651 = parent4._level.map;
                                        }
                                        var653 = cast(null, Int);
                                        wid14 = var651.wid;
                                        var656 = var556 + var69 * var651.wid;
                                        if (var656 >= var651.fastSpots.length) {
                                            var659 = false;
                                        } else {
                                            var662 = var651.fastSpots[var656];
                                            if (var662 != null) {
                                                if (var653 > 31) {
                                                    var666 = var662.high;
                                                } else {
                                                    var666 = var662.low;
                                                }
                                                var659 = var666 & 1 << var653 != 0;
                                            } else {
                                                var659 = false;
                                            }
                                        }
                                    } else {
                                        var659 = true;
                                    }
                                    if (!var659) {
                                        var439 = false;
                                        break;
                                    }
                                    var672 = var438 - var434;
                                    var438 = var672;
                                    if (var672 < 0) {
                                        var69 += var70;
                                        var438 += var431;
                                    }
                                }
                            }
                            var159 = var439;
                        }
                    } else {
                        var676 = var168;
                        var677 = var181;
                        var678 = var190;
                        var679 = var203;
                        if (false) {
                            var81 = parent4.isPositionEmptyWithoutOneWay;
                        } else {
                            var81 = parent4.isPositionEmpty;
                        }
                        if (var81(var168, var181) && var81(var190, var203)) {
                            var683 = var203 - var181;
                            var684 = var190 - var168;
                            var686 = (var683 < 0 ? -var683 : var683);
                            var688 = (var684 < 0 ? -var684 : var684);
                            var689 = var686 > var688;
                            if (var686 > var688) {
                                var676 = var181;
                                var677 = var168;
                                var678 = var203;
                                var679 = var190;
                            }
                            if (var678 < var676) {
                                var690 = var676;
                                var676 = var678;
                                var678 = var690;
                                var691 = var677;
                                var677 = var679;
                                var679 = var691;
                            }
                            var692 = var678 - var676;
                            var693 = var679 - var677;
                            var697 = Math.floor((var679 - var677 < 0 ? -var693 : var693));
                            var701 = Math.floor(var692 / 2.0);
                            var702 = var677;
                            var703 = (var677 < var679 ? 1 : -1);
                            var704 = true;
                            if (var689) {
                                var707 = var678 + 1;
                                for (var708 in var676...var707) {
                                    if (!var81(var702, var708)) {
                                        var704 = false;
                                        break;
                                    }
                                    var711 = var701 - var697;
                                    var701 = var711;
                                    if (var711 < 0) {
                                        var702 += var703;
                                        var701 += var692;
                                    }
                                }
                            } else {
                                var717 = var678 + 1;
                                for (var718 in var676...var717) {
                                    if (!var81(var718, var702)) {
                                        var704 = false;
                                        break;
                                    }
                                    var721 = var701 - var697;
                                    var701 = var721;
                                    if (var721 < 0) {
                                        var702 += var703;
                                        var701 += var692;
                                    }
                                }
                            }
                            var159 = var704;
                        } else {
                            var159 = false;
                        }
                    }
                }
                var726 = !var159;
            } else {
                var726 = true;
            }
            if (var726) {
                continue;
            }
            this.target = e1;
        }
    }

    public override function fixedUpdate(): Void {
        var var7: Float;
        var var8: Float;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String = "";
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var r: Null<Float>;
        var var29: Null<Float>;
        var var33: Null<Float>;
        var parent2: Entity;
        var e: tool.Team.TeamIterator;
        var var181: tool.Team;
        var e1: Entity;
        var var187: Float;
        var var189: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var194: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var198: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var202: Float;
        var hei2: Float;
        var var204: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var208: Float;
        var e1Hei: Float;
        var var210: Float;
        var var46: Bool;
        var parent3: Entity;
        var item5: tool.InventItem;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var47: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var a: tool.atk.AttackData;
        var a1: Float;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var292: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var322: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var333: Float;
        var var342: Float;
        var var357: Float;
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var384: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var parent5: Entity;
        var target3: Entity;
        var var62: Bool;
        var var61: LevelMap;
        var cx4: Int;
        var cy4: Int;
        var var420: Bool;
        var var422: Int;
        var var430: Int;
        var var439: Int;
        var var452: Int;
        var var453: Int;
        var var71: Int;
        var var72: Int;
        var var73: Int;
        var var455: LevelMap;
        var var65: LevelMap;
        var var79: Bool;
        var var541: LevelMap;
        var var543: Int;
        var var546: Int;
        var var82: Bool;
        var var83: SpotFlags;
        var var552: Int;
        var var558: LevelMap;
        var var77: LevelMap;
        var var85: Bool;
        var var649: LevelMap;
        var var651: Int;
        var var654: Int;
        var var86: Bool;
        var var659: SpotFlags;
        var var663: Int;
        var var668: Bool;
        var var671: Int;
        var var672: Int;
        var var674: Int;
        var var676: Int;
        var var677: Bool;
        var var678: Int;
        var var679: Int;
        var var680: Int;
        var var681: Int;
        var var683: Int;
        var var687: Int;
        var var90: Int;
        var var91: Int;
        var var688: Bool;
        var var93: Int;
        var var691: LevelMap;
        var wid2: Int;
        var var710: Bool;
        var wid3: Int;
        var var724: LevelMap;
        var var730: Array<Int>;
        var var731: Int;
        var var733: Int;
        var var735: Int;
        var var99: Bool;
        var var778: LevelMap;
        var var780: Int;
        var wid4: Int;
        var var783: Int;
        var var101: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var788: SpotFlags;
        var var792: Int;
        var var798: Int;
        var var804: Int;
        var var807: LevelMap;
        var wid5: Int;
        var var829: Bool;
        var wid6: Int;
        var var843: LevelMap;
        var var849: Array<Int>;
        var var850: Int;
        var var852: Int;
        var var854: Int;
        var var898: Bool;
        var var900: LevelMap;
        var var902: Int;
        var wid7: Int;
        var var905: Int;
        var var908: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var911: SpotFlags;
        var var915: Int;
        var var921: Int;
        var var925: Int;
        var var926: Int;
        var var927: Int;
        var var928: Int;
        var var102: ((Int, Int) -> Bool);
        var var932: Int;
        var var933: Int;
        var var935: Int;
        var var937: Int;
        var var938: Bool;
        var var939: Int;
        var var940: Int;
        var var941: Int;
        var var942: Int;
        var var946: Int;
        var var950: Int;
        var var951: Int;
        var var952: Int;
        var var953: Bool;
        var var956: Int;
        var var958: Bool;
        var var960: Int;
        var var966: Int;
        var var968: Bool;
        var var970: Int;
        var var975: Bool;
        var parent6: Entity;
        var target4: Entity;
        var var992: Float;
        var target5: Entity;
        var bpf: Platform;
        var parent7: Entity;
        var var1010: Float;
        var var1019: Float;
        var var1034: Float;
        var var1040: LevelMap;
        var cx5: Int;
        var cy5: Int;
        var var1061: Bool;
        var cd2: tool.Cooldown;
        var var1066: Bool;
        var var1071: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var parent8: Entity;
        var parent9: Entity;
        var var1137: Float;
        var ty2: Float;
        var d: Float;
        var dx3: Float;
        var var1165: Float;
        var var1173: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var1197: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item10: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var1222: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item12: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var110: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item14: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var1272: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dy3: Float;
        var var1280: Float;
        var var1288: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item15: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var1312: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps4: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item17: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var1338: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item18: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var111: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps5: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item20: tool.InventItem;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var var1388: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var parent10: Entity;
        var target6: Entity;
        var var1409: Float;
        var var1418: Float;
        var var1433: Float;
        var target7: Entity;
        var var1444: LevelMap;
        var var1447: LevelMap;
        var cx6: Int;
        var var1452: Int;
        var yr3: Float;
        var var1472: LevelMap;
        var var1505: Bool;
        var var1485: LevelMap;
        var var1487: Int;
        var var1488: Int;
        var var1513: Float;
        var var1524: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item21: tool.InventItem;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var var1548: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps6: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item23: tool.InventItem;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var var1574: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item24: tool.InventItem;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind17: tool.InventItemKind;
        var var1599: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps7: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item26: tool.InventItem;
        var dataItem17: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind18: tool.InventItemKind;
        var var1625: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var target8: Entity;
        var var1658: Int;
        var target9: Entity;
        var var1724: Bool;
        var var1704: LevelMap;
        var cx7: Int;
        var cy6: Int;
        var var1740: Bool;
        var var1749: Int;
        var var1762: Int;
        var var1771: Int;
        var var1784: Int;
        var var1785: Int;
        var var1786: Int;
        var var1787: Int;
        var var1788: Int;
        var var1790: LevelMap;
        var var1826: LevelMap;
        var var1881: Bool;
        var var1883: LevelMap;
        var var1885: Int;
        var var1888: Int;
        var var1891: Bool;
        var var1894: SpotFlags;
        var var1898: Int;
        var var1904: LevelMap;
        var var1940: LevelMap;
        var var1995: Bool;
        var var1997: LevelMap;
        var var1999: Int;
        var var2002: Int;
        var var2005: Bool;
        var var2008: SpotFlags;
        var var2012: Int;
        var var2018: Bool;
        var var2021: Int;
        var var2022: Int;
        var var2024: Int;
        var var2026: Int;
        var var2027: Bool;
        var var2028: Int;
        var var2029: Int;
        var var2030: Int;
        var var2031: Int;
        var var2035: Int;
        var var2039: Int;
        var var2040: Int;
        var var2041: Int;
        var var2042: Bool;
        var var2045: Int;
        var var2048: LevelMap;
        var wid8: Int;
        var var2070: Bool;
        var wid9: Int;
        var var2084: LevelMap;
        var var2090: Array<Int>;
        var var2091: Int;
        var var2093: Int;
        var var2095: Int;
        var var2138: Bool;
        var var2140: LevelMap;
        var var2142: Int;
        var wid10: Int;
        var var2145: Int;
        var var115: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var2150: SpotFlags;
        var var2154: Int;
        var var2160: Int;
        var var2166: Int;
        var var2169: LevelMap;
        var wid11: Int;
        var var2191: Bool;
        var wid12: Int;
        var var2205: LevelMap;
        var var2211: Array<Int>;
        var var2212: Int;
        var var2214: Int;
        var var2216: Int;
        var var2260: Bool;
        var var2262: LevelMap;
        var var2264: Int;
        var wid13: Int;
        var var2267: Int;
        var var2270: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var2273: SpotFlags;
        var var2277: Int;
        var var2283: Int;
        var var2287: Int;
        var var2288: Int;
        var var2289: Int;
        var var2290: Int;
        var var2291: ((Int, Int) -> Bool);
        var var2295: Int;
        var var2296: Int;
        var var2298: Int;
        var var2300: Int;
        var var2301: Bool;
        var var2302: Int;
        var var2303: Int;
        var var2304: Int;
        var var2305: Int;
        var var2309: Int;
        var var2313: Int;
        var var2314: Int;
        var var2315: Int;
        var var2316: Bool;
        var var2319: Int;
        var var2321: Bool;
        var var2323: Int;
        var var2329: Int;
        var var2331: Bool;
        var var2333: Int;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(134217728)) {
            var tx2: Float = this.tx;
            var7 = this.ty;
            var8 = (this.cx + this.xr) * 24.0;
            var var125: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var8 - tx2) * (var8 - tx2) + (var125 - var7) * (var125 - var7)) <= 30.0) {
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam2347):
                                var21 = enumParam2347;
                            case Active(enumParam2348):
                                var21 = enumParam2348;
                            case Talisman(enumParam2349):
                                var21 = enumParam2349;
                            case BagItem(enumParam2350):
                                var21 = enumParam2350;
                            case __D_Passive:
                                var21 = null;
                            case Consumable(enumParam2351):
                                var21 = enumParam2351;
                            case PreciousLoot(enumParam2352):
                                var21 = enumParam2352;
                            case Meta(enumParam2353):
                                var21 = enumParam2353;
                            case Perk(enumParam2354):
                                var21 = enumParam2354;
                            case Skin(enumParam2355):
                                var21 = enumParam2355;
                            case Head(enumParam2356):
                                var21 = enumParam2356;
                            case Aspect(enumParam2357):
                                var21 = enumParam2357;
                            case BossRushStatueUnlock(enumParam2358):
                                var21 = enumParam2358;
                        }
                        item3._itemData = dataItem.byId.get(var21);
                    }
                    var24 = item3._itemData;
                    this._baseInfCache = var24;
                } else {
                    var24 = this._baseInfCache;
                }
                r = var24.props.range;
                this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(r, Float), 16777088, 16016139);
                var29 = 0.2;
                var33 = 0.4;
                if (var33 == null) {
                    var33 = 0.1;
                }
                if (var29 == null) {
                    var29 = 0.35;
                }
                this._level.fx.customMask(2451930, cast(var29, Float), 0.04, cast(var33, Float), cast(var33, Float) * 1.5, null);
                parent2 = this.parent;
                if (parent2._team == null) {
                    e = null;
                } else {
                    var181 = parent2._team;
                    e = var181.opponentsIterator.reset(var181);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        if (e1 == null) {
                            var187 = 99999.0;
                        } else {
                            if (e1 == null) {
                                var189 = 99999.0;
                            } else {
                                cx2 = this.cx;
                                cx3 = this.cx;
                                xr2 = this.xr;
                                var194 = cx3 + this.xr;
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var198 = var194 - (e1Cx2 + e1.xr);
                                cy2 = this.cy;
                                cy3 = this.cy;
                                yr2 = this.yr;
                                var202 = cy3 + this.yr;
                                hei2 = this.hei;
                                var204 = var202 - 0.020833333333333332 * this.hei;
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var208 = e1Cy2 + e1.yr;
                                e1Hei = e1.hei;
                                var210 = var208 - 0.020833333333333332 * e1.hei;
                                var189 = var198 * var198 + (var204 - var210) * (var204 - var210);
                            }
                            var187 = Math.sqrt(var189);
                        }
                        var46 = var187 <= cast(r, Float);
                    } else {
                        var46 = false;
                    }
                    if (var46) {
                        parent3 = this.parent;
                        item5 = this.item;
                        if (this._baseInfCache == null) {
                            item4 = this.item;
                            if (item4._itemData == null) {
                                dataItem2 = Data.item;
                                kind3 = item4.kind;
                                switch (kind3) {
                                    case Weapon(enumParam2359):
                                        var21 = enumParam2359;
                                    case Active(enumParam2360):
                                        var21 = enumParam2360;
                                    case Talisman(enumParam2361):
                                        var21 = enumParam2361;
                                    case BagItem(enumParam2362):
                                        var21 = enumParam2362;
                                    case __D_Passive:
                                        var21 = null;
                                    case Consumable(enumParam2363):
                                        var21 = enumParam2363;
                                    case PreciousLoot(enumParam2364):
                                        var21 = enumParam2364;
                                    case Meta(enumParam2365):
                                        var21 = enumParam2365;
                                    case Perk(enumParam2366):
                                        var21 = enumParam2366;
                                    case Skin(enumParam2367):
                                        var21 = enumParam2367;
                                    case Head(enumParam2368):
                                        var21 = enumParam2368;
                                    case Aspect(enumParam2369):
                                        var21 = enumParam2369;
                                    case BossRushStatueUnlock(enumParam2370):
                                        var21 = enumParam2370;
                                }
                                byId2 = dataItem2.byId;
                                item4._itemData = dataItem2.byId.get(var21);
                            }
                            var47 = item4._itemData;
                            this._baseInfCache = var47;
                        } else {
                            var47 = this._baseInfCache;
                        }
                        props2 = var47.props;
                        a = tool.atk.AttackUtils.createFromHeroItem(parent3, item5, var47.props.power);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
                this._level.viewport.shakeS(0.4, 0.4, 1.0);
                super.destroy();
            }
            a1 = Math.atan2(this.ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.tx - (this.cx + this.xr) * 24.0);
            var dx2: Float = this.dx;
            var var268: Float = Math.cos(a1);
            if (this._baseInfCache == null) {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item6.kind;
                    switch (kind4) {
                        case Weapon(enumParam2371):
                            var21 = enumParam2371;
                        case Active(enumParam2372):
                            var21 = enumParam2372;
                        case Talisman(enumParam2373):
                            var21 = enumParam2373;
                        case BagItem(enumParam2374):
                            var21 = enumParam2374;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam2375):
                            var21 = enumParam2375;
                        case PreciousLoot(enumParam2376):
                            var21 = enumParam2376;
                        case Meta(enumParam2377):
                            var21 = enumParam2377;
                        case Perk(enumParam2378):
                            var21 = enumParam2378;
                        case Skin(enumParam2379):
                            var21 = enumParam2379;
                        case Head(enumParam2380):
                            var21 = enumParam2380;
                        case Aspect(enumParam2381):
                            var21 = enumParam2381;
                        case BossRushStatueUnlock(enumParam2382):
                            var21 = enumParam2382;
                    }
                    item6._itemData = dataItem3.byId.get(var21);
                }
                var292 = item6._itemData;
                this._baseInfCache = var292;
            } else {
                var292 = this._baseInfCache;
            }
            this.dx = dx2 + var268 * cast(var292.props.speed2, Float);
            var dy2: Float = this.dy;
            var var298: Float = Math.sin(a1);
            if (this._baseInfCache == null) {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam2383):
                            var21 = enumParam2383;
                        case Active(enumParam2384):
                            var21 = enumParam2384;
                        case Talisman(enumParam2385):
                            var21 = enumParam2385;
                        case BagItem(enumParam2386):
                            var21 = enumParam2386;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam2387):
                            var21 = enumParam2387;
                        case PreciousLoot(enumParam2388):
                            var21 = enumParam2388;
                        case Meta(enumParam2389):
                            var21 = enumParam2389;
                        case Perk(enumParam2390):
                            var21 = enumParam2390;
                        case Skin(enumParam2391):
                            var21 = enumParam2391;
                        case Head(enumParam2392):
                            var21 = enumParam2392;
                        case Aspect(enumParam2393):
                            var21 = enumParam2393;
                        case BossRushStatueUnlock(enumParam2394):
                            var21 = enumParam2394;
                    }
                    item7._itemData = dataItem4.byId.get(var21);
                }
                var322 = item7._itemData;
                this._baseInfCache = var322;
            } else {
                var322 = this._baseInfCache;
            }
            this.dy = dy2 + var298 * cast(var322.props.speed2, Float);
            tool.OnionSkin.fromEntity(this, null, 8601536, 0.3, false);
            return;
        }
        if (this.target != null) {
            var parent4: Entity = this.parent;
            var target2: Entity = this.target;
            if (target2 == null) {
                var333 = 99999.0;
            } else {
                if (target2 == null) {
                    var7 = 99999.0;
                } else {
                    var342 = parent4.cx + parent4.xr - (target2.cx + target2.xr);
                    var357 = parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei - (target2.cy + target2.yr - 0.020833333333333332 * target2.hei);
                    var7 = var342 * var342 + var357 * var357;
                }
                var333 = Math.sqrt(var7);
            }
            if (this._baseInfCache == null) {
                item8 = this.item;
                if (item8._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item8.kind;
                    switch (kind6) {
                        case Weapon(enumParam2395):
                            var21 = enumParam2395;
                        case Active(enumParam2396):
                            var21 = enumParam2396;
                        case Talisman(enumParam2397):
                            var21 = enumParam2397;
                        case BagItem(enumParam2398):
                            var21 = enumParam2398;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam2399):
                            var21 = enumParam2399;
                        case PreciousLoot(enumParam2400):
                            var21 = enumParam2400;
                        case Meta(enumParam2401):
                            var21 = enumParam2401;
                        case Perk(enumParam2402):
                            var21 = enumParam2402;
                        case Skin(enumParam2403):
                            var21 = enumParam2403;
                        case Head(enumParam2404):
                            var21 = enumParam2404;
                        case Aspect(enumParam2405):
                            var21 = enumParam2405;
                        case BossRushStatueUnlock(enumParam2406):
                            var21 = enumParam2406;
                    }
                    item8._itemData = dataItem5.byId.get(var21);
                }
                var384 = item8._itemData;
                this._baseInfCache = var384;
            } else {
                var384 = this._baseInfCache;
            }
            var8 = cast(var384.props.distance, Float) * 1.33;
            if (!(var8 < var333)) {
                parent5 = this.parent;
                target3 = this.target;
                if (!Std.is(target3, en.inter.Door) && !Std.is(target3, en.active.EtheralDoorSocle)) {
                    var62 = false;
                } else {
                    if (parent5._level == null) {
                        var61 = null;
                    } else {
                        var61 = parent5._level.map;
                    }
                    cx4 = target3.cx;
                    cy4 = target3.cy;
                    var62 = cx4 < 0 || cx4 >= var61.wid || cy4 < 0 || cy4 >= var61.hei || var61.collisions[cx4 + cy4 * var61.wid] & 1 != 0;
                }
                if (var62) {
                    var420 = parent5.sightCheckCase(target3.cx - 1, target3.cy, false, null) || parent5.sightCheckCase(target3.cx + 1, target3.cy, false, null);
                } else {
                    var7 = (parent5.cx + parent5.xr) * 24.0 / 24.0;
                    var422 = Std.int(var7);
                    var430 = Std.int(((parent5.cy + parent5.yr) * 24.0 - parent5.hei * 0.5) / 24.0);
                    var439 = Std.int((target3.cx + target3.xr) * 24.0 / 24.0);
                    var452 = Std.int(((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5) / 24.0);
                    if (null != null) {
                        var453 = var422;
                        var71 = var430;
                        var72 = var439;
                        var73 = var452;
                        if (parent5._level == null) {
                            var455 = null;
                        } else {
                            var455 = parent5._level.map;
                        }
                        if (var422 >= 0 && var422 < var455.wid && var430 >= 0 && var430 < var455.hei) {
                            if (var422 < 0 || var422 >= var455.wid || var430 < 0 || var430 >= var455.hei || var455.collisions[var422 + var430 * var455.wid] & 1 != 0 && var455.collisions[var422 + var430 * var455.wid] & 4 == 0) {
                                if (false) {
                                    if (parent5._level == null) {
                                        var65 = null;
                                    } else {
                                        var65 = parent5._level.map;
                                    }
                                    if (var422 >= 0 && var422 < var65.wid && var430 >= 0 && var430 < var65.hei) {
                                        if (var65.collisions[var422 + var430 * var65.wid] & 8 != 0) {
                                            if (var422 < 0 || var422 >= var65.wid || var430 + 1 < 0 || var430 + 1 >= var65.hei || var65.collisions[var422 + (var430 + 1) * var65.wid] & 1 != 0) {
                                                var79 = var422 >= 0 && var422 < var65.wid && var430 - 1 >= 0 && var430 - 1 < var65.hei && var65.collisions[var422 + (var430 - 1) * var65.wid] & 512 != 0;
                                            } else {
                                                var79 = true;
                                            }
                                        } else {
                                            var79 = false;
                                        }
                                    } else {
                                        var79 = false;
                                    }
                                } else {
                                    var79 = false;
                                }
                            } else {
                                var79 = true;
                            }
                        } else {
                            if (false) {
                                if (parent5._level == null) {
                                    var65 = null;
                                } else {
                                    var65 = parent5._level.map;
                                }
                                if (var422 >= 0 && var422 < var65.wid && var430 >= 0 && var430 < var65.hei) {
                                    if (var65.collisions[var422 + var430 * var65.wid] & 8 != 0) {
                                        if (var422 < 0 || var422 >= var65.wid || var430 + 1 < 0 || var430 + 1 >= var65.hei || var65.collisions[var422 + (var430 + 1) * var65.wid] & 1 != 0) {
                                            var79 = var422 >= 0 && var422 < var65.wid && var430 - 1 >= 0 && var430 - 1 < var65.hei && var65.collisions[var422 + (var430 - 1) * var65.wid] & 512 != 0;
                                        } else {
                                            var79 = true;
                                        }
                                    } else {
                                        var79 = false;
                                    }
                                } else {
                                    var79 = false;
                                }
                            } else {
                                var79 = false;
                            }
                        }
                        if (!var79) {
                            if (parent5._level == null) {
                                var541 = null;
                            } else {
                                var541 = parent5._level.map;
                            }
                            var543 = cast(null, Int);
                            var546 = var422 + var430 * var541.wid;
                            if (var546 >= var541.fastSpots.length) {
                                var82 = false;
                            } else {
                                var83 = var541.fastSpots[var546];
                                if (var83 != null) {
                                    if (var543 > 31) {
                                        var552 = var83.high;
                                    } else {
                                        var552 = var83.low;
                                    }
                                    var82 = var552 & 1 << var543 != 0;
                                } else {
                                    var82 = false;
                                }
                            }
                        } else {
                            var82 = true;
                        }
                        if (var82) {
                            if (parent5._level == null) {
                                var558 = null;
                            } else {
                                var558 = parent5._level.map;
                            }
                            if (var439 >= 0 && var439 < var558.wid && var452 >= 0 && var452 < var558.hei) {
                                if (var439 < 0 || var439 >= var558.wid || var452 < 0 || var452 >= var558.hei || var558.collisions[var439 + var452 * var558.wid] & 1 != 0 && var558.collisions[var439 + var452 * var558.wid] & 4 == 0) {
                                    if (false) {
                                        if (parent5._level == null) {
                                            var77 = null;
                                        } else {
                                            var77 = parent5._level.map;
                                        }
                                        if (var439 >= 0 && var439 < var77.wid && var452 >= 0 && var452 < var77.hei) {
                                            if (var77.collisions[var439 + var452 * var77.wid] & 8 != 0) {
                                                if (var439 < 0 || var439 >= var77.wid || var452 + 1 < 0 || var452 + 1 >= var77.hei || var77.collisions[var439 + (var452 + 1) * var77.wid] & 1 != 0) {
                                                    var85 = var439 >= 0 && var439 < var77.wid && var452 - 1 >= 0 && var452 - 1 < var77.hei && var77.collisions[var439 + (var452 - 1) * var77.wid] & 512 != 0;
                                                } else {
                                                    var85 = true;
                                                }
                                            } else {
                                                var85 = false;
                                            }
                                        } else {
                                            var85 = false;
                                        }
                                    } else {
                                        var85 = false;
                                    }
                                } else {
                                    var85 = true;
                                }
                            } else {
                                if (false) {
                                    if (parent5._level == null) {
                                        var77 = null;
                                    } else {
                                        var77 = parent5._level.map;
                                    }
                                    if (var439 >= 0 && var439 < var77.wid && var452 >= 0 && var452 < var77.hei) {
                                        if (var77.collisions[var439 + var452 * var77.wid] & 8 != 0) {
                                            if (var439 < 0 || var439 >= var77.wid || var452 + 1 < 0 || var452 + 1 >= var77.hei || var77.collisions[var439 + (var452 + 1) * var77.wid] & 1 != 0) {
                                                var85 = var439 >= 0 && var439 < var77.wid && var452 - 1 >= 0 && var452 - 1 < var77.hei && var77.collisions[var439 + (var452 - 1) * var77.wid] & 512 != 0;
                                            } else {
                                                var85 = true;
                                            }
                                        } else {
                                            var85 = false;
                                        }
                                    } else {
                                        var85 = false;
                                    }
                                } else {
                                    var85 = false;
                                }
                            }
                            if (!var85) {
                                if (parent5._level == null) {
                                    var649 = null;
                                } else {
                                    var649 = parent5._level.map;
                                }
                                var651 = cast(null, Int);
                                var654 = var439 + var452 * var649.wid;
                                if (var654 >= var649.fastSpots.length) {
                                    var86 = false;
                                } else {
                                    var659 = var649.fastSpots[var654];
                                    if (var659 != null) {
                                        if (var651 > 31) {
                                            var663 = var659.high;
                                        } else {
                                            var663 = var659.low;
                                        }
                                        var86 = var663 & 1 << var651 != 0;
                                    } else {
                                        var86 = false;
                                    }
                                }
                            } else {
                                var86 = true;
                            }
                            var668 = !var86;
                        } else {
                            var668 = true;
                        }
                        if (var668) {
                            var420 = false;
                        } else {
                            var671 = var452 - var430;
                            var672 = var439 - var422;
                            var674 = (var671 < 0 ? -var671 : var671);
                            var676 = (var672 < 0 ? -var672 : var672);
                            var677 = var674 > var676;
                            if (var674 > var676) {
                                var453 = var430;
                                var71 = var422;
                                var72 = var452;
                                var73 = var439;
                            }
                            if (var72 < var453) {
                                var678 = var453;
                                var453 = var72;
                                var72 = var678;
                                var679 = var71;
                                var71 = var73;
                                var73 = var679;
                            }
                            var680 = var72 - var453;
                            var681 = var73 - var71;
                            var683 = Math.floor((var73 - var71 < 0 ? -var681 : var681));
                            var687 = Math.floor(var680 / 2.0);
                            var90 = var71;
                            var91 = (var71 < var73 ? 1 : -1);
                            var688 = true;
                            if (var677) {
                                var93 = var72 + 1;
                                for (var689 in var453...var93) {
                                    if (parent5._level == null) {
                                        var691 = null;
                                    } else {
                                        var691 = parent5._level.map;
                                    }
                                    if (var90 >= 0 && var90 < var691.wid && var689 >= 0 && var689 < var691.hei) {
                                        if (var90 >= 0 && var90 < var691.wid && var689 >= 0 && var689 < var691.hei) {
                                            wid2 = var691.wid;
                                            var710 = var691.collisions[var90 + var689 * var691.wid] & 1 != 0;
                                        } else {
                                            var710 = true;
                                        }
                                        if (var710) {
                                            wid3 = var691.wid;
                                            if (var691.collisions[var90 + var689 * var691.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent5._level == null) {
                                                        var724 = null;
                                                    } else {
                                                        var724 = parent5._level.map;
                                                    }
                                                    if (var90 >= 0 && var90 < var724.wid && var689 >= 0 && var689 < var724.hei) {
                                                        var730 = var724.collisions;
                                                        var731 = var724.wid;
                                                        var733 = var90 + var689 * var731;
                                                        var735 = var730[var733];
                                                        if (var735 & 8 != 0) {
                                                            if (var90 < 0 || var90 >= var724.wid || var689 + 1 < 0 || var689 + 1 >= var724.hei || var724.collisions[var90 + (var689 + 1) * var724.wid] & 1 != 0) {
                                                                var99 = var90 >= 0 && var90 < var724.wid && var689 - 1 >= 0 && var689 - 1 < var724.hei && var724.collisions[var90 + (var689 - 1) * var724.wid] & 512 != 0;
                                                            } else {
                                                                var99 = true;
                                                            }
                                                        } else {
                                                            var99 = false;
                                                        }
                                                    } else {
                                                        var99 = false;
                                                    }
                                                } else {
                                                    var99 = false;
                                                }
                                            } else {
                                                var99 = true;
                                            }
                                        } else {
                                            var99 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent5._level == null) {
                                                var724 = null;
                                            } else {
                                                var724 = parent5._level.map;
                                            }
                                            if (var90 >= 0 && var90 < var724.wid && var689 >= 0 && var689 < var724.hei) {
                                                var730 = var724.collisions;
                                                var731 = var724.wid;
                                                var733 = var90 + var689 * var731;
                                                var735 = var730[var733];
                                                if (var735 & 8 != 0) {
                                                    if (var90 < 0 || var90 >= var724.wid || var689 + 1 < 0 || var689 + 1 >= var724.hei || var724.collisions[var90 + (var689 + 1) * var724.wid] & 1 != 0) {
                                                        var99 = var90 >= 0 && var90 < var724.wid && var689 - 1 >= 0 && var689 - 1 < var724.hei && var724.collisions[var90 + (var689 - 1) * var724.wid] & 512 != 0;
                                                    } else {
                                                        var99 = true;
                                                    }
                                                } else {
                                                    var99 = false;
                                                }
                                            } else {
                                                var99 = false;
                                            }
                                        } else {
                                            var99 = false;
                                        }
                                    }
                                    if (!var99) {
                                        if (parent5._level == null) {
                                            var778 = null;
                                        } else {
                                            var778 = parent5._level.map;
                                        }
                                        var780 = cast(null, Int);
                                        wid4 = var778.wid;
                                        var783 = var90 + var689 * var778.wid;
                                        if (var783 >= var778.fastSpots.length) {
                                            var101 = false;
                                        } else {
                                            fastSpots2 = cast var778.fastSpots;
                                            var788 = var778.fastSpots[var783];
                                            if (var788 != null) {
                                                if (var780 > 31) {
                                                    var792 = var788.high;
                                                } else {
                                                    var792 = var788.low;
                                                }
                                                var101 = var792 & 1 << var780 != 0;
                                            } else {
                                                var101 = false;
                                            }
                                        }
                                    } else {
                                        var101 = true;
                                    }
                                    if (!var101) {
                                        var688 = false;
                                        break;
                                    }
                                    var798 = var687 - var683;
                                    var687 = var798;
                                    if (var798 < 0) {
                                        var90 += var91;
                                        var687 += var680;
                                    }
                                }
                            } else {
                                var804 = var72 + 1;
                                for (var805 in var453...var804) {
                                    if (parent5._level == null) {
                                        var807 = null;
                                    } else {
                                        var807 = parent5._level.map;
                                    }
                                    if (var805 >= 0 && var805 < var807.wid && var90 >= 0 && var90 < var807.hei) {
                                        if (var805 >= 0 && var805 < var807.wid && var90 >= 0 && var90 < var807.hei) {
                                            wid5 = var807.wid;
                                            var829 = var807.collisions[var805 + var90 * var807.wid] & 1 != 0;
                                        } else {
                                            var829 = true;
                                        }
                                        if (var829) {
                                            wid6 = var807.wid;
                                            if (var807.collisions[var805 + var90 * var807.wid] & 4 == 0) {
                                                if (false) {
                                                    if (parent5._level == null) {
                                                        var843 = null;
                                                    } else {
                                                        var843 = parent5._level.map;
                                                    }
                                                    if (var805 >= 0 && var805 < var843.wid && var90 >= 0 && var90 < var843.hei) {
                                                        var849 = var843.collisions;
                                                        var850 = var843.wid;
                                                        var852 = var805 + var90 * var850;
                                                        var854 = var849[var852];
                                                        if (var854 & 8 != 0) {
                                                            if (var805 < 0 || var805 >= var843.wid || var90 + 1 < 0 || var90 + 1 >= var843.hei || var843.collisions[var805 + (var90 + 1) * var843.wid] & 1 != 0) {
                                                                var898 = var805 >= 0 && var805 < var843.wid && var90 - 1 >= 0 && var90 - 1 < var843.hei && var843.collisions[var805 + (var90 - 1) * var843.wid] & 512 != 0;
                                                            } else {
                                                                var898 = true;
                                                            }
                                                        } else {
                                                            var898 = false;
                                                        }
                                                    } else {
                                                        var898 = false;
                                                    }
                                                } else {
                                                    var898 = false;
                                                }
                                            } else {
                                                var898 = true;
                                            }
                                        } else {
                                            var898 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (parent5._level == null) {
                                                var843 = null;
                                            } else {
                                                var843 = parent5._level.map;
                                            }
                                            if (var805 >= 0 && var805 < var843.wid && var90 >= 0 && var90 < var843.hei) {
                                                var849 = var843.collisions;
                                                var850 = var843.wid;
                                                var852 = var805 + var90 * var850;
                                                var854 = var849[var852];
                                                if (var854 & 8 != 0) {
                                                    if (var805 < 0 || var805 >= var843.wid || var90 + 1 < 0 || var90 + 1 >= var843.hei || var843.collisions[var805 + (var90 + 1) * var843.wid] & 1 != 0) {
                                                        var898 = var805 >= 0 && var805 < var843.wid && var90 - 1 >= 0 && var90 - 1 < var843.hei && var843.collisions[var805 + (var90 - 1) * var843.wid] & 512 != 0;
                                                    } else {
                                                        var898 = true;
                                                    }
                                                } else {
                                                    var898 = false;
                                                }
                                            } else {
                                                var898 = false;
                                            }
                                        } else {
                                            var898 = false;
                                        }
                                    }
                                    if (!var898) {
                                        if (parent5._level == null) {
                                            var900 = null;
                                        } else {
                                            var900 = parent5._level.map;
                                        }
                                        var902 = cast(null, Int);
                                        wid7 = var900.wid;
                                        var905 = var805 + var90 * var900.wid;
                                        if (var905 >= var900.fastSpots.length) {
                                            var908 = false;
                                        } else {
                                            fastSpots3 = cast var900.fastSpots;
                                            var911 = var900.fastSpots[var905];
                                            if (var911 != null) {
                                                if (var902 > 31) {
                                                    var915 = var911.high;
                                                } else {
                                                    var915 = var911.low;
                                                }
                                                var908 = var915 & 1 << var902 != 0;
                                            } else {
                                                var908 = false;
                                            }
                                        }
                                    } else {
                                        var908 = true;
                                    }
                                    if (!var908) {
                                        var688 = false;
                                        break;
                                    }
                                    var921 = var687 - var683;
                                    var687 = var921;
                                    if (var921 < 0) {
                                        var90 += var91;
                                        var687 += var680;
                                    }
                                }
                            }
                            var420 = var688;
                        }
                    } else {
                        var925 = var422;
                        var926 = var430;
                        var927 = var439;
                        var928 = var452;
                        if (false) {
                            var102 = parent5.isPositionEmptyWithoutOneWay;
                        } else {
                            var102 = parent5.isPositionEmpty;
                        }
                        if (var102(var422, var430) && var102(var439, var452)) {
                            var932 = var452 - var430;
                            var933 = var439 - var422;
                            var935 = (var932 < 0 ? -var932 : var932);
                            var937 = (var933 < 0 ? -var933 : var933);
                            var938 = var935 > var937;
                            if (var935 > var937) {
                                var925 = var430;
                                var926 = var422;
                                var927 = var452;
                                var928 = var439;
                            }
                            if (var927 < var925) {
                                var939 = var925;
                                var925 = var927;
                                var927 = var939;
                                var940 = var926;
                                var926 = var928;
                                var928 = var940;
                            }
                            var941 = var927 - var925;
                            var942 = var928 - var926;
                            var946 = Math.floor((var928 - var926 < 0 ? -var942 : var942));
                            var950 = Math.floor(var941 / 2.0);
                            var951 = var926;
                            var952 = (var926 < var928 ? 1 : -1);
                            var953 = true;
                            if (var938) {
                                var956 = var927 + 1;
                                for (var957 in var925...var956) {
                                    var958 = var102(var951, var957);
                                    if (!var958) {
                                        var953 = false;
                                        break;
                                    }
                                    var960 = var950 - var946;
                                    var950 = var960;
                                    if (var960 < 0) {
                                        var951 += var952;
                                        var950 += var941;
                                    }
                                }
                            } else {
                                var966 = var927 + 1;
                                for (var967 in var925...var966) {
                                    var968 = var102(var967, var951);
                                    if (!var968) {
                                        var953 = false;
                                        break;
                                    }
                                    var970 = var950 - var946;
                                    var950 = var970;
                                    if (var970 < 0) {
                                        var951 += var952;
                                        var950 += var941;
                                    }
                                }
                            }
                            var420 = var953;
                        } else {
                            var420 = false;
                        }
                    }
                }
                var975 = !var420;
            } else {
                var975 = true;
            }
        } else {
            var975 = false;
        }
        if (var975) {
            this.target = null;
        }
        if (!super.aiLocked()) {
            if (this.cd.fastCheck.exists(838860800)) {
                if (this.target != null) {
                    parent6 = this.parent;
                    target4 = this.target;
                    var992 = (parent6.cx + parent6.xr) * 24.0 + (target4.cx + target4.xr) * 24.0;
                    var7 = 0.4 + Math.random() * 0.19999999999999996;
                    target5 = this.target;
                    this.goto(var992 * var7, (target5.cy + target5.yr) * 24.0 - (2.5 + Math.random() * 0.5) * 24.0);
                } else {
                    bpf = this.getBeneathPf();
                    parent7 = this.parent;
                    if (parent7 == null) {
                        var1010 = 99999.0;
                    } else {
                        if (parent7 == null) {
                            var7 = 99999.0;
                        } else {
                            var1019 = this.cx + this.xr - (parent7.cx + parent7.xr);
                            var1034 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent7.cy + parent7.yr - 0.020833333333333332 * parent7.hei);
                            var7 = var1019 * var1019 + var1034 * var1034;
                        }
                        var1010 = Math.sqrt(var7);
                    }
                    if (var1010 <= 7.0 && bpf != null && bpf == this.parent.get_pf()) {
                        if (this._level == null) {
                            var1040 = null;
                        } else {
                            var1040 = this._level.map;
                        }
                        cx5 = this.cx;
                        cy5 = this.cy;
                        var1061 = !(cx5 < 0 || cx5 >= var1040.wid || cy5 < 0 || cy5 >= var1040.hei || var1040.collisions[cx5 + cy5 * var1040.wid] & 1 != 0);
                    } else {
                        var1061 = false;
                    }
                    if (var1061) {
                        this.stopFlight();
                    } else {
                        cd2 = this.cd;
                        var7 = 0.3 * this.cd.baseFps;
                        if (cd2.fastCheck.exists(694157312)) {
                            var1066 = true;
                        } else {
                            var1071 = Math.ffloor(var7 * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(694157312);
                            if (get2 == null || var1071 >= get2.frames || !false) {
                                if (var1071 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var1071;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(694157312, var1071);
                                        cd2.fastCheck.set(694157312, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            var1066 = false;
                        }
                        if (!var1066) {
                            this.dx *= 0.3;
                            this.dy *= 0.3;
                            if ((this.cy + this.yr) * 24.0 < this.ty) {
                                super.bump(0.0, -(0.06 + Math.random() * 0.06), null);
                            } else {
                                super.bump(0.0, 0.06 + Math.random() * 0.06, null);
                            }
                            parent8 = this.parent;
                            var8 = (parent8.cx + parent8.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                            parent9 = this.parent;
                            this.goto(var8, (parent9.cy + parent9.yr) * 24.0 - 48.0);
                        }
                    }
                }
                var1137 = (this.cx + this.xr) * 24.0;
                var7 = (this.cy + this.yr) * 24.0;
                var8 = this.tx;
                ty2 = this.ty;
                d = Math.sqrt((var1137 - var8) * (var1137 - var8) + (var7 - ty2) * (var7 - ty2));
                if (d > 5.0) {
                    a1 = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    dx3 = this.dx;
                    var1165 = Math.cos(a1);
                    if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                        if (this._buffedInfCache != null) {
                            var1173 = this._buffedInfCache;
                        } else {
                            if (this._baseInfCache == null) {
                                item9 = this.item;
                                if (item9._itemData == null) {
                                    dataItem6 = Data.item;
                                    kind7 = item9.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam2407):
                                            var21 = enumParam2407;
                                        case Active(enumParam2408):
                                            var21 = enumParam2408;
                                        case Talisman(enumParam2409):
                                            var21 = enumParam2409;
                                        case BagItem(enumParam2410):
                                            var21 = enumParam2410;
                                        case __D_Passive:
                                            var21 = null;
                                        case Consumable(enumParam2411):
                                            var21 = enumParam2411;
                                        case PreciousLoot(enumParam2412):
                                            var21 = enumParam2412;
                                        case Meta(enumParam2413):
                                            var21 = enumParam2413;
                                        case Perk(enumParam2414):
                                            var21 = enumParam2414;
                                        case Skin(enumParam2415):
                                            var21 = enumParam2415;
                                        case Head(enumParam2416):
                                            var21 = enumParam2416;
                                        case Aspect(enumParam2417):
                                            var21 = enumParam2417;
                                        case BossRushStatueUnlock(enumParam2418):
                                            var21 = enumParam2418;
                                    }
                                    item9._itemData = dataItem6.byId.get(var21);
                                }
                                var1197 = item9._itemData;
                                this._baseInfCache = var1197;
                            } else {
                                var1197 = this._baseInfCache;
                            }
                            commonProps2 = var1197.commonProps;
                            item10 = (commonProps2 : Data.Item_commonProps).item;
                            if (item10 == null) {
                                if (this._baseInfCache == null) {
                                    item11 = this.item;
                                    if (item11._itemData == null) {
                                        dataItem7 = Data.item;
                                        kind8 = item11.kind;
                                        switch (kind8) {
                                            case Weapon(enumParam2419):
                                                var21 = enumParam2419;
                                            case Active(enumParam2420):
                                                var21 = enumParam2420;
                                            case Talisman(enumParam2421):
                                                var21 = enumParam2421;
                                            case BagItem(enumParam2422):
                                                var21 = enumParam2422;
                                            case __D_Passive:
                                                var21 = null;
                                            case Consumable(enumParam2423):
                                                var21 = enumParam2423;
                                            case PreciousLoot(enumParam2424):
                                                var21 = enumParam2424;
                                            case Meta(enumParam2425):
                                                var21 = enumParam2425;
                                            case Perk(enumParam2426):
                                                var21 = enumParam2426;
                                            case Skin(enumParam2427):
                                                var21 = enumParam2427;
                                            case Head(enumParam2428):
                                                var21 = enumParam2428;
                                            case Aspect(enumParam2429):
                                                var21 = enumParam2429;
                                            case BossRushStatueUnlock(enumParam2430):
                                                var21 = enumParam2430;
                                        }
                                        item11._itemData = dataItem7.byId.get(var21);
                                    }
                                    var1222 = item11._itemData;
                                    this._baseInfCache = var1222;
                                    var1173 = var1222;
                                } else {
                                    var1173 = this._baseInfCache;
                                }
                            } else {
                                if (this._baseInfCache == null) {
                                    item12 = this.item;
                                    if (item12._itemData == null) {
                                        dataItem8 = Data.item;
                                        kind9 = item12.kind;
                                        switch (kind9) {
                                            case Weapon(enumParam2431):
                                                var21 = enumParam2431;
                                            case Active(enumParam2432):
                                                var21 = enumParam2432;
                                            case Talisman(enumParam2433):
                                                var21 = enumParam2433;
                                            case BagItem(enumParam2434):
                                                var21 = enumParam2434;
                                            case __D_Passive:
                                                var21 = null;
                                            case Consumable(enumParam2435):
                                                var21 = enumParam2435;
                                            case PreciousLoot(enumParam2436):
                                                var21 = enumParam2436;
                                            case Meta(enumParam2437):
                                                var21 = enumParam2437;
                                            case Perk(enumParam2438):
                                                var21 = enumParam2438;
                                            case Skin(enumParam2439):
                                                var21 = enumParam2439;
                                            case Head(enumParam2440):
                                                var21 = enumParam2440;
                                            case Aspect(enumParam2441):
                                                var21 = enumParam2441;
                                            case BossRushStatueUnlock(enumParam2442):
                                                var21 = enumParam2442;
                                        }
                                        item12._itemData = dataItem8.byId.get(var21);
                                    }
                                    var110 = item12._itemData;
                                    this._baseInfCache = var110;
                                } else {
                                    var110 = this._baseInfCache;
                                }
                                commonProps3 = var110.commonProps;
                                item13 = (commonProps3 : Data.Item_commonProps).item;
                                this._buffedInfCache = item13;
                                var1173 = item13;
                            }
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item14 = this.item;
                            if (item14._itemData == null) {
                                dataItem9 = Data.item;
                                kind10 = item14.kind;
                                switch (kind10) {
                                    case Weapon(enumParam2443):
                                        var21 = enumParam2443;
                                    case Active(enumParam2444):
                                        var21 = enumParam2444;
                                    case Talisman(enumParam2445):
                                        var21 = enumParam2445;
                                    case BagItem(enumParam2446):
                                        var21 = enumParam2446;
                                    case __D_Passive:
                                        var21 = null;
                                    case Consumable(enumParam2447):
                                        var21 = enumParam2447;
                                    case PreciousLoot(enumParam2448):
                                        var21 = enumParam2448;
                                    case Meta(enumParam2449):
                                        var21 = enumParam2449;
                                    case Perk(enumParam2450):
                                        var21 = enumParam2450;
                                    case Skin(enumParam2451):
                                        var21 = enumParam2451;
                                    case Head(enumParam2452):
                                        var21 = enumParam2452;
                                    case Aspect(enumParam2453):
                                        var21 = enumParam2453;
                                    case BossRushStatueUnlock(enumParam2454):
                                        var21 = enumParam2454;
                                }
                                item14._itemData = dataItem9.byId.get(var21);
                            }
                            var1272 = item14._itemData;
                            this._baseInfCache = var1272;
                            var1173 = var1272;
                        } else {
                            var1173 = this._baseInfCache;
                        }
                    }
                    this.dx = dx3 + var1165 * cast(var1173.props.speed, Float);
                    dy3 = this.dy;
                    var1280 = Math.sin(a1);
                    if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                        if (this._buffedInfCache != null) {
                            var1288 = this._buffedInfCache;
                        } else {
                            if (this._baseInfCache == null) {
                                item15 = this.item;
                                if (item15._itemData == null) {
                                    dataItem10 = Data.item;
                                    kind11 = item15.kind;
                                    switch (kind11) {
                                        case Weapon(enumParam2455):
                                            var21 = enumParam2455;
                                        case Active(enumParam2456):
                                            var21 = enumParam2456;
                                        case Talisman(enumParam2457):
                                            var21 = enumParam2457;
                                        case BagItem(enumParam2458):
                                            var21 = enumParam2458;
                                        case __D_Passive:
                                            var21 = null;
                                        case Consumable(enumParam2459):
                                            var21 = enumParam2459;
                                        case PreciousLoot(enumParam2460):
                                            var21 = enumParam2460;
                                        case Meta(enumParam2461):
                                            var21 = enumParam2461;
                                        case Perk(enumParam2462):
                                            var21 = enumParam2462;
                                        case Skin(enumParam2463):
                                            var21 = enumParam2463;
                                        case Head(enumParam2464):
                                            var21 = enumParam2464;
                                        case Aspect(enumParam2465):
                                            var21 = enumParam2465;
                                        case BossRushStatueUnlock(enumParam2466):
                                            var21 = enumParam2466;
                                    }
                                    item15._itemData = dataItem10.byId.get(var21);
                                }
                                var1312 = item15._itemData;
                                this._baseInfCache = var1312;
                            } else {
                                var1312 = this._baseInfCache;
                            }
                            commonProps4 = var1312.commonProps;
                            item16 = (commonProps4 : Data.Item_commonProps).item;
                            if (item16 == null) {
                                if (this._baseInfCache == null) {
                                    item17 = this.item;
                                    if (item17._itemData == null) {
                                        dataItem11 = Data.item;
                                        kind12 = item17.kind;
                                        switch (kind12) {
                                            case Weapon(enumParam2467):
                                                var21 = enumParam2467;
                                            case Active(enumParam2468):
                                                var21 = enumParam2468;
                                            case Talisman(enumParam2469):
                                                var21 = enumParam2469;
                                            case BagItem(enumParam2470):
                                                var21 = enumParam2470;
                                            case __D_Passive:
                                                var21 = null;
                                            case Consumable(enumParam2471):
                                                var21 = enumParam2471;
                                            case PreciousLoot(enumParam2472):
                                                var21 = enumParam2472;
                                            case Meta(enumParam2473):
                                                var21 = enumParam2473;
                                            case Perk(enumParam2474):
                                                var21 = enumParam2474;
                                            case Skin(enumParam2475):
                                                var21 = enumParam2475;
                                            case Head(enumParam2476):
                                                var21 = enumParam2476;
                                            case Aspect(enumParam2477):
                                                var21 = enumParam2477;
                                            case BossRushStatueUnlock(enumParam2478):
                                                var21 = enumParam2478;
                                        }
                                        item17._itemData = dataItem11.byId.get(var21);
                                    }
                                    var1338 = item17._itemData;
                                    this._baseInfCache = var1338;
                                    var1288 = var1338;
                                } else {
                                    var1288 = this._baseInfCache;
                                }
                            } else {
                                if (this._baseInfCache == null) {
                                    item18 = this.item;
                                    if (item18._itemData == null) {
                                        dataItem12 = Data.item;
                                        kind13 = item18.kind;
                                        switch (kind13) {
                                            case Weapon(enumParam2479):
                                                var21 = enumParam2479;
                                            case Active(enumParam2480):
                                                var21 = enumParam2480;
                                            case Talisman(enumParam2481):
                                                var21 = enumParam2481;
                                            case BagItem(enumParam2482):
                                                var21 = enumParam2482;
                                            case __D_Passive:
                                                var21 = null;
                                            case Consumable(enumParam2483):
                                                var21 = enumParam2483;
                                            case PreciousLoot(enumParam2484):
                                                var21 = enumParam2484;
                                            case Meta(enumParam2485):
                                                var21 = enumParam2485;
                                            case Perk(enumParam2486):
                                                var21 = enumParam2486;
                                            case Skin(enumParam2487):
                                                var21 = enumParam2487;
                                            case Head(enumParam2488):
                                                var21 = enumParam2488;
                                            case Aspect(enumParam2489):
                                                var21 = enumParam2489;
                                            case BossRushStatueUnlock(enumParam2490):
                                                var21 = enumParam2490;
                                        }
                                        item18._itemData = dataItem12.byId.get(var21);
                                    }
                                    var111 = item18._itemData;
                                    this._baseInfCache = var111;
                                } else {
                                    var111 = this._baseInfCache;
                                }
                                commonProps5 = var111.commonProps;
                                item19 = (commonProps5 : Data.Item_commonProps).item;
                                this._buffedInfCache = item19;
                                var1288 = item19;
                            }
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item20 = this.item;
                            if (item20._itemData == null) {
                                dataItem13 = Data.item;
                                kind14 = item20.kind;
                                switch (kind14) {
                                    case Weapon(enumParam2491):
                                        var21 = enumParam2491;
                                    case Active(enumParam2492):
                                        var21 = enumParam2492;
                                    case Talisman(enumParam2493):
                                        var21 = enumParam2493;
                                    case BagItem(enumParam2494):
                                        var21 = enumParam2494;
                                    case __D_Passive:
                                        var21 = null;
                                    case Consumable(enumParam2495):
                                        var21 = enumParam2495;
                                    case PreciousLoot(enumParam2496):
                                        var21 = enumParam2496;
                                    case Meta(enumParam2497):
                                        var21 = enumParam2497;
                                    case Perk(enumParam2498):
                                        var21 = enumParam2498;
                                    case Skin(enumParam2499):
                                        var21 = enumParam2499;
                                    case Head(enumParam2500):
                                        var21 = enumParam2500;
                                    case Aspect(enumParam2501):
                                        var21 = enumParam2501;
                                    case BossRushStatueUnlock(enumParam2502):
                                        var21 = enumParam2502;
                                }
                                item20._itemData = dataItem13.byId.get(var21);
                            }
                            var1388 = item20._itemData;
                            this._baseInfCache = var1388;
                            var1288 = var1388;
                        } else {
                            var1288 = this._baseInfCache;
                        }
                    }
                    this.dy = dy3 + var1280 * cast(var1288.props.speed, Float);
                }
                if (d <= 20.0) {
                    this.dx *= 0.75;
                    this.dy *= 0.75;
                }
            } else {
                if (this.target == null) {
                    parent10 = this.parent;
                    this.tx = (parent10.cx + parent10.xr) * 24.0;
                } else {
                    if (this.target.get_pf() == this.getBeneathPf()) {
                        target6 = this.target;
                        if (target6 == null) {
                            var1409 = 99999.0;
                        } else {
                            if (target6 == null) {
                                var7 = 99999.0;
                            } else {
                                var1418 = this.cx + this.xr - (target6.cx + target6.xr);
                                var1433 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target6.cy + target6.yr - 0.020833333333333332 * target6.hei);
                                var7 = var1418 * var1418 + var1433 * var1433;
                            }
                            var1409 = Math.sqrt(var7);
                        }
                        if (var1409 <= 5.0) {
                            this.startFlight();
                        } else {
                            target7 = this.target;
                            this.tx = (target7.cx + target7.xr) * 24.0;
                        }
                    } else {
                        this.startFlight();
                    }
                }
                if (this.getBeneathPf() != this.parent.get_pf()) {
                    this.startFlight();
                }
                if (this._level != null) {
                    if (this._level == null) {
                        var1444 = null;
                    } else {
                        var1444 = this._level.map;
                    }
                    if (var1444 != null) {
                        if (this._level == null) {
                            var1447 = null;
                        } else {
                            var1447 = this._level.map;
                        }
                        cx6 = this.cx;
                        var1452 = this.cy + 1;
                        if (cx6 < 0 || cx6 >= var1447.wid || var1452 < 0 || var1452 >= var1447.hei || var1447.collisions[cx6 + var1452 * var1447.wid] & 1 != 0) {
                            yr3 = this.yr;
                            if (this._level == null) {
                                var1472 = null;
                            } else {
                                var1472 = this._level.map;
                            }
                            var7 = var1472.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var7 && this.dy == 0.0) {
                                var1505 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1485 = null;
                                    } else {
                                        var1485 = this._level.map;
                                    }
                                    var1487 = this.cx;
                                    var1488 = this.cy;
                                    var1505 = var1487 >= 0 && var1487 < var1485.wid && var1488 >= 0 && var1488 < var1485.hei && var1485.collisions[var1487 + var1488 * var1485.wid] & 512 != 0;
                                } else {
                                    var1505 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1485 = null;
                                } else {
                                    var1485 = this._level.map;
                                }
                                var1487 = this.cx;
                                var1488 = this.cy;
                                var1505 = var1487 >= 0 && var1487 < var1485.wid && var1488 >= 0 && var1488 < var1485.hei && var1485.collisions[var1487 + var1488 * var1485.wid] & 512 != 0;
                            } else {
                                var1505 = false;
                            }
                        }
                    } else {
                        var1505 = false;
                    }
                } else {
                    var1505 = false;
                }
                if (var1505) {
                    var1513 = this.tx - (this.cx + this.xr) * 24.0;
                    if ((var1513 < 0.0 ? -var1513 : var1513) > 66.0) {
                        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                            if (this._buffedInfCache != null) {
                                var1524 = this._buffedInfCache;
                            } else {
                                if (this._baseInfCache == null) {
                                    item21 = this.item;
                                    if (item21._itemData == null) {
                                        dataItem14 = Data.item;
                                        kind15 = item21.kind;
                                        switch (kind15) {
                                            case Weapon(enumParam2503):
                                                var21 = enumParam2503;
                                            case Active(enumParam2504):
                                                var21 = enumParam2504;
                                            case Talisman(enumParam2505):
                                                var21 = enumParam2505;
                                            case BagItem(enumParam2506):
                                                var21 = enumParam2506;
                                            case __D_Passive:
                                                var21 = null;
                                            case Consumable(enumParam2507):
                                                var21 = enumParam2507;
                                            case PreciousLoot(enumParam2508):
                                                var21 = enumParam2508;
                                            case Meta(enumParam2509):
                                                var21 = enumParam2509;
                                            case Perk(enumParam2510):
                                                var21 = enumParam2510;
                                            case Skin(enumParam2511):
                                                var21 = enumParam2511;
                                            case Head(enumParam2512):
                                                var21 = enumParam2512;
                                            case Aspect(enumParam2513):
                                                var21 = enumParam2513;
                                            case BossRushStatueUnlock(enumParam2514):
                                                var21 = enumParam2514;
                                        }
                                        item21._itemData = dataItem14.byId.get(var21);
                                    }
                                    var1548 = item21._itemData;
                                    this._baseInfCache = var1548;
                                } else {
                                    var1548 = this._baseInfCache;
                                }
                                commonProps6 = var1548.commonProps;
                                item22 = (commonProps6 : Data.Item_commonProps).item;
                                if (item22 == null) {
                                    if (this._baseInfCache == null) {
                                        item23 = this.item;
                                        if (item23._itemData == null) {
                                            dataItem15 = Data.item;
                                            kind16 = item23.kind;
                                            switch (kind16) {
                                                case Weapon(enumParam2515):
                                                    var21 = enumParam2515;
                                                case Active(enumParam2516):
                                                    var21 = enumParam2516;
                                                case Talisman(enumParam2517):
                                                    var21 = enumParam2517;
                                                case BagItem(enumParam2518):
                                                    var21 = enumParam2518;
                                                case __D_Passive:
                                                    var21 = null;
                                                case Consumable(enumParam2519):
                                                    var21 = enumParam2519;
                                                case PreciousLoot(enumParam2520):
                                                    var21 = enumParam2520;
                                                case Meta(enumParam2521):
                                                    var21 = enumParam2521;
                                                case Perk(enumParam2522):
                                                    var21 = enumParam2522;
                                                case Skin(enumParam2523):
                                                    var21 = enumParam2523;
                                                case Head(enumParam2524):
                                                    var21 = enumParam2524;
                                                case Aspect(enumParam2525):
                                                    var21 = enumParam2525;
                                                case BossRushStatueUnlock(enumParam2526):
                                                    var21 = enumParam2526;
                                            }
                                            item23._itemData = dataItem15.byId.get(var21);
                                        }
                                        var1574 = item23._itemData;
                                        this._baseInfCache = var1574;
                                        var1524 = var1574;
                                    } else {
                                        var1524 = this._baseInfCache;
                                    }
                                } else {
                                    if (this._baseInfCache == null) {
                                        item24 = this.item;
                                        if (item24._itemData == null) {
                                            dataItem16 = Data.item;
                                            kind17 = item24.kind;
                                            switch (kind17) {
                                                case Weapon(enumParam2527):
                                                    var21 = enumParam2527;
                                                case Active(enumParam2528):
                                                    var21 = enumParam2528;
                                                case Talisman(enumParam2529):
                                                    var21 = enumParam2529;
                                                case BagItem(enumParam2530):
                                                    var21 = enumParam2530;
                                                case __D_Passive:
                                                    var21 = null;
                                                case Consumable(enumParam2531):
                                                    var21 = enumParam2531;
                                                case PreciousLoot(enumParam2532):
                                                    var21 = enumParam2532;
                                                case Meta(enumParam2533):
                                                    var21 = enumParam2533;
                                                case Perk(enumParam2534):
                                                    var21 = enumParam2534;
                                                case Skin(enumParam2535):
                                                    var21 = enumParam2535;
                                                case Head(enumParam2536):
                                                    var21 = enumParam2536;
                                                case Aspect(enumParam2537):
                                                    var21 = enumParam2537;
                                                case BossRushStatueUnlock(enumParam2538):
                                                    var21 = enumParam2538;
                                            }
                                            item24._itemData = dataItem16.byId.get(var21);
                                        }
                                        var1599 = item24._itemData;
                                        this._baseInfCache = var1599;
                                    } else {
                                        var1599 = this._baseInfCache;
                                    }
                                    commonProps7 = var1599.commonProps;
                                    item25 = (commonProps7 : Data.Item_commonProps).item;
                                    this._buffedInfCache = item25;
                                    var1524 = item25;
                                }
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item26 = this.item;
                                if (item26._itemData == null) {
                                    dataItem17 = Data.item;
                                    kind18 = item26.kind;
                                    switch (kind18) {
                                        case Weapon(enumParam2539):
                                            var21 = enumParam2539;
                                        case Active(enumParam2540):
                                            var21 = enumParam2540;
                                        case Talisman(enumParam2541):
                                            var21 = enumParam2541;
                                        case BagItem(enumParam2542):
                                            var21 = enumParam2542;
                                        case __D_Passive:
                                            var21 = null;
                                        case Consumable(enumParam2543):
                                            var21 = enumParam2543;
                                        case PreciousLoot(enumParam2544):
                                            var21 = enumParam2544;
                                        case Meta(enumParam2545):
                                            var21 = enumParam2545;
                                        case Perk(enumParam2546):
                                            var21 = enumParam2546;
                                        case Skin(enumParam2547):
                                            var21 = enumParam2547;
                                        case Head(enumParam2548):
                                            var21 = enumParam2548;
                                        case Aspect(enumParam2549):
                                            var21 = enumParam2549;
                                        case BossRushStatueUnlock(enumParam2550):
                                            var21 = enumParam2550;
                                    }
                                    item26._itemData = dataItem17.byId.get(var21);
                                }
                                var1625 = item26._itemData;
                                this._baseInfCache = var1625;
                                var1524 = var1625;
                            } else {
                                var1524 = this._baseInfCache;
                            }
                        }
                        super.bump(cast(var1524.props.bump, Float) * (0.9 + Math.random() * 0.20000000000000007) * ((this.cx + this.xr) * 24.0 < this.tx ? 1 : -1), -(0.1 + Math.random() * 0.19999999999999998), null);
                    } else {
                        this.dx *= 0.6;
                    }
                }
            }
            if (this.target != null) {
                target8 = this.target;
                if (target8 == null) {
                    var1658 = this.dir;
                } else {
                    var1658 = ((target8.cx + target8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
            } else {
                var1658 = ((this.cx + this.xr) * 24.0 + 5.0 < this.tx ? 1 : (this.tx < (this.cx + this.xr) * 24.0 - 5.0 ? -1 : 0));
            }
            this.delayedDir(var1658);
            if (!this.cd.fastCheck.exists(689963008) && this.target != null && this.shoot.isReady()) {
                target9 = this.target;
                if (!Std.is(target9, en.inter.Door) && !Std.is(target9, en.active.EtheralDoorSocle)) {
                    var1724 = false;
                } else {
                    if (this._level == null) {
                        var1704 = null;
                    } else {
                        var1704 = this._level.map;
                    }
                    cx7 = target9.cx;
                    cy6 = target9.cy;
                    var1724 = cx7 < 0 || cx7 >= var1704.wid || cy6 < 0 || cy6 >= var1704.hei || var1704.collisions[cx7 + cy6 * var1704.wid] & 1 != 0;
                }
                if (var1724) {
                    var1740 = super.sightCheckCase(target9.cx - 1, target9.cy, false, null) || super.sightCheckCase(target9.cx + 1, target9.cy, false, null);
                } else {
                    var1749 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var1762 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var1771 = Std.int((target9.cx + target9.xr) * 24.0 / 24.0);
                    var1784 = Std.int(((target9.cy + target9.yr) * 24.0 - target9.hei * 0.5) / 24.0);
                    if (null != null) {
                        var1785 = var1749;
                        var1786 = var1762;
                        var1787 = var1771;
                        var1788 = var1784;
                        if (this._level == null) {
                            var1790 = null;
                        } else {
                            var1790 = this._level.map;
                        }
                        if (var1749 >= 0 && var1749 < var1790.wid && var1762 >= 0 && var1762 < var1790.hei) {
                            if (var1749 < 0 || var1749 >= var1790.wid || var1762 < 0 || var1762 >= var1790.hei || var1790.collisions[var1749 + var1762 * var1790.wid] & 1 != 0 && var1790.collisions[var1749 + var1762 * var1790.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1826 = null;
                                    } else {
                                        var1826 = this._level.map;
                                    }
                                    if (var1749 >= 0 && var1749 < var1826.wid && var1762 >= 0 && var1762 < var1826.hei) {
                                        if (var1826.collisions[var1749 + var1762 * var1826.wid] & 8 != 0) {
                                            if (var1749 < 0 || var1749 >= var1826.wid || var1762 + 1 < 0 || var1762 + 1 >= var1826.hei || var1826.collisions[var1749 + (var1762 + 1) * var1826.wid] & 1 != 0) {
                                                var1881 = var1749 >= 0 && var1749 < var1826.wid && var1762 - 1 >= 0 && var1762 - 1 < var1826.hei && var1826.collisions[var1749 + (var1762 - 1) * var1826.wid] & 512 != 0;
                                            } else {
                                                var1881 = true;
                                            }
                                        } else {
                                            var1881 = false;
                                        }
                                    } else {
                                        var1881 = false;
                                    }
                                } else {
                                    var1881 = false;
                                }
                            } else {
                                var1881 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1826 = null;
                                } else {
                                    var1826 = this._level.map;
                                }
                                if (var1749 >= 0 && var1749 < var1826.wid && var1762 >= 0 && var1762 < var1826.hei) {
                                    if (var1826.collisions[var1749 + var1762 * var1826.wid] & 8 != 0) {
                                        if (var1749 < 0 || var1749 >= var1826.wid || var1762 + 1 < 0 || var1762 + 1 >= var1826.hei || var1826.collisions[var1749 + (var1762 + 1) * var1826.wid] & 1 != 0) {
                                            var1881 = var1749 >= 0 && var1749 < var1826.wid && var1762 - 1 >= 0 && var1762 - 1 < var1826.hei && var1826.collisions[var1749 + (var1762 - 1) * var1826.wid] & 512 != 0;
                                        } else {
                                            var1881 = true;
                                        }
                                    } else {
                                        var1881 = false;
                                    }
                                } else {
                                    var1881 = false;
                                }
                            } else {
                                var1881 = false;
                            }
                        }
                        if (!var1881) {
                            if (this._level == null) {
                                var1883 = null;
                            } else {
                                var1883 = this._level.map;
                            }
                            var1885 = cast(null, Int);
                            var1888 = var1749 + var1762 * var1883.wid;
                            if (var1888 >= var1883.fastSpots.length) {
                                var1891 = false;
                            } else {
                                var1894 = var1883.fastSpots[var1888];
                                if (var1894 != null) {
                                    if (var1885 > 31) {
                                        var1898 = var1894.high;
                                    } else {
                                        var1898 = var1894.low;
                                    }
                                    var1891 = var1898 & 1 << var1885 != 0;
                                } else {
                                    var1891 = false;
                                }
                            }
                        } else {
                            var1891 = true;
                        }
                        if (var1891) {
                            if (this._level == null) {
                                var1904 = null;
                            } else {
                                var1904 = this._level.map;
                            }
                            if (var1771 >= 0 && var1771 < var1904.wid && var1784 >= 0 && var1784 < var1904.hei) {
                                if (var1771 < 0 || var1771 >= var1904.wid || var1784 < 0 || var1784 >= var1904.hei || var1904.collisions[var1771 + var1784 * var1904.wid] & 1 != 0 && var1904.collisions[var1771 + var1784 * var1904.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var1940 = null;
                                        } else {
                                            var1940 = this._level.map;
                                        }
                                        if (var1771 >= 0 && var1771 < var1940.wid && var1784 >= 0 && var1784 < var1940.hei) {
                                            if (var1940.collisions[var1771 + var1784 * var1940.wid] & 8 != 0) {
                                                if (var1771 < 0 || var1771 >= var1940.wid || var1784 + 1 < 0 || var1784 + 1 >= var1940.hei || var1940.collisions[var1771 + (var1784 + 1) * var1940.wid] & 1 != 0) {
                                                    var1995 = var1771 >= 0 && var1771 < var1940.wid && var1784 - 1 >= 0 && var1784 - 1 < var1940.hei && var1940.collisions[var1771 + (var1784 - 1) * var1940.wid] & 512 != 0;
                                                } else {
                                                    var1995 = true;
                                                }
                                            } else {
                                                var1995 = false;
                                            }
                                        } else {
                                            var1995 = false;
                                        }
                                    } else {
                                        var1995 = false;
                                    }
                                } else {
                                    var1995 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var1940 = null;
                                    } else {
                                        var1940 = this._level.map;
                                    }
                                    if (var1771 >= 0 && var1771 < var1940.wid && var1784 >= 0 && var1784 < var1940.hei) {
                                        if (var1940.collisions[var1771 + var1784 * var1940.wid] & 8 != 0) {
                                            if (var1771 < 0 || var1771 >= var1940.wid || var1784 + 1 < 0 || var1784 + 1 >= var1940.hei || var1940.collisions[var1771 + (var1784 + 1) * var1940.wid] & 1 != 0) {
                                                var1995 = var1771 >= 0 && var1771 < var1940.wid && var1784 - 1 >= 0 && var1784 - 1 < var1940.hei && var1940.collisions[var1771 + (var1784 - 1) * var1940.wid] & 512 != 0;
                                            } else {
                                                var1995 = true;
                                            }
                                        } else {
                                            var1995 = false;
                                        }
                                    } else {
                                        var1995 = false;
                                    }
                                } else {
                                    var1995 = false;
                                }
                            }
                            if (!var1995) {
                                if (this._level == null) {
                                    var1997 = null;
                                } else {
                                    var1997 = this._level.map;
                                }
                                var1999 = cast(null, Int);
                                var2002 = var1771 + var1784 * var1997.wid;
                                if (var2002 >= var1997.fastSpots.length) {
                                    var2005 = false;
                                } else {
                                    var2008 = var1997.fastSpots[var2002];
                                    if (var2008 != null) {
                                        if (var1999 > 31) {
                                            var2012 = var2008.high;
                                        } else {
                                            var2012 = var2008.low;
                                        }
                                        var2005 = var2012 & 1 << var1999 != 0;
                                    } else {
                                        var2005 = false;
                                    }
                                }
                            } else {
                                var2005 = true;
                            }
                            var2018 = !var2005;
                        } else {
                            var2018 = true;
                        }
                        if (var2018) {
                            var1740 = false;
                        } else {
                            var2021 = var1784 - var1762;
                            var2022 = var1771 - var1749;
                            var2024 = (var2021 < 0 ? -var2021 : var2021);
                            var2026 = (var2022 < 0 ? -var2022 : var2022);
                            var2027 = var2024 > var2026;
                            if (var2024 > var2026) {
                                var1785 = var1762;
                                var1786 = var1749;
                                var1787 = var1784;
                                var1788 = var1771;
                            }
                            if (var1787 < var1785) {
                                var2028 = var1785;
                                var1785 = var1787;
                                var1787 = var2028;
                                var2029 = var1786;
                                var1786 = var1788;
                                var1788 = var2029;
                            }
                            var2030 = var1787 - var1785;
                            var2031 = var1788 - var1786;
                            var2035 = Math.floor((var1788 - var1786 < 0 ? -var2031 : var2031));
                            var2039 = Math.floor(var2030 / 2.0);
                            var2040 = var1786;
                            var2041 = (var1786 < var1788 ? 1 : -1);
                            var2042 = true;
                            if (var2027) {
                                var2045 = var1787 + 1;
                                for (var2046 in var1785...var2045) {
                                    if (this._level == null) {
                                        var2048 = null;
                                    } else {
                                        var2048 = this._level.map;
                                    }
                                    if (var2040 >= 0 && var2040 < var2048.wid && var2046 >= 0 && var2046 < var2048.hei) {
                                        if (var2040 >= 0 && var2040 < var2048.wid && var2046 >= 0 && var2046 < var2048.hei) {
                                            wid8 = var2048.wid;
                                            var2070 = var2048.collisions[var2040 + var2046 * var2048.wid] & 1 != 0;
                                        } else {
                                            var2070 = true;
                                        }
                                        if (var2070) {
                                            wid9 = var2048.wid;
                                            if (var2048.collisions[var2040 + var2046 * var2048.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var2084 = null;
                                                    } else {
                                                        var2084 = this._level.map;
                                                    }
                                                    if (var2040 >= 0 && var2040 < var2084.wid && var2046 >= 0 && var2046 < var2084.hei) {
                                                        var2090 = var2084.collisions;
                                                        var2091 = var2084.wid;
                                                        var2093 = var2040 + var2046 * var2091;
                                                        var2095 = var2090[var2093];
                                                        if (var2095 & 8 != 0) {
                                                            if (var2040 < 0 || var2040 >= var2084.wid || var2046 + 1 < 0 || var2046 + 1 >= var2084.hei || var2084.collisions[var2040 + (var2046 + 1) * var2084.wid] & 1 != 0) {
                                                                var2138 = var2040 >= 0 && var2040 < var2084.wid && var2046 - 1 >= 0 && var2046 - 1 < var2084.hei && var2084.collisions[var2040 + (var2046 - 1) * var2084.wid] & 512 != 0;
                                                            } else {
                                                                var2138 = true;
                                                            }
                                                        } else {
                                                            var2138 = false;
                                                        }
                                                    } else {
                                                        var2138 = false;
                                                    }
                                                } else {
                                                    var2138 = false;
                                                }
                                            } else {
                                                var2138 = true;
                                            }
                                        } else {
                                            var2138 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var2084 = null;
                                            } else {
                                                var2084 = this._level.map;
                                            }
                                            if (var2040 >= 0 && var2040 < var2084.wid && var2046 >= 0 && var2046 < var2084.hei) {
                                                var2090 = var2084.collisions;
                                                var2091 = var2084.wid;
                                                var2093 = var2040 + var2046 * var2091;
                                                var2095 = var2090[var2093];
                                                if (var2095 & 8 != 0) {
                                                    if (var2040 < 0 || var2040 >= var2084.wid || var2046 + 1 < 0 || var2046 + 1 >= var2084.hei || var2084.collisions[var2040 + (var2046 + 1) * var2084.wid] & 1 != 0) {
                                                        var2138 = var2040 >= 0 && var2040 < var2084.wid && var2046 - 1 >= 0 && var2046 - 1 < var2084.hei && var2084.collisions[var2040 + (var2046 - 1) * var2084.wid] & 512 != 0;
                                                    } else {
                                                        var2138 = true;
                                                    }
                                                } else {
                                                    var2138 = false;
                                                }
                                            } else {
                                                var2138 = false;
                                            }
                                        } else {
                                            var2138 = false;
                                        }
                                    }
                                    if (!var2138) {
                                        if (this._level == null) {
                                            var2140 = null;
                                        } else {
                                            var2140 = this._level.map;
                                        }
                                        var2142 = cast(null, Int);
                                        wid10 = var2140.wid;
                                        var2145 = var2040 + var2046 * var2140.wid;
                                        if (var2145 >= var2140.fastSpots.length) {
                                            var115 = false;
                                        } else {
                                            fastSpots4 = cast var2140.fastSpots;
                                            var2150 = var2140.fastSpots[var2145];
                                            if (var2150 != null) {
                                                if (var2142 > 31) {
                                                    var2154 = var2150.high;
                                                } else {
                                                    var2154 = var2150.low;
                                                }
                                                var115 = var2154 & 1 << var2142 != 0;
                                            } else {
                                                var115 = false;
                                            }
                                        }
                                    } else {
                                        var115 = true;
                                    }
                                    if (!var115) {
                                        var2042 = false;
                                        break;
                                    }
                                    var2160 = var2039 - var2035;
                                    var2039 = var2160;
                                    if (var2160 < 0) {
                                        var2040 += var2041;
                                        var2039 += var2030;
                                    }
                                }
                            } else {
                                var2166 = var1787 + 1;
                                for (var2167 in var1785...var2166) {
                                    if (this._level == null) {
                                        var2169 = null;
                                    } else {
                                        var2169 = this._level.map;
                                    }
                                    if (var2167 >= 0 && var2167 < var2169.wid && var2040 >= 0 && var2040 < var2169.hei) {
                                        if (var2167 >= 0 && var2167 < var2169.wid && var2040 >= 0 && var2040 < var2169.hei) {
                                            wid11 = var2169.wid;
                                            var2191 = var2169.collisions[var2167 + var2040 * var2169.wid] & 1 != 0;
                                        } else {
                                            var2191 = true;
                                        }
                                        if (var2191) {
                                            wid12 = var2169.wid;
                                            if (var2169.collisions[var2167 + var2040 * var2169.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var2205 = null;
                                                    } else {
                                                        var2205 = this._level.map;
                                                    }
                                                    if (var2167 >= 0 && var2167 < var2205.wid && var2040 >= 0 && var2040 < var2205.hei) {
                                                        var2211 = var2205.collisions;
                                                        var2212 = var2205.wid;
                                                        var2214 = var2167 + var2040 * var2212;
                                                        var2216 = var2211[var2214];
                                                        if (var2216 & 8 != 0) {
                                                            if (var2167 < 0 || var2167 >= var2205.wid || var2040 + 1 < 0 || var2040 + 1 >= var2205.hei || var2205.collisions[var2167 + (var2040 + 1) * var2205.wid] & 1 != 0) {
                                                                var2260 = var2167 >= 0 && var2167 < var2205.wid && var2040 - 1 >= 0 && var2040 - 1 < var2205.hei && var2205.collisions[var2167 + (var2040 - 1) * var2205.wid] & 512 != 0;
                                                            } else {
                                                                var2260 = true;
                                                            }
                                                        } else {
                                                            var2260 = false;
                                                        }
                                                    } else {
                                                        var2260 = false;
                                                    }
                                                } else {
                                                    var2260 = false;
                                                }
                                            } else {
                                                var2260 = true;
                                            }
                                        } else {
                                            var2260 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var2205 = null;
                                            } else {
                                                var2205 = this._level.map;
                                            }
                                            if (var2167 >= 0 && var2167 < var2205.wid && var2040 >= 0 && var2040 < var2205.hei) {
                                                var2211 = var2205.collisions;
                                                var2212 = var2205.wid;
                                                var2214 = var2167 + var2040 * var2212;
                                                var2216 = var2211[var2214];
                                                if (var2216 & 8 != 0) {
                                                    if (var2167 < 0 || var2167 >= var2205.wid || var2040 + 1 < 0 || var2040 + 1 >= var2205.hei || var2205.collisions[var2167 + (var2040 + 1) * var2205.wid] & 1 != 0) {
                                                        var2260 = var2167 >= 0 && var2167 < var2205.wid && var2040 - 1 >= 0 && var2040 - 1 < var2205.hei && var2205.collisions[var2167 + (var2040 - 1) * var2205.wid] & 512 != 0;
                                                    } else {
                                                        var2260 = true;
                                                    }
                                                } else {
                                                    var2260 = false;
                                                }
                                            } else {
                                                var2260 = false;
                                            }
                                        } else {
                                            var2260 = false;
                                        }
                                    }
                                    if (!var2260) {
                                        if (this._level == null) {
                                            var2262 = null;
                                        } else {
                                            var2262 = this._level.map;
                                        }
                                        var2264 = cast(null, Int);
                                        wid13 = var2262.wid;
                                        var2267 = var2167 + var2040 * var2262.wid;
                                        if (var2267 >= var2262.fastSpots.length) {
                                            var2270 = false;
                                        } else {
                                            fastSpots5 = cast var2262.fastSpots;
                                            var2273 = var2262.fastSpots[var2267];
                                            if (var2273 != null) {
                                                if (var2264 > 31) {
                                                    var2277 = var2273.high;
                                                } else {
                                                    var2277 = var2273.low;
                                                }
                                                var2270 = var2277 & 1 << var2264 != 0;
                                            } else {
                                                var2270 = false;
                                            }
                                        }
                                    } else {
                                        var2270 = true;
                                    }
                                    if (!var2270) {
                                        var2042 = false;
                                        break;
                                    }
                                    var2283 = var2039 - var2035;
                                    var2039 = var2283;
                                    if (var2283 < 0) {
                                        var2040 += var2041;
                                        var2039 += var2030;
                                    }
                                }
                            }
                            var1740 = var2042;
                        }
                    } else {
                        var2287 = var1749;
                        var2288 = var1762;
                        var2289 = var1771;
                        var2290 = var1784;
                        if (false) {
                            var2291 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var2291 = this.isPositionEmpty;
                        }
                        if (var2291(var1749, var1762) && var2291(var1771, var1784)) {
                            var2295 = var1784 - var1762;
                            var2296 = var1771 - var1749;
                            var2298 = (var2295 < 0 ? -var2295 : var2295);
                            var2300 = (var2296 < 0 ? -var2296 : var2296);
                            var2301 = var2298 > var2300;
                            if (var2298 > var2300) {
                                var2287 = var1762;
                                var2288 = var1749;
                                var2289 = var1784;
                                var2290 = var1771;
                            }
                            if (var2289 < var2287) {
                                var2302 = var2287;
                                var2287 = var2289;
                                var2289 = var2302;
                                var2303 = var2288;
                                var2288 = var2290;
                                var2290 = var2303;
                            }
                            var2304 = var2289 - var2287;
                            var2305 = var2290 - var2288;
                            var2309 = Math.floor((var2290 - var2288 < 0 ? -var2305 : var2305));
                            var2313 = Math.floor(var2304 / 2.0);
                            var2314 = var2288;
                            var2315 = (var2288 < var2290 ? 1 : -1);
                            var2316 = true;
                            if (var2301) {
                                var2319 = var2289 + 1;
                                for (var2320 in var2287...var2319) {
                                    var2321 = var2291(var2314, var2320);
                                    if (!var2321) {
                                        var2316 = false;
                                        break;
                                    }
                                    var2323 = var2313 - var2309;
                                    var2313 = var2323;
                                    if (var2323 < 0) {
                                        var2314 += var2315;
                                        var2313 += var2304;
                                    }
                                }
                            } else {
                                var2329 = var2289 + 1;
                                for (var2330 in var2287...var2329) {
                                    var2331 = var2291(var2330, var2314);
                                    if (!var2331) {
                                        var2316 = false;
                                        break;
                                    }
                                    var2333 = var2313 - var2309;
                                    var2313 = var2333;
                                    if (var2333 < 0) {
                                        var2314 += var2315;
                                        var2313 += var2304;
                                    }
                                }
                            }
                            var1740 = var2316;
                        } else {
                            var1740 = false;
                        }
                    }
                }
            } else {
                var1740 = false;
            }
            if (var1740) {
                this.shoot.prepare(null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.Chicken.__eclids;
    }

    public override function getCLID(): Int {
        return en.pet.Chicken.__clid;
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
        var tx2: Float = this.tx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), tx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var ty2: Float = this.ty;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), ty2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ty2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var delayedDirVal2: Int = this.delayedDirVal;
        if (delayedDirVal2 >= 0 && delayedDirVal2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = delayedDirVal2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out8.b);
            var pos5: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos5 + 1;
            b5[pos5] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), delayedDirVal2);
            @:privateAccess out9.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("delayedDirVal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.pet.Chicken.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 2415519;
        this.delayedDirVal = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var11;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float2;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var30: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var32: Int = input3.get(inPos3);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.delayedDirVal = var32;
    }
}
