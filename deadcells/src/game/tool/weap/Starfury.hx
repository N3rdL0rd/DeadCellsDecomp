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
                (cast owner2 : Entity).bump(var35, 0.0, true);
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
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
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
                                    if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                        var var71: Float;
                                        var71 = var26[0];
                                        var var30: Float;
                                        if (rangeRng == null) {
                                            var30 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var81: Float;
                                            var81 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = var81;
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
                                    if (rangeDeterministic) {
                                        var17 = (var26[0] + var26[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var var124: Float;
                                            var124 = var26[0];
                                            var rangeUpper: Float = var26[1];
                                            var17 = var124 + Math.random() * (rangeUpper - var124);
                                        } else {
                                            var var140: Float;
                                            var140 = var26[0];
                                            var var148: Float;
                                            var148 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = var148;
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
        var omitted: Null<Int> = null;
        var self = this;
        var chosenEnemies: Array<Entity> = ([] : Array<Entity>);
        var possibleEntities: Array<Entity> = ([] : Array<Entity>);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var27: Bool;
            if (e.life > 0 && e.canBeDetected() && e._targetable) {
                var owner2: en.Hero = this.owner;
                var var19: Float;
                if (e == null) {
                    var19 = 99999.0;
                } else {
                    var var95: Float;
                    if (e == null) {
                        var95 = 99999.0;
                    } else {
                        var cx2: Float = owner2.cx;
                        var var98: Float = cx2 + owner2.xr;
                        var eCx2: Float = e.cx;
                        var var102: Float = var98 - (eCx2 + e.xr);
                        var cy3: Float = owner2.cy;
                        var var106: Float = cy3 + owner2.yr;
                        var var108: Float = var106 - 0.020833333333333332 * owner2.hei;
                        var eCy2: Float = e.cy;
                        var var112: Float = eCy2 + e.yr;
                        var var114: Float = var112 - 0.020833333333333332 * e.hei;
                        var95 = var102 * var102 + (var108 - var114) * (var108 - var114);
                    }
                    var19 = Math.sqrt(var95);
                }
                var27 = var19 > cast(this.itemInf.props.range, Float);
            } else {
                var27 = true;
            }
            var var719: Bool;
            if (!var27) {
                var owner3: en.Hero = this.owner;
                var var36: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var36 = false;
                } else {
                    var var35: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var eCx3: Int = e.cx;
                    var eCy3: Int = e.cy;
                    if (eCx3 >= 0 && eCx3 < var35.wid && eCy3 >= 0 && eCy3 < var35.hei) {
                        var36 = var35.collisions[eCx3 + eCy3 * var35.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                }
                var var151: Bool;
                if (var36) {
                    var var141: Int = e.cx - 1;
                    var151 = owner3.sightCheckCase(var141, e.cy, (null : Null<Int>)) || owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx5: Float = owner3.cx;
                    var var160: Int = Std.int((cx5 + owner3.xr) * 24.0 / 24.0);
                    var cy5: Float = owner3.cy;
                    var var166: Float = (cy5 + owner3.yr) * 24.0;
                    var var173: Int = Std.int((var166 - owner3.hei * 0.5) / 24.0);
                    var eCx6: Float = e.cx;
                    var var182: Int = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    var eCy6: Float = e.cy;
                    var var188: Float = (eCy6 + e.yr) * 24.0;
                    var var195: Int = Std.int((var188 - e.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var var196: Int = var160;
                        var var46: Int = var173;
                        var var47: Int = var182;
                        var var48: Int = var195;
                        var var198: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var var39: LevelMap;
                        var var55: Bool;
                        if (!(var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei) || (var160 >= 0 && var160 < var198.wid && var173 >= 0 && var173 < var198.hei ? var198.collisions[var160 + var173 * var198.wid] & 1 != 0 : true) && var198.collisions[var160 + var173 * var198.wid] & 4 == 0) {
                            if (owner3._level == null) {
                                var39 = null;
                            } else {
                                var39 = owner3._level.map;
                            }
                            if (var160 >= 0 && var160 < var39.wid && var173 >= 0 && var173 < var39.hei) {
                                if (var39.collisions[var160 + var173 * var39.wid] & 8 != 0) {
                                    if (var39.hasColl(var160, var173 + 1)) {
                                        var rtIndex = var173 - 1;
                                        var55 = var160 >= 0 && var160 < var39.wid && rtIndex >= 0 && rtIndex < var39.hei && var39.collisions[var160 + (rtIndex) * var39.wid] & 512 != 0;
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
                        var var57: Bool;
                        if (!var55) {
                            var var284: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var var286: Int = cast(null, Int);
                            var var289: Int = var160 + var173 * var284.wid;
                            if (var289 >= var284.fastSpots.length) {
                                var57 = false;
                            } else {
                                var var58: SpotFlags = var284.fastSpots[var289];
                                if (var58 != null && (var286 > 31 ? var58.high : var58.low) & 1 << var286 != 0) { var57 = true; } else { var57 = false; }
                            }
                        } else {
                            var57 = true;
                        }
                        var var412: Bool;
                        if (var57) {
                            var var302: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var var53: LevelMap;
                            var var59: Bool;
                            if (!(var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei) || (var182 >= 0 && var182 < var302.wid && var195 >= 0 && var195 < var302.hei ? var302.collisions[var182 + var195 * var302.wid] & 1 != 0 : true) && var302.collisions[var182 + var195 * var302.wid] & 4 == 0) {
                                if (owner3._level == null) {
                                    var53 = null;
                                } else {
                                    var53 = owner3._level.map;
                                }
                                if (var182 >= 0 && var182 < var53.wid && var195 >= 0 && var195 < var53.hei) {
                                    if (var53.collisions[var182 + var195 * var53.wid] & 8 != 0) {
                                        if (var53.hasColl(var182, var195 + 1)) {
                                            var rtIndex = var195 - 1;
                                            var59 = var182 >= 0 && var182 < var53.wid && rtIndex >= 0 && rtIndex < var53.hei && var53.collisions[var182 + (rtIndex) * var53.wid] & 512 != 0;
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
                            var var60: Bool;
                            if (!var59) {
                                var var393: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                var var395: Int = cast(null, Int);
                                var var398: Int = var182 + var195 * var393.wid;
                                if (var398 >= var393.fastSpots.length) {
                                    var60 = false;
                                } else {
                                    var var403: SpotFlags = var393.fastSpots[var398];
                                    if (var403 != null && (var395 > 31 ? var403.high : var403.low) & 1 << var395 != 0) { var60 = true; } else { var60 = false; }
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
                            var var415: Int = var195 - var173;
                            var var416: Int = var182 - var160;
                            var var418: Int = (var415 < 0 ? -var415 : var415);
                            var var420: Int = (var416 < 0 ? -var416 : var416);
                            var var421: Bool = var418 > var420;
                            if (var421) {
                                var196 = var173;
                                var46 = var160;
                                var47 = var195;
                                var48 = var182;
                            }
                            if (var47 < var196) {
                                var var422: Int = var196;
                                var196 = var47;
                                var47 = var422;
                                var var423: Int = var46;
                                var46 = var48;
                                var48 = var423;
                            }
                            var var424: Int = var47 - var196;
                            var var425: Int = var48 - var46;
                            var var427T: Int = (var425 < 0 ? -var425 : var425);
                            var var427: Int = Math.floor(var427T);
                            var var431: Int = Math.floor(var424 / 2.0);
                            var var64: Int = var46;
                            var var65: Int = (var46 < var48 ? 1 : -1);
                            var var432: Bool = true;
                            if (var421) {
                                for (var433 in var196...var47 + 1) {
                                    var var435: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                    var var468: LevelMap;
                                    var var73: Bool;
                                    if (!(var64 >= 0 && var64 < var435.wid && var433 >= 0 && var433 < var435.hei) || (var64 >= 0 && var64 < var435.wid && var433 >= 0 && var433 < var435.hei ? var435.collisions[var64 + var433 * var435.wid] & 1 != 0 : true) && var435.collisions[var64 + var433 * var435.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            var468 = null;
                                        } else {
                                            var468 = owner3._level.map;
                                        }
                                        if (var64 >= 0 && var64 < var468.wid && var433 >= 0 && var433 < var468.hei) {
                                            if (var468.collisions[var64 + var433 * var468.wid] & 8 != 0) {
                                                if (var468.hasColl(var64, var433 + 1)) {
                                                    var rtIndex = var433 - 1;
                                                    var73 = var64 >= 0 && var64 < var468.wid && rtIndex >= 0 && rtIndex < var468.hei && var468.collisions[var64 + (rtIndex) * var468.wid] & 512 != 0;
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
                                    var var75: Bool;
                                    if (!var73) {
                                        var var522: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                        var var524: Int = cast(null, Int);
                                        var var527: Int = var64 + var433 * var522.wid;
                                        if (var527 >= var522.fastSpots.length) {
                                            var75 = false;
                                        } else {
                                            var var532: SpotFlags = var522.fastSpots[var527];
                                            if (var532 != null && (var524 > 31 ? var532.high : var532.low) & 1 << var524 != 0) { var75 = true; } else { var75 = false; }
                                        }
                                    } else {
                                        var75 = true;
                                    }
                                    if (!var75) {
                                        var432 = false;
                                        break;
                                    }
                                    var var542: Int = var431 - var427;
                                    var431 = var542;
                                    if (var542 < 0) {
                                        var64 += var65;
                                        var431 += var424;
                                    }
                                }
                            } else {
                                for (var549 in var196...var47 + 1) {
                                    var var551: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                    var var587: LevelMap;
                                    var var642: Bool;
                                    if (!(var549 >= 0 && var549 < var551.wid && var64 >= 0 && var64 < var551.hei) || (var549 >= 0 && var549 < var551.wid && var64 >= 0 && var64 < var551.hei ? var551.collisions[var549 + var64 * var551.wid] & 1 != 0 : true) && var551.collisions[var549 + var64 * var551.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            var587 = null;
                                        } else {
                                            var587 = owner3._level.map;
                                        }
                                        if (var549 >= 0 && var549 < var587.wid && var64 >= 0 && var64 < var587.hei) {
                                            if (var587.collisions[var549 + var64 * var587.wid] & 8 != 0) {
                                                if (var587.hasColl(var549, var64 + 1)) {
                                                    var rtIndex = var64 - 1;
                                                    var642 = var549 >= 0 && var549 < var587.wid && rtIndex >= 0 && rtIndex < var587.hei && var587.collisions[var549 + (rtIndex) * var587.wid] & 512 != 0;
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
                                    var var652: Bool;
                                    if (!var642) {
                                        var var644: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                        var var646: Int = cast(null, Int);
                                        var var649: Int = var549 + var64 * var644.wid;
                                        if (var649 >= var644.fastSpots.length) {
                                            var652 = false;
                                        } else {
                                            var var655: SpotFlags = var644.fastSpots[var649];
                                            if (var655 != null && (var646 > 31 ? var655.high : var655.low) & 1 << var646 != 0) { var652 = true; } else { var652 = false; }
                                        }
                                    } else {
                                        var652 = true;
                                    }
                                    if (!var652) {
                                        var432 = false;
                                        break;
                                    }
                                    var var665: Int = var431 - var427;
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
                        var var669: Int = var160;
                        var var670: Int = var173;
                        var var671: Int = var182;
                        var var672: Int = var195;
                        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = owner3.isPositionEmptyWithoutOneWay;
                        if (!(isPositionEmptyWithoutOneWay2(var160, var173) && isPositionEmptyWithoutOneWay2(var182, var195))) {
                            var151 = false;
                        } else {
                            var var676: Int = var195 - var173;
                            var var677: Int = var182 - var160;
                            var var679: Int = (var676 < 0 ? -var676 : var676);
                            var var681: Int = (var677 < 0 ? -var677 : var677);
                            var var682: Bool = var679 > var681;
                            if (var682) {
                                var669 = var173;
                                var670 = var160;
                                var671 = var195;
                                var672 = var182;
                            }
                            if (var671 < var669) {
                                var var683: Int = var669;
                                var669 = var671;
                                var671 = var683;
                                var var684: Int = var670;
                                var670 = var672;
                                var672 = var684;
                            }
                            var var685: Int = var671 - var669;
                            var var686: Int = var672 - var670;
                            var var690T: Int = (var686 < 0 ? -var686 : var686);
                            var var690: Int = Math.floor(var690T);
                            var var694: Int = Math.floor(var685 / 2.0);
                            var var695: Int = var670;
                            var var696: Int = (var670 < var672 ? 1 : -1);
                            var var697: Bool = true;
                            if (var682) {
                                for (var701 in var669...var671 + 1) {
                                    if (!isPositionEmptyWithoutOneWay2(var695, var701)) {
                                        var697 = false;
                                        break;
                                    }
                                    var var704: Int = var694 - var690;
                                    var694 = var704;
                                    if (var704 < 0) {
                                        var695 += var696;
                                        var694 += var685;
                                    }
                                }
                            } else {
                                for (var711 in var669...var671 + 1) {
                                    if (!isPositionEmptyWithoutOneWay2(var711, var695)) {
                                        var697 = false;
                                        break;
                                    }
                                    var var714: Int = var694 - var690;
                                    var694 = var714;
                                    if (var714 < 0) {
                                        var695 += var696;
                                        var694 += var685;
                                    }
                                }
                            }
                            var151 = var697;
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
        var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast possibleEntities : Array<Entity>));
        dh.score(function(element1) {
            var owner4: en.Hero = self.owner;
            var var747: Float;
            if (element1 == null) {
                var747 = 99999.0;
            } else {
                var cx7: Float = owner4.cx;
                var var753: Float = (cx7 + owner4.xr) * 24.0;
                var cy7: Float = owner4.cy;
                var var759: Float = (cy7 + owner4.yr) * 24.0;
                var var763: Float = var759 - owner4.hei * 0.5;
                var cx9: Float = element1.cx;
                var var769: Float = (cx9 + element1.xr) * 24.0;
                var cy9: Float = element1.cy;
                var var775: Float = (cy9 + element1.yr) * 24.0;
                var var778: Float = element1.hei * 0.5;
                var747 = Math.sqrt((var753 - var769) * (var753 - var769) + (var763 - (var775 - var778)) * (var763 - (var775 - var778)));
            }
            return -var747;
        });
        for (var791 in 0...dh.elementsCount) {
            if (!dh.all[var791].out) {
                var var800: tool.DecisionHelper.DecisionElement<Entity> = dh.all[var791];
                var score3: Float = var800.score;
                var var806: tool.DecisionHelper.DecisionElement<Entity> = dh.all[var791];
                var item6: Entity = var806.item;
                var var812: Int = -1;
                var var813: Int = -1;
                for (var49 in self.hitEntities) {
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
            dh.score(function(element2) return element2 == chosen ? -2000.0 : 0.0);
        }
        return chosenEnemies;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.backpackWeaponHitSignal.remove(this.onHitFromBackpack);
    }
}
