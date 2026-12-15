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
        var var48: Float;
        var var52: Float;
        var var54: Int;
        var pf: Platform;
        var var61: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var35: Float = 0.15 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var38: Int = (var35 > 0.0 ? 1 : -1);
            var var46: Float = 0.5 + (owner2.dx + owner2.bdx + (var35 < 0.0 ? -var35 : var35)) * 5.0;
            if (owner2.get_pf() == null) {
                var48 = 0.0;
            } else {
                var52 = owner2.cx + owner2.xr;
                if (var38 == -1) {
                    var54 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var54 = pf.left + pf.wid - 1 + 1;
                }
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
        if (owner3._team == null) {
            e = null;
        } else {
            var var67: tool.Team = owner3._team;
            e = var67.opponentsIterator.reset(var67);
        }
        while (e.hasNext()) {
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
        var atk: tool.atk.AttackData;
        var n: Int;
        var atkBaseDmg: Dynamic;
        var var17: Float;
        var typeof2: Type.ValueType;
        var var37: String;
        var var26: Array<Float>;
        var var71: Float;
        var var30: Float;
        var var81: Float;
        var var93: Float;
        var var106: Float;
        var var124: Float;
        var var140: Float;
        var var148: Float;
        var i: Int;
        var owner2: en.Hero;
        var propsSpeed: Null<Float>;
        var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var distance2: Null<Float>;
        var b: en.bu.ShootingStar;
        var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var offsetX2: Null<Float>;
        var offsetX: Float;
        var var188: Float;
        var rndOffsetX: Float;
        var itemInfProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var offsetY2: Null<Float>;
        var offsetY: Float;
        var var196: Float;
        var rndOffsetY: Float;
        var itemInfProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var height2: Null<Float>;
        var hei: Float;
        var owner4: en.Hero;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var x: Float;
        var owner3: en.Hero;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var y: Float;
        var chosenEntities: Array<Entity> = this.pickEnemies(count);
        if (chosenEntities == null || chosenEntities.length == 0) {
            return;
        }
        for (e in chosenEntities) {
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(2);
            n = 1;
            if (this.item.hasAffix("DoubleBullets")) {
                n++;
                atkBaseDmg = atk.baseDmg;
                if (atkBaseDmg == null) {
                    var17 = 0.0;
                } else {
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
                                    if (atkBaseDmg == null) {
                                        var37 = null;
                                    } else {
                                        var37 = Std.string(atkBaseDmg);
                                    }
                                    var17 = cast(Std.parseInt("0x" + var37.substr(1, 999)), Int);
                                }
                            } else {
                                var26 = atkBaseDmg;
                                if (var26.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var71 = var26[0];
                                        if (null == null) {
                                            var30 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var81 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var81;
                                            var30 = 0.9 + ((Std.int(var81) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var93 = var71 * var30;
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
                                            var124 = var26[0];
                                            var17 = var124 + Math.random() * (var26[1] - var124);
                                        } else {
                                            var140 = var26[0];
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
            i = 0;
            while (i < n) {
                i++;
                owner2 = this.owner;
                propsSpeed = this.itemInf.props.speed;
                itemInfProps = this.itemInf.props;
                distance2 = itemInfProps.distance;
                b = new en.bu.ShootingStar(owner2, atk, e, propsSpeed, itemInfProps.distance);
                b.init();
                b.shootFromWeapon(this);
                itemInfProps2 = this.itemInf.props;
                offsetX2 = itemInfProps2.offsetX;
                offsetX = cast(itemInfProps2.offsetX, Float) * 24.0;
                var188 = Math.random() * (offsetX - -offsetX);
                rndOffsetX = -offsetX + var188;
                itemInfProps3 = this.itemInf.props;
                offsetY2 = itemInfProps3.offsetY;
                offsetY = cast(itemInfProps3.offsetY, Float) * 24.0;
                var196 = Math.random() * (offsetY - -offsetY);
                rndOffsetY = -offsetY + var196;
                itemInfProps4 = this.itemInf.props;
                height2 = itemInfProps4.height;
                hei = cast(itemInfProps4.height, Float) * 24.0;
                owner4 = this.owner;
                cx2 = owner4.cx;
                cx3 = owner4.cx;
                xr2 = owner4.xr;
                x = (cx3 + owner4.xr) * 24.0 + rndOffsetX;
                owner3 = this.owner;
                cy2 = owner3.cy;
                cy3 = owner3.cy;
                yr2 = owner3.yr;
                y = (cy3 + owner3.yr) * 24.0 - hei - rndOffsetY;
                b.initOrigin(x, y);
            }
        }
    }

    public function pickEnemies(count: Int): Array<Entity> {
        var owner2: en.Hero;
        var var19: Float;
        var var95: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var98: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var102: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var106: Float;
        var hei2: Float;
        var var108: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var112: Float;
        var eHei: Float;
        var var114: Float;
        var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var range2: Null<Float>;
        var var27: Bool;
        var owner3: en.Hero;
        var var36: Bool;
        var var35: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var eCx4: Int;
        var var141: Int;
        var eCy4: Int;
        var var151: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var160: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var166: Float;
        var hei3: Float;
        var var173: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var182: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var188: Float;
        var eHei2: Float;
        var var195: Int;
        var var196: Int;
        var var46: Int;
        var var47: Int;
        var var48: Int;
        var var198: LevelMap;
        var wid3: Int;
        var var217: Bool;
        var wid5: Int;
        var var39: LevelMap;
        var var55: Bool;
        var var284: LevelMap;
        var var286: Int;
        var wid6: Int;
        var var289: Int;
        var var57: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var58: SpotFlags;
        var var296: Int;
        var var302: LevelMap;
        var wid7: Int;
        var var324: Bool;
        var wid8: Int;
        var var53: LevelMap;
        var var59: Bool;
        var var393: LevelMap;
        var var395: Int;
        var wid9: Int;
        var var398: Int;
        var var60: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var403: SpotFlags;
        var var407: Int;
        var var412: Bool;
        var var415: Int;
        var var416: Int;
        var var418: Int;
        var var420: Int;
        var var421: Bool;
        var var422: Int;
        var var423: Int;
        var var424: Int;
        var var425: Int;
        var var427: Int;
        var var431: Int;
        var var64: Int;
        var var65: Int;
        var var432: Bool;
        var var67: Int;
        var var435: LevelMap;
        var wid4: Int;
        var var454: Bool;
        var wid10: Int;
        var var468: LevelMap;
        var var73: Bool;
        var var522: LevelMap;
        var var524: Int;
        var wid11: Int;
        var var527: Int;
        var var75: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var532: SpotFlags;
        var var536: Int;
        var var542: Int;
        var var548: Int;
        var var551: LevelMap;
        var wid12: Int;
        var var573: Bool;
        var wid13: Int;
        var var587: LevelMap;
        var var642: Bool;
        var var644: LevelMap;
        var var646: Int;
        var wid14: Int;
        var var649: Int;
        var var652: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var655: SpotFlags;
        var var659: Int;
        var var665: Int;
        var var669: Int;
        var var670: Int;
        var var671: Int;
        var var672: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var676: Int;
        var var677: Int;
        var var679: Int;
        var var681: Int;
        var var682: Bool;
        var var683: Int;
        var var684: Int;
        var var685: Int;
        var var686: Int;
        var var690: Int;
        var var694: Int;
        var var695: Int;
        var var696: Int;
        var var697: Bool;
        var var700: Int;
        var var704: Int;
        var var710: Int;
        var var714: Int;
        var var719: Bool;
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var735: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var var82: tool.DecisionHelper.DecisionElement;
        var item3: Dynamic;
        var item4: Entity;
        var owner4: en.Hero;
        var var747: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var753: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var759: Float;
        var hei4: Float;
        var var763: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var769: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var775: Float;
        var hei5: Float;
        var var778: Float;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var800: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var var806: tool.DecisionHelper.DecisionElement;
        var item5: Dynamic;
        var item6: Entity;
        var var812: Int;
        var var813: Int;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var836: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var842: tool.DecisionHelper.DecisionElement;
        var item7: Dynamic;
        var chosenEnemies: Array<Entity> = ([] : Array<Entity>);
        var possibleEntities: Array<Entity> = ([] : Array<Entity>);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e.life > 0 && e.canBeDetected() && e._targetable) {
                owner2 = this.owner;
                if (e == null) {
                    var19 = 99999.0;
                } else {
                    if (e == null) {
                        var95 = 99999.0;
                    } else {
                        cx3 = owner2.cx;
                        cx2 = owner2.cx;
                        xr2 = owner2.xr;
                        var98 = cx2 + owner2.xr;
                        eCx = e.cx;
                        eCx2 = e.cx;
                        eXr = e.xr;
                        var102 = var98 - (eCx2 + e.xr);
                        cy2 = owner2.cy;
                        cy3 = owner2.cy;
                        yr2 = owner2.yr;
                        var106 = cy3 + owner2.yr;
                        hei2 = owner2.hei;
                        var108 = var106 - 0.020833333333333332 * owner2.hei;
                        eCy = e.cy;
                        eCy2 = e.cy;
                        eYr = e.yr;
                        var112 = eCy2 + e.yr;
                        eHei = e.hei;
                        var114 = var112 - 0.020833333333333332 * e.hei;
                        var95 = var102 * var102 + (var108 - var114) * (var108 - var114);
                    }
                    var19 = Math.sqrt(var95);
                }
                itemInf2 = this.itemInf;
                itemInfProps = this.itemInf.props;
                range2 = itemInfProps.range;
                var27 = var19 > cast(itemInfProps.range, Float);
            } else {
                var27 = true;
            }
            if (!var27) {
                owner3 = this.owner;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var36 = false;
                } else {
                    if (owner3._level == null) {
                        var35 = null;
                    } else {
                        var35 = owner3._level.map;
                    }
                    eCx3 = e.cx;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < var35.wid && eCy3 >= 0 && eCy3 < var35.hei) {
                        wid2 = var35.wid;
                        var36 = var35.collisions[eCx3 + eCy3 * var35.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                }
                if (var36) {
                    eCx4 = e.cx;
                    var141 = e.cx - 1;
                    eCy4 = e.cy;
                    var151 = owner3.sightCheckCase(var141, e.cy, false, null) || owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    cx4 = owner3.cx;
                    cx5 = owner3.cx;
                    xr3 = owner3.xr;
                    var160 = Std.int((cx5 + owner3.xr) * 24.0 / 24.0);
                    cy4 = owner3.cy;
                    cy5 = owner3.cy;
                    yr3 = owner3.yr;
                    var166 = (cy5 + owner3.yr) * 24.0;
                    hei3 = owner3.hei;
                    var173 = Std.int((var166 - owner3.hei * 0.5) / 24.0);
                    eCx5 = e.cx;
                    eCx6 = e.cx;
                    eXr2 = e.xr;
                    var182 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    eCy5 = e.cy;
                    eCy6 = e.cy;
                    eYr2 = e.yr;
                    var188 = (eCy6 + e.yr) * 24.0;
                    eHei2 = e.hei;
                    var195 = Std.int((var188 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var196 = var160;
                        var46 = var173;
                        var47 = var182;
                        var48 = var195;
                        if (owner3._level == null) {
                            var198 = null;
                        } else {
                            var198 = owner3._level.map;
                        }
                        if (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) {
                            if (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) {
                                wid3 = var198.wid;
                                var217 = var198.collisions[var160 + var173 * var198.wid] & 1 != 0;
                            } else {
                                var217 = true;
                            }
                            if (var217) {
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
                        if (!var55) {
                            if (owner3._level == null) {
                                var284 = null;
                            } else {
                                var284 = owner3._level.map;
                            }
                            var286 = cast(null, Int);
                            wid6 = var284.wid;
                            var289 = var160 + var173 * var284.wid;
                            if (var289 >= var284.fastSpots.length) {
                                var57 = false;
                            } else {
                                fastSpots2 = cast var284.fastSpots;
                                var58 = var284.fastSpots[var289];
                                if (var58 != null) {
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
                        if (var57) {
                            if (owner3._level == null) {
                                var302 = null;
                            } else {
                                var302 = owner3._level.map;
                            }
                            if (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) {
                                if (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) {
                                    wid7 = var302.wid;
                                    var324 = var302.collisions[var182 + var195 * var302.wid] & 1 != 0;
                                } else {
                                    var324 = true;
                                }
                                if (var324) {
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
                            if (!var59) {
                                if (owner3._level == null) {
                                    var393 = null;
                                } else {
                                    var393 = owner3._level.map;
                                }
                                var395 = cast(null, Int);
                                wid9 = var393.wid;
                                var398 = var182 + var195 * var393.wid;
                                if (var398 >= var393.fastSpots.length) {
                                    var60 = false;
                                } else {
                                    fastSpots3 = cast var393.fastSpots;
                                    var403 = var393.fastSpots[var398];
                                    if (var403 != null) {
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
                            var415 = var195 - var173;
                            var416 = var182 - var160;
                            var418 = (var415 < 0 ? -var415 : var415);
                            var420 = (var416 < 0 ? -var416 : var416);
                            var421 = var418 > var420;
                            if (var418 > var420) {
                                var196 = var173;
                                var46 = var160;
                                var47 = var195;
                                var48 = var182;
                            }
                            if (var47 < var196) {
                                var422 = var196;
                                var196 = var47;
                                var47 = var422;
                                var423 = var46;
                                var46 = var48;
                                var48 = var423;
                            }
                            var424 = var47 - var196;
                            var425 = var48 - var46;
                            var427 = Math.floor((var48 - var46 < 0 ? -var425 : var425));
                            var431 = Math.floor(var424 / 2.0);
                            var64 = var46;
                            var65 = (var46 < var48 ? 1 : -1);
                            var432 = true;
                            if (var421) {
                                var67 = var47 + 1;
                                for (var433 in var196...var67) {
                                    if (owner3._level == null) {
                                        var435 = null;
                                    } else {
                                        var435 = owner3._level.map;
                                    }
                                    if (var64 >= 0 && var64 < var435.wid && var433 >= 0 && var433 < var435.hei) {
                                        if (var64 >= 0 && var64 < var435.wid && var433 >= 0 && var433 < var435.hei) {
                                            wid4 = var435.wid;
                                            var454 = var435.collisions[var64 + var433 * var435.wid] & 1 != 0;
                                        } else {
                                            var454 = true;
                                        }
                                        if (var454) {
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
                                    if (!var73) {
                                        if (owner3._level == null) {
                                            var522 = null;
                                        } else {
                                            var522 = owner3._level.map;
                                        }
                                        var524 = cast(null, Int);
                                        wid11 = var522.wid;
                                        var527 = var64 + var433 * var522.wid;
                                        if (var527 >= var522.fastSpots.length) {
                                            var75 = false;
                                        } else {
                                            fastSpots4 = cast var522.fastSpots;
                                            var532 = var522.fastSpots[var527];
                                            if (var532 != null) {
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
                                    var542 = var431 - var427;
                                    var431 = var542;
                                    if (var542 < 0) {
                                        var64 += var65;
                                        var431 += var424;
                                    }
                                }
                            } else {
                                var548 = var47 + 1;
                                for (var549 in var196...var548) {
                                    if (owner3._level == null) {
                                        var551 = null;
                                    } else {
                                        var551 = owner3._level.map;
                                    }
                                    if (var549 >= 0 && var549 < var551.wid && var64 >= 0 && var64 < var551.hei) {
                                        if (var549 >= 0 && var549 < var551.wid && var64 >= 0 && var64 < var551.hei) {
                                            wid12 = var551.wid;
                                            var573 = var551.collisions[var549 + var64 * var551.wid] & 1 != 0;
                                        } else {
                                            var573 = true;
                                        }
                                        if (var573) {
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
                                    if (!var642) {
                                        if (owner3._level == null) {
                                            var644 = null;
                                        } else {
                                            var644 = owner3._level.map;
                                        }
                                        var646 = cast(null, Int);
                                        wid14 = var644.wid;
                                        var649 = var549 + var64 * var644.wid;
                                        if (var649 >= var644.fastSpots.length) {
                                            var652 = false;
                                        } else {
                                            fastSpots5 = cast var644.fastSpots;
                                            var655 = var644.fastSpots[var649];
                                            if (var655 != null) {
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
                        var669 = var160;
                        var670 = var173;
                        var671 = var182;
                        var672 = var195;
                        isPositionEmptyWithoutOneWay2 = owner3.isPositionEmptyWithoutOneWay;
                        if (isPositionEmptyWithoutOneWay2(var160, var173) && isPositionEmptyWithoutOneWay2(var182, var195)) {
                            var676 = var195 - var173;
                            var677 = var182 - var160;
                            var679 = (var676 < 0 ? -var676 : var676);
                            var681 = (var677 < 0 ? -var677 : var677);
                            var682 = var679 > var681;
                            if (var679 > var681) {
                                var669 = var173;
                                var670 = var160;
                                var671 = var195;
                                var672 = var182;
                            }
                            if (var671 < var669) {
                                var683 = var669;
                                var669 = var671;
                                var671 = var683;
                                var684 = var670;
                                var670 = var672;
                                var672 = var684;
                            }
                            var685 = var671 - var669;
                            var686 = var672 - var670;
                            var690 = Math.floor((var672 - var670 < 0 ? -var686 : var686));
                            var694 = Math.floor(var685 / 2.0);
                            var695 = var670;
                            var696 = (var670 < var672 ? 1 : -1);
                            var697 = true;
                            if (var682) {
                                var700 = var671 + 1;
                                for (var701 in var669...var700) {
                                    if (!isPositionEmptyWithoutOneWay2(var695, var701)) {
                                        var697 = false;
                                        break;
                                    }
                                    var704 = var694 - var690;
                                    var694 = var704;
                                    if (var704 < 0) {
                                        var695 += var696;
                                        var694 += var685;
                                    }
                                }
                            } else {
                                var710 = var671 + 1;
                                for (var711 in var669...var710) {
                                    if (!isPositionEmptyWithoutOneWay2(var711, var695)) {
                                        var697 = false;
                                        break;
                                    }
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
            dhAll = cast dh.all;
            if (!dh.all[var727].out) {
                dhAll2 = cast dh.all;
                var735 = dh.all[var727];
                score2 = var735.score;
                dhAll3 = cast dh.all;
                var82 = dh.all[var727];
                item3 = var82.item;
                item4 = var82.item;
                owner4 = this.owner;
                if (item4 == null) {
                    var747 = 99999.0;
                } else {
                    cx6 = owner4.cx;
                    cx7 = owner4.cx;
                    xr4 = owner4.xr;
                    var753 = (cx7 + owner4.xr) * 24.0;
                    cy6 = owner4.cy;
                    cy7 = owner4.cy;
                    yr4 = owner4.yr;
                    var759 = (cy7 + owner4.yr) * 24.0;
                    hei4 = owner4.hei;
                    var763 = var759 - owner4.hei * 0.5;
                    cx8 = item4.cx;
                    cx9 = item4.cx;
                    xr5 = item4.xr;
                    var769 = (cx9 + item4.xr) * 24.0;
                    cy8 = item4.cy;
                    cy9 = item4.cy;
                    yr5 = item4.yr;
                    var775 = (cy9 + item4.yr) * 24.0;
                    hei5 = item4.hei;
                    var778 = item4.hei * 0.5;
                    var747 = Math.sqrt((var753 - var769) * (var753 - var769) + (var763 - (var775 - var778)) * (var763 - (var775 - var778)));
                }
                var735.score = score2 + -var747;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var791 in 0...dhElementsCount2) {
            dhAll4 = cast dh.all;
            if (!dh.all[var791].out) {
                dhAll5 = cast dh.all;
                var800 = dh.all[var791];
                score3 = var800.score;
                dhAll6 = cast dh.all;
                var806 = dh.all[var791];
                item5 = var806.item;
                item6 = var806.item;
                var812 = -1;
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
                dhAll7 = cast dh.all;
                if (!dh.all[var827].out) {
                    dhAll8 = cast dh.all;
                    var836 = dh.all[var827];
                    score4 = var836.score;
                    dhAll9 = cast dh.all;
                    var842 = dh.all[var827];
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
