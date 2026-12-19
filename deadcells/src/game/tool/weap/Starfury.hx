// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
class Starfury extends tool.Cooldown.Weapon {
    public var hitEntities: Array<Entity>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitEntities = ([] : Array<Entity>);
        super(o, i);
        this.owner.heroSignals.backpackWeaponHitSignal.add(this.onHitFromBackpack, null, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var35: Float = 0.15 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var38: Int = (var35 > 0.0 ? 1 : -1);
            var var46: Float = 0.5 + (owner2.dx + owner2.bdx + (var35 < 0.0 ? -var35 : var35)) * 5.0;
            var var48: Float;
            if (owner2.get_pf() == null) {
                var48 = 0.0;
            } else {
                var var52: Float;
                var52 = owner2.cx + owner2.xr;
                var var54: Int;
                if (var38 == -1) {
                    var54 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var54 = pf.left + pf.wid - 1 + 1;
                }
                var var61: Float;
                var61 = var52 - var54;
                var48 = (var61 < 0.0 ? -var61 : var61);
            }
            if (var46 < var48) {
                owner2.bump(var35, 0.0, true);
            }
        }
        this.hitEntities = ([] : Array<Entity>);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var67: tool.Team = owner3._team;
            e = var67.opponentsIterator.reset(var67);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit) {
            this.shootStars(2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.hitEntities.push(e);
        }
    }

    public function onHitFromBackpack(weapon: tool.Cooldown.Weapon, target: Entity): Void {
        this.shootStars(2);
    }

    public function shootStars(count: Int): Void {
        var chosenEntities: Array<Entity> = this.pickEnemies(count);
        if (chosenEntities == null || chosenEntities.length == 0) {
            return;
        }
        for (e in chosenEntities) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(2);
            var n: Int;
            n = 1;
            if (this.item.hasAffix("DoubleBullets")) {
                n++;
                var atkBaseDmg: Dynamic;
                atkBaseDmg = atk.baseDmg;
                var var17: Float;
                if (atkBaseDmg == null) {
                    var17 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(atkBaseDmg);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var17 = cast(atkBaseDmg, Float);
                        case TBool:
                            var17 = (cast(atkBaseDmg, Bool) == true ? 1.0 : 0.0);
                        case TClass(var23):
                            if (var23 != hl.types.ArrayBase) {
                                if (var23 != String) {
                                    var17 = 0.0;
                                } else {
                                    var var37: String;
                                    if (atkBaseDmg == null) {
                                        var37 = null;
                                    } else {
                                        var37 = Std.string(atkBaseDmg);
                                    }
                                    var17 = cast(Std.parseInt("0x" + var37.substr(1, 999)), Int);
                                }
                            } else {
                                var var26: Array<Float>;
                                var26 = atkBaseDmg;
                                if (var26.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var71: Float;
                                        var71 = var26[0];
                                        var var30: Float;
                                        if (null == null) {
                                            var30 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var81: Float;
                                            var81 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var81;
                                            var30 = 0.9 + ((Std.int(var81) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var93: Float;
                                        var93 = var71 * var30;
                                        var var106: Float;
                                        if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                                            var106 = Std.int((var93 > 0.0 ? var93 + 0.5 : (var93 < 0.0 ? var93 - 0.5 : 0.0)));
                                        } else {
                                            var106 = var93;
                                        }
                                        var17 = var106;
                                    } else {
                                        var17 = var26[0];
                                    }
                                } else {
                                    if (false) {
                                        var17 = (var26[0] + var26[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var124: Float;
                                            var124 = var26[0];
                                            var17 = var124 + Math.random() * (var26[1] - var124);
                                        } else {
                                            var var140: Float;
                                            var140 = var26[0];
                                            var var148: Float;
                                            var148 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var148;
                                            var17 = var140 + ((Std.int(var148) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var140);
                                        }
                                    }
                                }
                            }
                        default:
                            var17 = 0.0;
                    }
                }
                atk.overrideBaseDamage(var17 * 0.6);
            }
            var i: Int;
            i = 0;
            while (i < n) {
                i++;
                var owner2: en.Hero;
                owner2 = this.owner;
                var propsSpeed: Null<Float>;
                propsSpeed = this.itemInf.props.speed;
                var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps = this.itemInf.props;
                var distance2: Null<Float>;
                distance2 = itemInfProps.distance;
                var b: en.bu.ShootingStar;
                b = new en.bu.ShootingStar(owner2, atk, e, propsSpeed, itemInfProps.distance);
                b.init();
                b.shootFromWeapon(this);
                var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps2 = this.itemInf.props;
                var offsetX2: Null<Float>;
                var offsetX: Float;
                offsetX2 = itemInfProps2.offsetX;
                offsetX = cast(itemInfProps2.offsetX, Float) * 24.0;
                var var188: Float;
                var188 = Math.random() * (offsetX - -offsetX);
                var rndOffsetX: Float;
                rndOffsetX = -offsetX + var188;
                var itemInfProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps3 = this.itemInf.props;
                var offsetY2: Null<Float>;
                var offsetY: Float;
                offsetY2 = itemInfProps3.offsetY;
                offsetY = cast(itemInfProps3.offsetY, Float) * 24.0;
                var var196: Float;
                var196 = Math.random() * (offsetY - -offsetY);
                var rndOffsetY: Float;
                rndOffsetY = -offsetY + var196;
                var itemInfProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps4 = this.itemInf.props;
                var height2: Null<Float>;
                height2 = itemInfProps4.height;
                var hei: Float;
                hei = cast(itemInfProps4.height, Float) * 24.0;
                var owner4: en.Hero;
                owner4 = this.owner;
                var cx2: Int;
                cx2 = owner4.cx;
                var cx3: Float;
                cx3 = owner4.cx;
                var xr2: Float;
                xr2 = owner4.xr;
                var x: Float;
                x = (cx3 + owner4.xr) * 24.0 + rndOffsetX;
                var owner3: en.Hero;
                owner3 = this.owner;
                var cy2: Int;
                cy2 = owner3.cy;
                var cy3: Float;
                cy3 = owner3.cy;
                var yr2: Float;
                yr2 = owner3.yr;
                var y: Float;
                y = (cy3 + owner3.yr) * 24.0 - hei - rndOffsetY;
                b.initOrigin(x, y);
            }
        }
    }

    public function pickEnemies(count: Int): Array<Entity> {
        var chosenEnemies: Array<Entity> = ([] : Array<Entity>);
        var possibleEntities: Array<Entity> = ([] : Array<Entity>);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var27: Bool;
            if (e.life > 0 && e.canBeDetected() && e._targetable) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var var19: Float;
                if (e == null) {
                    var19 = 99999.0;
                } else {
                    var var95: Float;
                    if (e == null) {
                        var95 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = owner2.cx;
                        var cx2: Float;
                        cx2 = owner2.cx;
                        var xr2: Float;
                        xr2 = owner2.xr;
                        var var98: Float;
                        var98 = cx2 + owner2.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var102: Float;
                        var102 = var98 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = owner2.cy;
                        var cy3: Float;
                        cy3 = owner2.cy;
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var106: Float;
                        var106 = cy3 + owner2.yr;
                        var hei2: Float;
                        hei2 = owner2.hei;
                        var var108: Float;
                        var108 = var106 - 0.020833333333333332 * owner2.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var112: Float;
                        var112 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var114: Float;
                        var114 = var112 - 0.020833333333333332 * e.hei;
                        var95 = var102 * var102 + (var108 - var114) * (var108 - var114);
                    }
                    var19 = Math.sqrt(var95);
                }
                var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                itemInf2 = this.itemInf;
                var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps = this.itemInf.props;
                var range2: Null<Float>;
                range2 = itemInfProps.range;
                var27 = var19 > cast(itemInfProps.range, Float);
            } else {
                var27 = true;
            }
            var var719: Bool;
            if (!var27) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var var36: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var36 = false;
                } else {
                    var var35: LevelMap;
                    if (owner3._level == null) {
                        var35 = null;
                    } else {
                        var35 = owner3._level.map;
                    }
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCy3: Int;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < var35.wid && eCy3 >= 0 && eCy3 < var35.hei) {
                        var wid2: Int;
                        wid2 = var35.wid;
                        var36 = var35.collisions[eCx3 + eCy3 * var35.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                }
                var var151: Bool;
                if (var36) {
                    var eCx4: Int;
                    eCx4 = e.cx;
                    var var141: Int;
                    var141 = e.cx - 1;
                    var eCy4: Int;
                    eCy4 = e.cy;
                    var151 = owner3.sightCheckCase(var141, e.cy, false, null) || owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = owner3.cx;
                    var cx5: Float;
                    cx5 = owner3.cx;
                    var xr3: Float;
                    xr3 = owner3.xr;
                    var var160: Int;
                    var160 = Std.int((cx5 + owner3.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner3.cy;
                    var cy5: Float;
                    cy5 = owner3.cy;
                    var yr3: Float;
                    yr3 = owner3.yr;
                    var var166: Float;
                    var166 = (cy5 + owner3.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner3.hei;
                    var var173: Int;
                    var173 = Std.int((var166 - owner3.hei * 0.5) / 24.0);
                    var eCx5: Int;
                    eCx5 = e.cx;
                    var eCx6: Float;
                    eCx6 = e.cx;
                    var eXr2: Float;
                    eXr2 = e.xr;
                    var var182: Int;
                    var182 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    var eCy5: Int;
                    eCy5 = e.cy;
                    var eCy6: Float;
                    eCy6 = e.cy;
                    var eYr2: Float;
                    eYr2 = e.yr;
                    var var188: Float;
                    var188 = (eCy6 + e.yr) * 24.0;
                    var eHei2: Float;
                    eHei2 = e.hei;
                    var var195: Int;
                    var195 = Std.int((var188 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var196: Int;
                        var196 = var160;
                        var var46: Int;
                        var46 = var173;
                        var var47: Int;
                        var47 = var182;
                        var var48: Int;
                        var48 = var195;
                        var var198: LevelMap;
                        if (owner3._level == null) {
                            var198 = null;
                        } else {
                            var198 = owner3._level.map;
                        }
                        var var39: LevelMap;
                        var var55: Bool;
                        if (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) {
                            var var217: Bool;
                            if (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) {
                                var wid3: Int;
                                wid3 = var198.wid;
                                var217 = var198.collisions[var160 + var173 * var198.wid] & 1 != 0;
                            } else {
                                var217 = true;
                            }
                            if (var217) {
                                var wid5: Int;
                                wid5 = var198.wid;
                                if (var198.collisions[var160 + var173 * var198.wid] & 4 == 0) {
                                    if (owner3._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = owner3._level.map;
                                    }
                                    if (var160 >= 0 && var160 < var39.wid && var173 >= 0 && var173 < var39.hei) {
                                        if (var39.collisions[var160 + var173 * var39.wid] & 8 != 0) {
                                            if (var160 < 0 || var160 >= var39.wid || var173 + 1 < 0 || var173 + 1 >= var39.hei || var39.collisions[var160 + (var173 + 1) * var39.wid] & 1 != 0) {
                                                var55 = var160 >= 0 && var160 < var39.wid && var173 - 1 >= 0 && var173 - 1 < var39.hei && var39.collisions[var160 + (var173 - 1) * var39.wid] & 512 != 0;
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
                                    var55 = true;
                                }
                            } else {
                                var55 = true;
                            }
                        } else {
                            if (owner3._level == null) {
                                var39 = null;
                            } else {
                                var39 = owner3._level.map;
                            }
                            if (var160 >= 0 && var160 < var39.wid && var173 >= 0 && var173 < var39.hei) {
                                if (var39.collisions[var160 + var173 * var39.wid] & 8 != 0) {
                                    if (var160 < 0 || var160 >= var39.wid || var173 + 1 < 0 || var173 + 1 >= var39.hei || var39.collisions[var160 + (var173 + 1) * var39.wid] & 1 != 0) {
                                        var55 = var160 >= 0 && var160 < var39.wid && var173 - 1 >= 0 && var173 - 1 < var39.hei && var39.collisions[var160 + (var173 - 1) * var39.wid] & 512 != 0;
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = false;
                                }
                            } else {
                                var55 = false;
                            }
                        }
                        var var57: Bool;
                        if (!var55) {
                            var var284: LevelMap;
                            if (owner3._level == null) {
                                var284 = null;
                            } else {
                                var284 = owner3._level.map;
                            }
                            var var286: Int;
                            var286 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var284.wid;
                            var var289: Int;
                            var289 = var160 + var173 * var284.wid;
                            if (var289 >= var284.fastSpots.length) {
                                var57 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var284.fastSpots;
                                var var58: SpotFlags;
                                var58 = var284.fastSpots[var289];
                                if (var58 != null) {
                                    var var296: Int;
                                    if (var286 > 31) {
                                        var296 = var58.high;
                                    } else {
                                        var296 = var58.low;
                                    }
                                    var57 = var296 & 1 << var286 != 0;
                                } else {
                                    var57 = false;
                                }
                            }
                        } else {
                            var57 = true;
                        }
                        var var412: Bool;
                        if (var57) {
                            var var302: LevelMap;
                            if (owner3._level == null) {
                                var302 = null;
                            } else {
                                var302 = owner3._level.map;
                            }
                            var var53: LevelMap;
                            var var59: Bool;
                            if (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) {
                                var var324: Bool;
                                if (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) {
                                    var wid7: Int;
                                    wid7 = var302.wid;
                                    var324 = var302.collisions[var182 + var195 * var302.wid] & 1 != 0;
                                } else {
                                    var324 = true;
                                }
                                if (var324) {
                                    var wid8: Int;
                                    wid8 = var302.wid;
                                    if (var302.collisions[var182 + var195 * var302.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            var53 = null;
                                        } else {
                                            var53 = owner3._level.map;
                                        }
                                        if (var182 >= 0 && var182 < var53.wid && var195 >= 0 && var195 < var53.hei) {
                                            if (var53.collisions[var182 + var195 * var53.wid] & 8 != 0) {
                                                if (var182 < 0 || var182 >= var53.wid || var195 + 1 < 0 || var195 + 1 >= var53.hei || var53.collisions[var182 + (var195 + 1) * var53.wid] & 1 != 0) {
                                                    var59 = var182 >= 0 && var182 < var53.wid && var195 - 1 >= 0 && var195 - 1 < var53.hei && var53.collisions[var182 + (var195 - 1) * var53.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (owner3._level == null) {
                                    var53 = null;
                                } else {
                                    var53 = owner3._level.map;
                                }
                                if (var182 >= 0 && var182 < var53.wid && var195 >= 0 && var195 < var53.hei) {
                                    if (var53.collisions[var182 + var195 * var53.wid] & 8 != 0) {
                                        if (var182 < 0 || var182 >= var53.wid || var195 + 1 < 0 || var195 + 1 >= var53.hei || var53.collisions[var182 + (var195 + 1) * var53.wid] & 1 != 0) {
                                            var59 = var182 >= 0 && var182 < var53.wid && var195 - 1 >= 0 && var195 - 1 < var53.hei && var53.collisions[var182 + (var195 - 1) * var53.wid] & 512 != 0;
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            var var60: Bool;
                            if (!var59) {
                                var var393: LevelMap;
                                if (owner3._level == null) {
                                    var393 = null;
                                } else {
                                    var393 = owner3._level.map;
                                }
                                var var395: Int;
                                var395 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var393.wid;
                                var var398: Int;
                                var398 = var182 + var195 * var393.wid;
                                if (var398 >= var393.fastSpots.length) {
                                    var60 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var393.fastSpots;
                                    var var403: SpotFlags;
                                    var403 = var393.fastSpots[var398];
                                    if (var403 != null) {
                                        var var407: Int;
                                        if (var395 > 31) {
                                            var407 = var403.high;
                                        } else {
                                            var407 = var403.low;
                                        }
                                        var60 = var407 & 1 << var395 != 0;
                                    } else {
                                        var60 = false;
                                    }
                                }
                            } else {
                                var60 = true;
                            }
                            var412 = !var60;
                        } else {
                            var412 = true;
                        }
                        if (var412) {
                            var151 = false;
                        } else {
                            var var415: Int;
                            var415 = var195 - var173;
                            var var416: Int;
                            var416 = var182 - var160;
                            var var418: Int;
                            var418 = (var415 < 0 ? -var415 : var415);
                            var var420: Int;
                            var420 = (var416 < 0 ? -var416 : var416);
                            var var421: Bool;
                            var421 = var418 > var420;
                            if (var418 > var420) {
                                var196 = var173;
                                var46 = var160;
                                var47 = var195;
                                var48 = var182;
                            }
                            if (var47 < var196) {
                                var var422: Int;
                                var422 = var196;
                                var196 = var47;
                                var47 = var422;
                                var var423: Int;
                                var423 = var46;
                                var46 = var48;
                                var48 = var423;
                            }
                            var var424: Int;
                            var424 = var47 - var196;
                            var var425: Int;
                            var425 = var48 - var46;
                            var var427: Int;
                            var427 = Math.floor((var48 - var46 < 0 ? -var425 : var425));
                            var var431: Int;
                            var431 = Math.floor(var424 / 2.0);
                            var var64: Int;
                            var64 = var46;
                            var var65: Int;
                            var65 = (var46 < var48 ? 1 : -1);
                            var var432: Bool;
                            var432 = true;
                            if (var421) {
                                var var67: Int;
                                var67 = var47 + 1;
                                for (var433 in var196...var67) {
                                    var var435: LevelMap;
                                    if (owner3._level == null) {
                                        var435 = null;
                                    } else {
                                        var435 = owner3._level.map;
                                    }
                                    var var468: LevelMap;
                                    var var73: Bool;
                                    if (var64 >= 0 && var64 < var435.wid && var433 >= 0 && var433 < var435.hei) {
                                        var var454: Bool;
                                        if (var64 >= 0 && var64 < var435.wid && var433 >= 0 && var433 < var435.hei) {
                                            var wid4: Int;
                                            wid4 = var435.wid;
                                            var454 = var435.collisions[var64 + var433 * var435.wid] & 1 != 0;
                                        } else {
                                            var454 = true;
                                        }
                                        if (var454) {
                                            var wid10: Int;
                                            wid10 = var435.wid;
                                            if (var435.collisions[var64 + var433 * var435.wid] & 4 == 0) {
                                                if (owner3._level == null) {
                                                    var468 = null;
                                                } else {
                                                    var468 = owner3._level.map;
                                                }
                                                if (var64 >= 0 && var64 < var468.wid && var433 >= 0 && var433 < var468.hei) {
                                                    if (var468.collisions[var64 + var433 * var468.wid] & 8 != 0) {
                                                        if (var64 < 0 || var64 >= var468.wid || var433 + 1 < 0 || var433 + 1 >= var468.hei || var468.collisions[var64 + (var433 + 1) * var468.wid] & 1 != 0) {
                                                            var73 = var64 >= 0 && var64 < var468.wid && var433 - 1 >= 0 && var433 - 1 < var468.hei && var468.collisions[var64 + (var433 - 1) * var468.wid] & 512 != 0;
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
                                                var73 = true;
                                            }
                                        } else {
                                            var73 = true;
                                        }
                                    } else {
                                        if (owner3._level == null) {
                                            var468 = null;
                                        } else {
                                            var468 = owner3._level.map;
                                        }
                                        if (var64 >= 0 && var64 < var468.wid && var433 >= 0 && var433 < var468.hei) {
                                            if (var468.collisions[var64 + var433 * var468.wid] & 8 != 0) {
                                                if (var64 < 0 || var64 >= var468.wid || var433 + 1 < 0 || var433 + 1 >= var468.hei || var468.collisions[var64 + (var433 + 1) * var468.wid] & 1 != 0) {
                                                    var73 = var64 >= 0 && var64 < var468.wid && var433 - 1 >= 0 && var433 - 1 < var468.hei && var468.collisions[var64 + (var433 - 1) * var468.wid] & 512 != 0;
                                                } else {
                                                    var73 = true;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = false;
                                        }
                                    }
                                    var var75: Bool;
                                    if (!var73) {
                                        var var522: LevelMap;
                                        if (owner3._level == null) {
                                            var522 = null;
                                        } else {
                                            var522 = owner3._level.map;
                                        }
                                        var var524: Int;
                                        var524 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var522.wid;
                                        var var527: Int;
                                        var527 = var64 + var433 * var522.wid;
                                        if (var527 >= var522.fastSpots.length) {
                                            var75 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var522.fastSpots;
                                            var var532: SpotFlags;
                                            var532 = var522.fastSpots[var527];
                                            if (var532 != null) {
                                                var var536: Int;
                                                if (var524 > 31) {
                                                    var536 = var532.high;
                                                } else {
                                                    var536 = var532.low;
                                                }
                                                var75 = var536 & 1 << var524 != 0;
                                            } else {
                                                var75 = false;
                                            }
                                        }
                                    } else {
                                        var75 = true;
                                    }
                                    if (!var75) {
                                        var432 = false;
                                        break;
                                    }
                                    var var542: Int;
                                    var542 = var431 - var427;
                                    var431 = var542;
                                    if (var542 < 0) {
                                        var64 += var65;
                                        var431 += var424;
                                    }
                                }
                            } else {
                                var var548: Int;
                                var548 = var47 + 1;
                                for (var549 in var196...var548) {
                                    var var551: LevelMap;
                                    if (owner3._level == null) {
                                        var551 = null;
                                    } else {
                                        var551 = owner3._level.map;
                                    }
                                    var var587: LevelMap;
                                    var var642: Bool;
                                    if (var549 >= 0 && var549 < var551.wid && var64 >= 0 && var64 < var551.hei) {
                                        var var573: Bool;
                                        if (var549 >= 0 && var549 < var551.wid && var64 >= 0 && var64 < var551.hei) {
                                            var wid12: Int;
                                            wid12 = var551.wid;
                                            var573 = var551.collisions[var549 + var64 * var551.wid] & 1 != 0;
                                        } else {
                                            var573 = true;
                                        }
                                        if (var573) {
                                            var wid13: Int;
                                            wid13 = var551.wid;
                                            if (var551.collisions[var549 + var64 * var551.wid] & 4 == 0) {
                                                if (owner3._level == null) {
                                                    var587 = null;
                                                } else {
                                                    var587 = owner3._level.map;
                                                }
                                                if (var549 >= 0 && var549 < var587.wid && var64 >= 0 && var64 < var587.hei) {
                                                    if (var587.collisions[var549 + var64 * var587.wid] & 8 != 0) {
                                                        if (var549 < 0 || var549 >= var587.wid || var64 + 1 < 0 || var64 + 1 >= var587.hei || var587.collisions[var549 + (var64 + 1) * var587.wid] & 1 != 0) {
                                                            var642 = var549 >= 0 && var549 < var587.wid && var64 - 1 >= 0 && var64 - 1 < var587.hei && var587.collisions[var549 + (var64 - 1) * var587.wid] & 512 != 0;
                                                        } else {
                                                            var642 = true;
                                                        }
                                                    } else {
                                                        var642 = false;
                                                    }
                                                } else {
                                                    var642 = false;
                                                }
                                            } else {
                                                var642 = true;
                                            }
                                        } else {
                                            var642 = true;
                                        }
                                    } else {
                                        if (owner3._level == null) {
                                            var587 = null;
                                        } else {
                                            var587 = owner3._level.map;
                                        }
                                        if (var549 >= 0 && var549 < var587.wid && var64 >= 0 && var64 < var587.hei) {
                                            if (var587.collisions[var549 + var64 * var587.wid] & 8 != 0) {
                                                if (var549 < 0 || var549 >= var587.wid || var64 + 1 < 0 || var64 + 1 >= var587.hei || var587.collisions[var549 + (var64 + 1) * var587.wid] & 1 != 0) {
                                                    var642 = var549 >= 0 && var549 < var587.wid && var64 - 1 >= 0 && var64 - 1 < var587.hei && var587.collisions[var549 + (var64 - 1) * var587.wid] & 512 != 0;
                                                } else {
                                                    var642 = true;
                                                }
                                            } else {
                                                var642 = false;
                                            }
                                        } else {
                                            var642 = false;
                                        }
                                    }
                                    var var652: Bool;
                                    if (!var642) {
                                        var var644: LevelMap;
                                        if (owner3._level == null) {
                                            var644 = null;
                                        } else {
                                            var644 = owner3._level.map;
                                        }
                                        var var646: Int;
                                        var646 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var644.wid;
                                        var var649: Int;
                                        var649 = var549 + var64 * var644.wid;
                                        if (var649 >= var644.fastSpots.length) {
                                            var652 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var644.fastSpots;
                                            var var655: SpotFlags;
                                            var655 = var644.fastSpots[var649];
                                            if (var655 != null) {
                                                var var659: Int;
                                                if (var646 > 31) {
                                                    var659 = var655.high;
                                                } else {
                                                    var659 = var655.low;
                                                }
                                                var652 = var659 & 1 << var646 != 0;
                                            } else {
                                                var652 = false;
                                            }
                                        }
                                    } else {
                                        var652 = true;
                                    }
                                    if (!var652) {
                                        var432 = false;
                                        break;
                                    }
                                    var var665: Int;
                                    var665 = var431 - var427;
                                    var431 = var665;
                                    if (var665 < 0) {
                                        var64 += var65;
                                        var431 += var424;
                                    }
                                }
                            }
                            var151 = var432;
                        }
                    } else {
                        var var669: Int;
                        var669 = var160;
                        var var670: Int;
                        var670 = var173;
                        var var671: Int;
                        var671 = var182;
                        var var672: Int;
                        var672 = var195;
                        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
                        isPositionEmptyWithoutOneWay2 = owner3.isPositionEmptyWithoutOneWay;
                        if (isPositionEmptyWithoutOneWay2(var160, var173) && isPositionEmptyWithoutOneWay2(var182, var195)) {
                            var var676: Int;
                            var676 = var195 - var173;
                            var var677: Int;
                            var677 = var182 - var160;
                            var var679: Int;
                            var679 = (var676 < 0 ? -var676 : var676);
                            var var681: Int;
                            var681 = (var677 < 0 ? -var677 : var677);
                            var var682: Bool;
                            var682 = var679 > var681;
                            if (var679 > var681) {
                                var669 = var173;
                                var670 = var160;
                                var671 = var195;
                                var672 = var182;
                            }
                            if (var671 < var669) {
                                var var683: Int;
                                var683 = var669;
                                var669 = var671;
                                var671 = var683;
                                var var684: Int;
                                var684 = var670;
                                var670 = var672;
                                var672 = var684;
                            }
                            var var685: Int;
                            var685 = var671 - var669;
                            var var686: Int;
                            var686 = var672 - var670;
                            var var690: Int;
                            var690 = Math.floor((var672 - var670 < 0 ? -var686 : var686));
                            var var694: Int;
                            var694 = Math.floor(var685 / 2.0);
                            var var695: Int;
                            var695 = var670;
                            var var696: Int;
                            var696 = (var670 < var672 ? 1 : -1);
                            var var697: Bool;
                            var697 = true;
                            if (var682) {
                                var var700: Int;
                                var700 = var671 + 1;
                                for (var701 in var669...var700) {
                                    if (!isPositionEmptyWithoutOneWay2(var695, var701)) {
                                        var697 = false;
                                        break;
                                    }
                                    var var704: Int;
                                    var704 = var694 - var690;
                                    var694 = var704;
                                    if (var704 < 0) {
                                        var695 += var696;
                                        var694 += var685;
                                    }
                                }
                            } else {
                                var var710: Int;
                                var710 = var671 + 1;
                                for (var711 in var669...var710) {
                                    if (!isPositionEmptyWithoutOneWay2(var711, var695)) {
                                        var697 = false;
                                        break;
                                    }
                                    var var714: Int;
                                    var714 = var694 - var690;
                                    var694 = var714;
                                    if (var714 < 0) {
                                        var695 += var696;
                                        var694 += var685;
                                    }
                                }
                            }
                            var151 = var697;
                        } else {
                            var151 = false;
                        }
                    }
                }
                var719 = !var151;
            } else {
                var719 = true;
            }
            if (!var719 && e._team != this.owner._team && e._targetable && e.canBeHit()) {
                possibleEntities.push(e);
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast possibleEntities : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var727 in 0...dhElementsCount) {
            var dhAll: Array<tool.DecisionHelper.DecisionElement>;
            dhAll = cast dh.all;
            if (!dh.all[var727].out) {
                var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                dhAll2 = cast dh.all;
                var var735: tool.DecisionHelper.DecisionElement;
                var735 = dh.all[var727];
                var score2: Float;
                score2 = var735.score;
                var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                dhAll3 = cast dh.all;
                var var82: tool.DecisionHelper.DecisionElement;
                var82 = dh.all[var727];
                var item3: Dynamic;
                item3 = var82.item;
                var item4: Entity;
                item4 = var82.item;
                var owner4: en.Hero;
                owner4 = this.owner;
                var var747: Float;
                if (item4 == null) {
                    var747 = 99999.0;
                } else {
                    var cx6: Int;
                    cx6 = owner4.cx;
                    var cx7: Float;
                    cx7 = owner4.cx;
                    var xr4: Float;
                    xr4 = owner4.xr;
                    var var753: Float;
                    var753 = (cx7 + owner4.xr) * 24.0;
                    var cy6: Int;
                    cy6 = owner4.cy;
                    var cy7: Float;
                    cy7 = owner4.cy;
                    var yr4: Float;
                    yr4 = owner4.yr;
                    var var759: Float;
                    var759 = (cy7 + owner4.yr) * 24.0;
                    var hei4: Float;
                    hei4 = owner4.hei;
                    var var763: Float;
                    var763 = var759 - owner4.hei * 0.5;
                    var cx8: Int;
                    cx8 = item4.cx;
                    var cx9: Float;
                    cx9 = item4.cx;
                    var xr5: Float;
                    xr5 = item4.xr;
                    var var769: Float;
                    var769 = (cx9 + item4.xr) * 24.0;
                    var cy8: Int;
                    cy8 = item4.cy;
                    var cy9: Float;
                    cy9 = item4.cy;
                    var yr5: Float;
                    yr5 = item4.yr;
                    var var775: Float;
                    var775 = (cy9 + item4.yr) * 24.0;
                    var hei5: Float;
                    hei5 = item4.hei;
                    var var778: Float;
                    var778 = item4.hei * 0.5;
                    var747 = Math.sqrt((var753 - var769) * (var753 - var769) + (var763 - (var775 - var778)) * (var763 - (var775 - var778)));
                }
                var735.score = score2 + -var747;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var791 in 0...dhElementsCount2) {
            var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
            dhAll4 = cast dh.all;
            if (!dh.all[var791].out) {
                var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                dhAll5 = cast dh.all;
                var var800: tool.DecisionHelper.DecisionElement;
                var800 = dh.all[var791];
                var score3: Float;
                score3 = var800.score;
                var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                dhAll6 = cast dh.all;
                var var806: tool.DecisionHelper.DecisionElement;
                var806 = dh.all[var791];
                var item5: Dynamic;
                item5 = var806.item;
                var item6: Entity;
                item6 = var806.item;
                var var812: Int;
                var812 = -1;
                var var813: Int;
                var813 = -1;
                for (var49 in this.hitEntities) {
                    var813++;
                    if (var49 == item6) {
                        var812 = var813;
                        break;
                    }
                }
                var800.score = score3 + (var812 >= 0 ? -1000.0 : 0.0);
            }
        }
        var i: Int = 0;
        while (i < count) {
            i++;
            var chosen: Entity = dh.getBest();
            chosenEnemies.push(chosen);
            var dhElementsCount3: Int = dh.elementsCount;
            for (var827 in 0...dhElementsCount3) {
                var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
                dhAll7 = cast dh.all;
                if (!dh.all[var827].out) {
                    var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll8 = cast dh.all;
                    var var836: tool.DecisionHelper.DecisionElement;
                    var836 = dh.all[var827];
                    var score4: Float;
                    score4 = var836.score;
                    var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll9 = cast dh.all;
                    var var842: tool.DecisionHelper.DecisionElement;
                    var842 = dh.all[var827];
                    var item7: Dynamic;
                    item7 = var842.item;
                    var836.score = score4 + (var842.item == chosen ? -2000.0 : 0.0);
                }
            }
        }
        return chosenEnemies;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.backpackWeaponHitSignal.remove(this.onHitFromBackpack);
    }
}
