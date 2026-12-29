// This file has been completely decompiled.
package tool.weap.dual;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
class CombinedTickScythe extends tool.Cooldown.Weapon {
    public var rightS: tool.weap.dual.TickScytheRight;
    public var leftS: tool.weap.dual.TickScytheLeft;
    public var combo: Int;
    public var lastWeap: tool.Cooldown.Weapon;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.combo = 0;
        super(o, i);
        this.rightS = new tool.weap.dual.TickScytheRight(o, this.item.clone(true, "TickScytheRight"));
        this.leftS = new tool.weap.dual.TickScytheLeft(o, this.item.clone(true, "TickScytheLeft"));
        this.rightS.share = this.leftS.share = false;
    }

    public override function onExecute(): Bool {
        var var1: tool.Cooldown.Weapon = ((this.combo : Int) % 2 != 0 ? this.rightS : this.leftS);
        this.lastWeap = var1;
        var var19: Int = (this.combo : Int) % 3;
        this.lastWeap.set_cycle((var19 < 0 ? 0 : (var19 > 1 ? 1 : var19)));
        if (this.owner.weaponsManager.canUseWeapon(this.lastWeap, this.owner, this.item.posID, (null : Null<Int>)) && this.lastWeap.tryToUse()) {
            var speed: Float = this.owner.weaponsManager.getWeaponAttackSpeed(this.lastWeap);
            this.owner.weaponsManager.onWeaponUse(this.lastWeap, this.item.posID);
            this.lastWeap.prepare(speed);
            if (this.combo == 3) {
                this.combo = 0;
            } else {
                this.combo++;
            }
        }
        return super.onExecute();
    }

    public override function setWeaponGlow(): Void {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
        colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: (this.lastWeap.get_curSkillInf().glowColor == null ? 16777215 : cast(this.lastWeap.get_curSkillInf().glowColor, Int)) });
        this.owner.setGlowDatas(colorsData, null);
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        if (this.lastWeap != null) {
            return this.lastWeap.tryToCancel(byWeapon);
        }
        return super.tryToCancel(byWeapon);
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.combo = 0;
    }

    public override function cancelChain(): Void {
        super.cancelChain();
        super.interrupt();
        this.combo = 0;
    }

    public override function fixedUpdate(): Void {
        var chargeF2: Float = super.get_curSkill().chargeF;
        if (!(0.0 < chargeF2) && this.combo > 0 && !super.hasCycleLossCD()) {
            this.cancelChain();
        }
        super.fixedUpdate();
    }

    public override function isCharging(): Bool {
        if (!this.rightS.isCharging()) {
            return this.leftS.isCharging();
        }
        return true;
    }
}

class TickScythe extends tool.weap.dual.SharedComboWeapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.damagedSignal.add(this.onOwnerDamaged, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.damagedSignal.remove(this.onOwnerDamaged);
    }

    public function get_otherAreas(): Array<tool.Area> {
        return ([] : Array<tool.Area>);
    }

    public function canHitBis(e: Entity): Bool {
        var areaHits: Bool = false;
        if (this.get_otherAreas() == null) {
            return false;
        }
        for (areaBis in this.get_otherAreas()) {
            if (!areaHits) {
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (areaBis.isCircle) {
                            var var14: Float;
                            if (areaBis.relativeTo == null) {
                                var14 = areaBis.x;
                            } else {
                                var areaBisRelativeTo2: Entity;
                                areaBisRelativeTo2 = areaBis.relativeTo;
                                var14 = ((areaBisRelativeTo2.cx + areaBisRelativeTo2.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var var19: Bool;
                            if (var14 >= (((e.cx + e.xr) * 24.0) - e.radius) - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var105: Float;
                                if (areaBis.relativeTo == null) {
                                    var105 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo3: Entity;
                                    areaBisRelativeTo3 = areaBis.relativeTo;
                                    var105 = ((areaBisRelativeTo3.cx + areaBisRelativeTo3.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                                }
                                var19 = var105 < (((e.cx + e.xr) * 24.0) + e.radius) + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var19 = false;
                            }
                            var var21: Bool;
                            if (var19) {
                                var var136: Float;
                                if (areaBis.relativeTo == null) {
                                    var136 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo6: Entity;
                                        areaBisRelativeTo6 = areaBis.relativeTo;
                                        var136 = ((areaBisRelativeTo6.cy + areaBisRelativeTo6.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo8: Entity;
                                        areaBisRelativeTo8 = areaBis.relativeTo;
                                        var136 = ((areaBisRelativeTo8.cy + areaBisRelativeTo8.yr) * 24.0) - areaBisRelativeTo8.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var21 = var136 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                var var195: Float;
                                if (areaBis.relativeTo == null) {
                                    var195 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo10: Entity;
                                        areaBisRelativeTo10 = areaBis.relativeTo;
                                        var195 = ((areaBisRelativeTo10.cy + areaBisRelativeTo10.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo12: Entity;
                                        areaBisRelativeTo12 = areaBis.relativeTo;
                                        var195 = ((areaBisRelativeTo12.cy + areaBisRelativeTo12.yr) * 24.0) - areaBisRelativeTo12.hei * 0.5 + areaBis.y;
                                    }
                                }
                                areaHits = var195 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                areaHits = false;
                            }
                        } else {
                            var var257: Float;
                            if (areaBis.relativeTo == null) {
                                var257 = areaBis.x;
                            } else {
                                var areaBisRelativeTo13: Entity;
                                areaBisRelativeTo13 = areaBis.relativeTo;
                                var257 = ((areaBisRelativeTo13.cx + areaBisRelativeTo13.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var var308: Bool;
                            if (var257 >= (((e.cx + e.xr) * 24.0) - e.radius) - areaBis.widPx * 0.5) {
                                var var283: Float;
                                if (areaBis.relativeTo == null) {
                                    var283 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo15: Entity;
                                    areaBisRelativeTo15 = areaBis.relativeTo;
                                    var283 = ((areaBisRelativeTo15.cx + areaBisRelativeTo15.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                                }
                                var308 = var283 < (((e.cx + e.xr) * 24.0) + e.radius) + areaBis.widPx * 0.5;
                            } else {
                                var308 = false;
                            }
                            var var363: Bool;
                            if (var308) {
                                var var310: Float;
                                if (areaBis.relativeTo == null) {
                                    var310 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo18: Entity;
                                        areaBisRelativeTo18 = areaBis.relativeTo;
                                        var310 = ((areaBisRelativeTo18.cy + areaBisRelativeTo18.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo20: Entity;
                                        areaBisRelativeTo20 = areaBis.relativeTo;
                                        var310 = ((areaBisRelativeTo20.cy + areaBisRelativeTo20.yr) * 24.0) - areaBisRelativeTo20.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var363 = var310 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - areaBis.heiPx * 0.5;
                            } else {
                                var363 = false;
                            }
                            if (var363) {
                                var var365: Float;
                                if (areaBis.relativeTo == null) {
                                    var365 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo22: Entity;
                                        areaBisRelativeTo22 = areaBis.relativeTo;
                                        var365 = ((areaBisRelativeTo22.cy + areaBisRelativeTo22.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo24: Entity;
                                        areaBisRelativeTo24 = areaBis.relativeTo;
                                        var365 = ((areaBisRelativeTo24.cy + areaBisRelativeTo24.yr) * 24.0) - areaBisRelativeTo24.hei * 0.5 + areaBis.y;
                                    }
                                }
                                areaHits = var365 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + areaBis.heiPx * 0.5;
                            } else {
                                areaHits = false;
                            }
                        }
                    } else {
                        if (areaBis.isCircle) {
                            var var13: Float;
                            if (areaBis.relativeTo == null) {
                                var13 = areaBis.x;
                            } else {
                                var areaBisRelativeTo25: Entity;
                                areaBisRelativeTo25 = areaBis.relativeTo;
                                var13 = (areaBisRelativeTo25.cx + areaBisRelativeTo25.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var var438: Float;
                            if (areaBis.relativeTo == null) {
                                var438 = areaBis.y;
                            } else {
                                if (areaBis.relativeTo.affects[0].length > 0) {
                                    var areaBisRelativeTo28: Entity;
                                    areaBisRelativeTo28 = areaBis.relativeTo;
                                    var438 = (areaBisRelativeTo28.cy + areaBisRelativeTo28.yr) * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                } else {
                                    var areaBisRelativeTo30: Entity;
                                    areaBisRelativeTo30 = areaBis.relativeTo;
                                    var438 = (areaBisRelativeTo30.cy + areaBisRelativeTo30.yr) * 24.0 - areaBisRelativeTo30.hei * 0.5 + areaBis.y;
                                }
                            }
                            var var480: Float;
                            var480 = (e.cx + e.xr) * 24.0;
                            var var490: Float;
                            var490 = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                            areaHits = (var13 - var480) * (var13 - var480) + (var438 - var490) * (var438 - var490) <= ((areaBis.widPx / 24.0 * 24.0 * 0.5) + e.radius) * ((areaBis.widPx / 24.0) * 24.0 * 0.5 + e.radius);
                        } else {
                            var var518: Float;
                            if (areaBis.relativeTo == null) {
                                var518 = areaBis.x;
                            } else {
                                var areaBisRelativeTo31: Entity;
                                areaBisRelativeTo31 = areaBis.relativeTo;
                                var518 = (areaBisRelativeTo31.cx + areaBisRelativeTo31.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var var576: Bool;
                            if (((e.cx + e.xr) * 24.0) >= (var518 - areaBis.widPx * 0.5) - e.radius * 0.75) {
                                var var548: Float;
                                if (areaBis.relativeTo == null) {
                                    var548 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo33: Entity;
                                    areaBisRelativeTo33 = areaBis.relativeTo;
                                    var548 = (areaBisRelativeTo33.cx + areaBisRelativeTo33.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                var576 = (e.cx + e.xr) * 24.0 < (var548 + areaBis.widPx * 0.5) + e.radius * 0.75;
                            } else {
                                var576 = false;
                            }
                            var var634: Bool;
                            if (var576) {
                                var var579: Float;
                                if (areaBis.relativeTo == null) {
                                    var579 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo36: Entity;
                                        areaBisRelativeTo36 = areaBis.relativeTo;
                                        var579 = (areaBisRelativeTo36.cy + areaBisRelativeTo36.yr) * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo38: Entity;
                                        areaBisRelativeTo38 = areaBis.relativeTo;
                                        var579 = (areaBisRelativeTo38.cy + areaBisRelativeTo38.yr) * 24.0 - areaBisRelativeTo38.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var var625: Float;
                                var625 = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                                var var629: Float;
                                var629 = var579 - areaBis.heiPx * 0.5;
                                var634 = var625 >= var629 - e.radius * 0.75;
                            } else {
                                var634 = false;
                            }
                            if (var634) {
                                var var637: Float;
                                if (areaBis.relativeTo == null) {
                                    var637 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo40: Entity;
                                        areaBisRelativeTo40 = areaBis.relativeTo;
                                        var cy27: Float;
                                        cy27 = areaBisRelativeTo40.cy;
                                        var var651: Float;
                                        var651 = cy27 + areaBisRelativeTo40.yr;
                                        var637 = var651 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo42: Entity;
                                        areaBisRelativeTo42 = areaBis.relativeTo;
                                        var cy29: Float;
                                        cy29 = areaBisRelativeTo42.cy;
                                        var var665: Float;
                                        var665 = cy29 + areaBisRelativeTo42.yr;
                                        var637 = var665 * 24.0 - areaBisRelativeTo42.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var var679: Float;
                                var679 = (eCy14 + e.yr) * 24.0;
                                var var683: Float;
                                var683 = var679 - e.hei * 0.5;
                                var var687: Float;
                                var687 = var637 + areaBis.heiPx * 0.5;
                                areaHits = var683 < var687 + e.radius * 0.75;
                            } else {
                                areaHits = false;
                            }
                        }
                    }
                } else {
                    areaHits = false;
                }
            } else {
                areaHits = true;
            }
        }
        var var702: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            var702 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var702 = false;
        }
        if (var702 && areaHits && e.canBeHit()) {
        var map2: LevelMap = this.owner._level.map;
        var eCx15: Int = e.cx;
        var eCy15: Int = e.cy;
        if (!map2.hasColl(eCx15, eCy15)) {
        var owner3: en.Hero;
        var var721: Bool;
        var var32: Null<Int>;
        var var722: Entity;
        var var35: Bool;
        
            owner3 = this.owner;
            var721 = false;
            var32 = null;
            var722 = owner3;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var28: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var eCx16: Int;
                eCx16 = e.cx;
                var eCy16: Int;
                eCy16 = e.cy;
                var35 = var28.hasColl(eCx16, eCy16);
            } else {
                var35 = false;
            }
        
        if (var35) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var var764: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var var777: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var var786: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var799: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var32 != null) {
            var var800: Int = var764;
            var var41: Int = var777;
            var var42: Int = var786;
            var var43: Int = var799;
            var var802: LevelMap = (owner3._level == null ? null : owner3._level.map);
            var var37: LevelMap;
            var var49: Bool;
            if (var764 >= 0 && var764 < var802.wid && var777 >= 0 && var777 < var802.hei) {
                if (var802.hasColl(var764, var777) && var802.collisions[var764 + var777 * var802.wid] & 4 == 0) {
                    if (var721) {
                        if (owner3._level == null) {
                            var37 = null;
                        } else {
                            var37 = owner3._level.map;
                        }
                        if (var764 >= 0 && var764 < var37.wid && var777 >= 0 && var777 < var37.hei) {
                            if (var37.collisions[var764 + var777 * var37.wid] & 8 != 0) {
                                var rtIndex = var777 - 1;
                                var49 = !(var37.hasColl(var764, var777 + 1)) || var764 >= 0 && var764 < var37.wid && rtIndex >= 0 && rtIndex < var37.hei && var37.collisions[var764 + (rtIndex) * var37.wid] & 512 != 0;
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = false;
                        }
                    } else {
                        var49 = false;
                    }
                } else {
                    var49 = true;
                }
            } else {
                if (var721) {
                    if (owner3._level == null) {
                        var37 = null;
                    } else {
                        var37 = owner3._level.map;
                    }
                    if (var764 >= 0 && var764 < var37.wid && var777 >= 0 && var777 < var37.hei) {
                        if (var37.collisions[var764 + var777 * var37.wid] & 8 != 0) {
                            if (var37.hasColl(var764, var777 + 1)) {
                                var rtIndex = var777 - 1;
                                var49 = var764 >= 0 && var764 < var37.wid && rtIndex >= 0 && rtIndex < var37.hei && var37.collisions[var764 + (rtIndex) * var37.wid] & 512 != 0;
                            } else {
                                var49 = true;
                            }
                        } else {
                            var49 = false;
                        }
                    } else {
                        var49 = false;
                    }
                } else {
                    var49 = false;
                }
            }
            var var51: Bool;
            if (!var49) {
                var var888: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var var890: Int;
                var890 = cast(var32, Int);
                var var893: Int;
                var893 = var764 + var777 * var888.wid;
                if (var893 >= var888.fastSpots.length) {
                    var51 = false;
                } else {
                    var var52: SpotFlags;
                    var52 = var888.fastSpots[var893];
                    if (var52 != null && (var890 > 31 ? var52.high : var52.low) & 1 << var890 != 0) { var51 = true; } else { var51 = false; }
                }
            } else {
                var51 = true;
            }
            var var1017: Bool;
            if (var51) {
                var var907: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var var47: LevelMap;
                var var53: Bool;
                if (!(var786 >= 0 && var786 < var907.wid && var799 >= 0 && var799 < var907.hei) || var907.hasColl(var786, var799) && var907.collisions[var786 + var799 * var907.wid] & 4 == 0) {
                    if (var721) {
                        if (owner3._level == null) {
                            var47 = null;
                        } else {
                            var47 = owner3._level.map;
                        }
                        if (var786 >= 0 && var786 < var47.wid && var799 >= 0 && var799 < var47.hei) {
                            if (var47.collisions[var786 + var799 * var47.wid] & 8 != 0) {
                                if (var47.hasColl(var786, var799 + 1)) {
                                    var rtIndex = var799 - 1;
                                    var53 = var786 >= 0 && var786 < var47.wid && rtIndex >= 0 && rtIndex < var47.hei && var47.collisions[var786 + (rtIndex) * var47.wid] & 512 != 0;
                                } else {
                                    var53 = true;
                                }
                            } else {
                                var53 = false;
                            }
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = false;
                    }
                } else {
                    var53 = true;
                }
                var var54: Bool;
                if (!var53) {
                    var var998: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var var1000: Int;
                    var1000 = cast(var32, Int);
                    var var1003: Int;
                    var1003 = var786 + var799 * var998.wid;
                    if (var1003 >= var998.fastSpots.length) {
                        var54 = false;
                    } else {
                        var var1008: SpotFlags;
                        var1008 = var998.fastSpots[var1003];
                        if (var1008 != null && (var1000 > 31 ? var1008.high : var1008.low) & 1 << var1000 != 0) { var54 = true; } else { var54 = false; }
                    }
                } else {
                    var54 = true;
                }
                var1017 = !var54;
            } else {
                var1017 = true;
            }
            if (var1017) {
                return false;
            }
            var var1020: Int = var799 - var777;
            var var1021: Int = var786 - var764;
            var var1023: Int = (var1020 < 0 ? -var1020 : var1020);
            var var1025: Int = (var1021 < 0 ? -var1021 : var1021);
            var var1026: Bool = var1023 > var1025;
            if (var1026) {
                var800 = var777;
                var41 = var764;
                var42 = var799;
                var43 = var786;
            }
            if (var42 < var800) {
                var var1027: Int;
                var1027 = var800;
                var800 = var42;
                var42 = var1027;
                var var1028: Int;
                var1028 = var41;
                var41 = var43;
                var43 = var1028;
            }
            var var1029: Int = var42 - var800;
            var var1030: Int = var43 - var41;
            var var1032T: Int = (var1030 < 0 ? -var1030 : var1030);
            var var1032: Int = Math.floor(var1032T);
            var var1036: Int = Math.floor(var1029 / 2.0);
            var var58: Int = var41;
            var var59: Int = (var41 < var43 ? 1 : -1);
            var var1037: Bool = true;
            if (var1026) {
                for (var1038 in var800...var42 + 1) {
                    var var1040: LevelMap = (var722._level == null ? null : var722._level.map);
                    var var1073: LevelMap;
                    var var1079: Array<Int>;
                    var var1080: Int;
                    var var1082: Int;
                    var var1084: Int;
                    var var67: Bool;
                    if (!(var58 >= 0 && var58 < var1040.wid && var1038 >= 0 && var1038 < var1040.hei) || (var58 >= 0 && var58 < var1040.wid && var1038 >= 0 && var1038 < var1040.hei ? var1040.collisions[var58 + var1038 * var1040.wid] & 1 != 0 : true) && var1040.collisions[var58 + var1038 * var1040.wid] & 4 == 0) {
                        if (var721) {
                            if (var722._level == null) {
                                var1073 = null;
                            } else {
                                var1073 = var722._level.map;
                            }
                            if (var58 >= 0 && var58 < var1073.wid && var1038 >= 0 && var1038 < var1073.hei) {
                                var1084 = var1073.collisions[var58 + var1038 * var1073.wid];
                                if (var1084 & 8 != 0) {
                                    if (var1073.hasColl(var58, var1038 + 1)) {
                                        var rtIndex = var1038 - 1;
                                        var67 = var58 >= 0 && var58 < var1073.wid && rtIndex >= 0 && rtIndex < var1073.hei && var1073.collisions[var58 + (rtIndex) * var1073.wid] & 512 != 0;
                                    } else {
                                        var67 = true;
                                    }
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var67 = false;
                            }
                        } else {
                            var67 = false;
                        }
                    } else {
                        var67 = true;
                    }
                    var var69: Bool;
                    if (!var67) {
                        var var1127: LevelMap = (var722._level == null ? null : var722._level.map);
                        var var1129: Int;
                        var1129 = cast(var32, Int);
                        var wid4: Int;
                        var var1132: Int;
                        var1132 = var58 + var1038 * var1127.wid;
                        if (var1132 >= var1127.fastSpots.length) {
                            var69 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            var var1137: SpotFlags;
                            var1137 = var1127.fastSpots[var1132];
                            if (var1137 != null && (var1129 > 31 ? var1137.high : var1137.low) & 1 << var1129 != 0) { var69 = true; } else { var69 = false; }
                        }
                    } else {
                        var69 = true;
                    }
                    if (!var69) {
                        var1037 = false;
                        break;
                    }
                    var var1147: Int;
                    var1147 = var1036 - var1032;
                    var1036 = var1147;
                    if (var1147 < 0) {
                        var58 += var59;
                        var1036 += var1029;
                    }
                }
            } else {
                for (var1154 in var800...var42 + 1) {
                    var var1156: LevelMap = (var722._level == null ? null : var722._level.map);
                    var var1192: LevelMap;
                    var var1198: Array<Int>;
                    var var1199: Int;
                    var var1201: Int;
                    var var1203: Int;
                    var var1247: Bool;
                    if (!(var1154 >= 0 && var1154 < var1156.wid && var58 >= 0 && var58 < var1156.hei) || (var1154 >= 0 && var1154 < var1156.wid && var58 >= 0 && var58 < var1156.hei ? var1156.collisions[var1154 + var58 * var1156.wid] & 1 != 0 : true) && var1156.collisions[var1154 + var58 * var1156.wid] & 4 == 0) {
                        if (var721) {
                            if (var722._level == null) {
                                var1192 = null;
                            } else {
                                var1192 = var722._level.map;
                            }
                            if (var1154 >= 0 && var1154 < var1192.wid && var58 >= 0 && var58 < var1192.hei) {
                                var1203 = var1192.collisions[var1154 + var58 * var1192.wid];
                                if (var1203 & 8 != 0) {
                                    if (var1192.hasColl(var1154, var58 + 1)) {
                                        var rtIndex = var58 - 1;
                                        var1247 = var1154 >= 0 && var1154 < var1192.wid && rtIndex >= 0 && rtIndex < var1192.hei && var1192.collisions[var1154 + (rtIndex) * var1192.wid] & 512 != 0;
                                    } else {
                                        var1247 = true;
                                    }
                                } else {
                                    var1247 = false;
                                }
                            } else {
                                var1247 = false;
                            }
                        } else {
                            var1247 = false;
                        }
                    } else {
                        var1247 = true;
                    }
                    var var1257: Bool;
                    if (!var1247) {
                        var var1249: LevelMap = (var722._level == null ? null : var722._level.map);
                        var var1251: Int;
                        var1251 = cast(var32, Int);
                        var wid7: Int;
                        var var1254: Int;
                        var1254 = var1154 + var58 * var1249.wid;
                        if (var1254 >= var1249.fastSpots.length) {
                            var1257 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            var var1260: SpotFlags;
                            var1260 = var1249.fastSpots[var1254];
                            if (var1260 != null && (var1251 > 31 ? var1260.high : var1260.low) & 1 << var1251 != 0) { var1257 = true; } else { var1257 = false; }
                        }
                    } else {
                        var1257 = true;
                    }
                    if (!var1257) {
                        var1037 = false;
                        break;
                    }
                    var var1270: Int;
                    var1270 = var1036 - var1032;
                    var1036 = var1270;
                    if (var1270 < 0) {
                        var58 += var59;
                        var1036 += var1029;
                    }
                }
            }
            return var1037;
        }
        var var1274: Int = var764;
        var var1275: Int = var777;
        var var1276: Int = var786;
        var var1277: Int = var799;
        var var70: ((Int, Int) -> Bool) = (var721 ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
        var var1282: Int;
        var var1284: Int;
        if (!(var70(var764, var777) && var70(var786, var799))) {
            return false;
        } else {
            var var1281: Int = var799 - var777;
            var1282 = var786 - var764;
            var1284 = (var1281 < 0 ? -var1281 : var1281);
        }
        var var1286: Int = (var1282 < 0 ? -var1282 : var1282);
        var var1287: Bool = var1284 > var1286;
        if (var1287) {
            var1274 = var777;
            var1275 = var764;
            var1276 = var799;
            var1277 = var786;
        }
        if (var1276 < var1274) {
            var var1288: Int = var1274;
            var1274 = var1276;
            var1276 = var1288;
            var var1289: Int = var1275;
            var1275 = var1277;
            var1277 = var1289;
        }
        var var1290: Int = var1276 - var1274;
        var var1291: Int = var1277 - var1275;
        var var1295T: Int = (var1291 < 0 ? -var1291 : var1291);
        var var1295: Int = Math.floor(var1295T);
        var var1299: Int = Math.floor(var1290 / 2.0);
        var var1300: Int = var1275;
        var var1301: Int = (var1275 < var1277 ? 1 : -1);
        var var1302: Bool = true;
        if (var1287) {
            for (var1306 in var1274...var1276 + 1) {
                var var1307: Bool;
                var1307 = var70(var1300, var1306);
                if (!var1307) {
                    var1302 = false;
                    break;
                }
                var var1309: Int;
                var1309 = var1299 - var1295;
                var1299 = var1309;
                if (var1309 < 0) {
                    var1300 += var1301;
                    var1299 += var1290;
                }
            }
        } else {
            for (var1316 in var1274...var1276 + 1) {
                var var1317: Bool;
                var1317 = var70(var1316, var1300);
                if (!var1317) {
                    var1302 = false;
                    break;
                }
                var var1319: Int;
                var1319 = var1299 - var1295;
                var1299 = var1319;
                if (var1319 < 0) {
                    var1300 += var1301;
                    var1299 += var1290;
                }
            }
        }
        return var1302;
        } else {
            return true;
        }
        } else {
            return false;
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var owner2: en.Hero = this.owner;
        var var32: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var35: Int = (var32 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            var var45: Float;
            if (owner2.get_pf() == null) {
                var45 = 0.0;
            } else {
                var var49: Float;
                var49 = owner2.cx + owner2.xr;
                var var51: Int;
                if (var35 == -1) {
                    var51 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var51 = pf.left + pf.wid - 1 + 1;
                }
                var var58: Float;
                var58 = var49 - var51;
                var45 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var43 < var45) {
                (cast owner2 : Entity).bump(var32, 0.0, true);
            }
        }
        if (ui.Console.ME.flags.exists("area")) {
            for (areaBis in this.get_otherAreas()) {
                this.owner._level.fx.debugArea(areaBis, null);
            }
        }
        return false;
    }

    public function onOwnerDamaged(a: tool.atk.AttackData): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._unsetK(1298137088);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2._unsetK(1300234240);
    }

    public function deathWave(e: Entity, baseDamage: Float): Void {
        var owner2: en.Hero = this.owner;
        this.owner._level.fx.dispShockWaveDir((e.cx + e.xr) * 24.0, ((e.cy + e.yr) * 24.0 - e.hei * 0.5), cast(this.itemInf.props.distance, Float), ((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))), null, null, null);
        var owner5: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.hitLines((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0 - e.hei * 0.5) + ((e == null ? owner5.dir : ((owner5.cx + owner5.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * e.radius), ((e == null ? owner3.dir : ((owner3.cx + owner3.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))), cast(super.get_curSkillInf().glowColor, Int), null);
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var36: Bool;
            if (e != e2) {
                var owner6: en.Hero;
                owner6 = this.owner;
                var36 = ((e2 == null ? e.dir : ((e.cx + e.xr) * 24.0 > (e2.cx + e2.xr) * 24.0 ? -1 : 1))) == ((e == null ? owner6.dir : ((owner6.cx + owner6.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)));
            } else {
                var36 = false;
            }
            var var40: Bool;
            if (var36) {
                var var196: Float;
                if (e2 == null) {
                    var196 = 99999.0;
                } else {
                    var var198: Float;
                    if (e2 == null) {
                        var198 = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var var208: Float;
                        var208 = (e.cx + e.xr) - (e2.cx + e2.xr);
                        var dy: Float = ((e.cy + e.yr) - heiScale * e.hei) - ((e2.cy + e2.yr) - heiScale * e2.hei);
                        var198 = var208 * var208 + dy * dy;
                    }
                    var196 = Math.sqrt(var198);
                }
                var40 = var196 <= cast(this.itemInf.props.distance, Float);
            } else {
                var40 = false;
            }
            var var41: Bool;
            if (var40) {
                var var233: Float;
                var233 = e.cy - e2.cy;
                var41 = (var233 < 0.0 ? -var233 : var233) <= 2.0;
            } else {
                var41 = false;
            }
            var var270: Bool;
            if (var41 && e2.canBeHitBy(this.owner)) {
                var sightSelf: en.Hero = this.owner;
                var pickFlag0: Bool = false;
                var pickLimit: Null<Int> = null;
                var owner7: en.Hero;
                owner7 = sightSelf;
                var var46: Bool;
                if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                    var var45: LevelMap = (owner7._level == null ? null : owner7._level.map);
                    var e2Cx5: Int;
                    e2Cx5 = e2.cx;
                    var e2Cy4: Int;
                    e2Cy4 = e2.cy;
                    if (e2Cx5 >= 0 && e2Cx5 < var45.wid && e2Cy4 >= 0 && e2Cy4 < var45.hei) {
                        var wid2: Int;
                        var46 = var45.collisions[e2Cx5 + e2Cy4 * var45.wid] & 1 != 0;
                    } else {
                        var46 = true;
                    }
                } else {
                    var46 = false;
                }
                if (var46) {
                    var270 = owner7.sightCheckCase((e2.cx - 1), e2.cy, (null : Null<Int>)) || owner7.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var var279: Int;
                    var279 = Std.int((owner7.cx + owner7.xr) * 24.0 / 24.0);
                    var var292: Int;
                    var292 = Std.int((((owner7.cy + owner7.yr) * 24.0) - owner7.hei * 0.5) / 24.0);
                    var var301: Int;
                    var301 = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var var314: Int;
                    var314 = Std.int((((e2.cy + e2.yr) * 24.0) - e2.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var315: Int;
                        var315 = var279;
                        var var56: Int;
                        var56 = var292;
                        var var57: Int;
                        var57 = var301;
                        var var58: Int;
                        var58 = var314;
                        var var317: LevelMap = (owner7._level == null ? null : owner7._level.map);
                        var var49: LevelMap;
                        var var64: Bool;
                        if (!(var279 >= 0 && var279 < var317.wid && var292 >= 0 && var292 < var317.hei) || (var279 >= 0 && var279 < var317.wid && var292 >= 0 && var292 < var317.hei ? var317.collisions[var279 + var292 * var317.wid] & 1 != 0 : true) && var317.collisions[var279 + var292 * var317.wid] & 4 == 0) {
                            if (pickFlag0) {
                                var49 = (owner7._level == null ? null : owner7._level.map);
                                if (var279 >= 0 && var279 < var49.wid && var292 >= 0 && var292 < var49.hei) {
                                    if (var49.collisions[var279 + var292 * var49.wid] & 8 != 0) {
                                        if (var49.hasColl(var279, var292 + 1)) {
                                            var rtIndex = var292 - 1;
                                            var64 = var279 >= 0 && var279 < var49.wid && rtIndex >= 0 && rtIndex < var49.hei && var49.collisions[var279 + (rtIndex) * var49.wid] & 512 != 0;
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
                        var var66: Bool;
                        if (!var64) {
                            var var403: LevelMap = (owner7._level == null ? null : owner7._level.map);
                            var var405: Int;
                            var405 = cast(pickLimit, Int);
                            var wid6: Int;
                            var var408: Int;
                            var408 = var279 + var292 * var403.wid;
                            if (var408 >= var403.fastSpots.length) {
                                var66 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var var67: SpotFlags;
                                var67 = var403.fastSpots[var408];
                                if (var67 != null && (var405 > 31 ? var67.high : var67.low) & 1 << var405 != 0) { var66 = true; } else { var66 = false; }
                            }
                        } else {
                            var66 = true;
                        }
                        var var531: Bool;
                        if (var66) {
                            var var421: LevelMap = (owner7._level == null ? null : owner7._level.map);
                            var var62: LevelMap;
                            var var68: Bool;
                            if (!(var301 >= 0 && var301 < var421.wid && var314 >= 0 && var314 < var421.hei) || (var301 >= 0 && var301 < var421.wid && var314 >= 0 && var314 < var421.hei ? var421.collisions[var301 + var314 * var421.wid] & 1 != 0 : true) && var421.collisions[var301 + var314 * var421.wid] & 4 == 0) {
                                if (pickFlag0) {
                                    var62 = (owner7._level == null ? null : owner7._level.map);
                                    if (var301 >= 0 && var301 < var62.wid && var314 >= 0 && var314 < var62.hei) {
                                        if (var62.collisions[var301 + var314 * var62.wid] & 8 != 0) {
                                            if (var62.hasColl(var301, var314 + 1)) {
                                                var rtIndex = var314 - 1;
                                                var68 = var301 >= 0 && var301 < var62.wid && rtIndex >= 0 && rtIndex < var62.hei && var62.collisions[var301 + (rtIndex) * var62.wid] & 512 != 0;
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    } else {
                                        var68 = false;
                                    }
                                } else {
                                    var68 = false;
                                }
                            } else {
                                var68 = true;
                            }
                            var var69: Bool;
                            if (!var68) {
                                var var512: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                var var514: Int;
                                var514 = cast(pickLimit, Int);
                                var wid9: Int;
                                var var517: Int;
                                var517 = var301 + var314 * var512.wid;
                                if (var517 >= var512.fastSpots.length) {
                                    var69 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var var522: SpotFlags;
                                    var522 = var512.fastSpots[var517];
                                    if (var522 != null && (var514 > 31 ? var522.high : var522.low) & 1 << var514 != 0) { var69 = true; } else { var69 = false; }
                                }
                            } else {
                                var69 = true;
                            }
                            var531 = !var69;
                        } else {
                            var531 = true;
                        }
                        if (var531) {
                            var270 = false;
                        } else {
                            var var534: Int;
                            var534 = var314 - var292;
                            var var535: Int;
                            var535 = var301 - var279;
                            var var540: Bool;
                            var540 = ((var534 < 0 ? -var534 : var534)) > ((var535 < 0 ? -var535 : var535));
                            if (var540) {
                                var315 = var292;
                                var56 = var279;
                                var57 = var314;
                                var58 = var301;
                            }
                            if (var57 < var315) {
                                var tmpSwap: Int = var315;
                                var315 = var57;
                                var57 = tmpSwap;
                                tmpSwap = var56;
                                var56 = var58;
                                var58 = tmpSwap;
                            }
                            var var543: Int;
                            var543 = var57 - var315;
                            var var544: Int;
                            var544 = var58 - var56;
                            var var546: Int;
                            var absTmp: Int = (var544 < 0 ? -var544 : var544);
                            var546 = Math.floor(absTmp);
                            var var550: Int;
                            var550 = Math.floor(var543 / 2.0);
                            var var73: Int;
                            var73 = var56;
                            var var74: Int;
                            var74 = (var56 < var58 ? 1 : -1);
                            var var551: Bool;
                            var551 = true;
                            if (var540) {
                                for (var552 in var315...var57 + 1) {
                                    var var554: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                    var var587: LevelMap;
                                    var var82: Bool;
                                    if (!(var73 >= 0 && var73 < var554.wid && var552 >= 0 && var552 < var554.hei) || (var73 >= 0 && var73 < var554.wid && var552 >= 0 && var552 < var554.hei ? var554.collisions[var73 + var552 * var554.wid] & 1 != 0 : true) && var554.collisions[var73 + var552 * var554.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            var587 = (owner7._level == null ? null : owner7._level.map);
                                            if (var73 >= 0 && var73 < var587.wid && var552 >= 0 && var552 < var587.hei) {
                                                if (var587.collisions[var73 + var552 * var587.wid] & 8 != 0) {
                                                    if (var587.hasColl(var73, var552 + 1)) {
                                                        var rtIndex = var552 - 1;
                                                        var82 = var73 >= 0 && var73 < var587.wid && rtIndex >= 0 && rtIndex < var587.hei && var587.collisions[var73 + (rtIndex) * var587.wid] & 512 != 0;
                                                    } else {
                                                        var82 = true;
                                                    }
                                                } else {
                                                    var82 = false;
                                                }
                                            } else {
                                                var82 = false;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    } else {
                                        var82 = true;
                                    }
                                    var var84: Bool;
                                    if (!var82) {
                                        var var641: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                        var var643: Int;
                                        var643 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var var646: Int;
                                        var646 = var73 + var552 * var641.wid;
                                        if (var646 >= var641.fastSpots.length) {
                                            var84 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var var651: SpotFlags;
                                            var651 = var641.fastSpots[var646];
                                            if (var651 != null && (var643 > 31 ? var651.high : var651.low) & 1 << var643 != 0) { var84 = true; } else { var84 = false; }
                                        }
                                    } else {
                                        var84 = true;
                                    }
                                    if (!var84) {
                                        var551 = false;
                                        break;
                                    }
                                    var var661: Int;
                                    var661 = var550 - var546;
                                    var550 = var661;
                                    if (var661 < 0) {
                                        var73 += var74;
                                        var550 += var543;
                                    }
                                }
                            } else {
                                for (var668 in var315...var57 + 1) {
                                    var var670: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                    var var706: LevelMap;
                                    var var761: Bool;
                                    if (!(var668 >= 0 && var668 < var670.wid && var73 >= 0 && var73 < var670.hei) || (var668 >= 0 && var668 < var670.wid && var73 >= 0 && var73 < var670.hei ? var670.collisions[var668 + var73 * var670.wid] & 1 != 0 : true) && var670.collisions[var668 + var73 * var670.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            var706 = (owner7._level == null ? null : owner7._level.map);
                                            if (var668 >= 0 && var668 < var706.wid && var73 >= 0 && var73 < var706.hei) {
                                                if (var706.collisions[var668 + var73 * var706.wid] & 8 != 0) {
                                                    if (var706.hasColl(var668, var73 + 1)) {
                                                        var rtIndex = var73 - 1;
                                                        var761 = var668 >= 0 && var668 < var706.wid && rtIndex >= 0 && rtIndex < var706.hei && var706.collisions[var668 + (rtIndex) * var706.wid] & 512 != 0;
                                                    } else {
                                                        var761 = true;
                                                    }
                                                } else {
                                                    var761 = false;
                                                }
                                            } else {
                                                var761 = false;
                                            }
                                        } else {
                                            var761 = false;
                                        }
                                    } else {
                                        var761 = true;
                                    }
                                    var var771: Bool;
                                    if (!var761) {
                                        var var763: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                        var var765: Int;
                                        var765 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var var768: Int;
                                        var768 = var668 + var73 * var763.wid;
                                        if (var768 >= var763.fastSpots.length) {
                                            var771 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var var774: SpotFlags;
                                            var774 = var763.fastSpots[var768];
                                            if (var774 != null && (var765 > 31 ? var774.high : var774.low) & 1 << var765 != 0) { var771 = true; } else { var771 = false; }
                                        }
                                    } else {
                                        var771 = true;
                                    }
                                    if (!var771) {
                                        var551 = false;
                                        break;
                                    }
                                    var var784: Int;
                                    var784 = var550 - var546;
                                    var550 = var784;
                                    if (var784 < 0) {
                                        var73 += var74;
                                        var550 += var543;
                                    }
                                }
                            }
                            var270 = var551;
                        }
                    } else {
                        var var788: Int;
                        var788 = var279;
                        var var789: Int;
                        var789 = var292;
                        var var790: Int;
                        var790 = var301;
                        var var791: Int;
                        var791 = var314;
                        var var85: ((Int, Int) -> Bool) = (pickFlag0 ? owner7.isPositionEmptyWithoutOneWay : owner7.isPositionEmpty);
                        if (!(var85(var279, var292) && var85(var301, var314))) {
                            var270 = false;
                        } else {
                            var var795: Int;
                            var795 = var314 - var292;
                            var var796: Int;
                            var796 = var301 - var279;
                            var var801: Bool;
                            var801 = ((var795 < 0 ? -var795 : var795)) > ((var796 < 0 ? -var796 : var796));
                            if (var801) {
                                var788 = var292;
                                var789 = var279;
                                var790 = var314;
                                var791 = var301;
                            }
                            if (var790 < var788) {
                                var tmpSwap: Int = var788;
                                var788 = var790;
                                var790 = tmpSwap;
                                tmpSwap = var789;
                                var789 = var791;
                                var791 = tmpSwap;
                            }
                            var var804: Int;
                            var804 = var790 - var788;
                            var var805: Int;
                            var805 = var791 - var789;
                            var var809: Int;
                            var absTmp: Int = (var805 < 0 ? -var805 : var805);
                            var809 = Math.floor(absTmp);
                            var var813: Int;
                            var813 = Math.floor(var804 / 2.0);
                            var var814: Int;
                            var814 = var789;
                            var var815: Int;
                            var815 = (var789 < var791 ? 1 : -1);
                            var var816: Bool;
                            var816 = true;
                            if (var801) {
                                for (var820 in var788...var790 + 1) {
                                    if (!var85(var814, var820)) {
                                        var816 = false;
                                        break;
                                    }
                                    var var823: Int;
                                    var823 = var813 - var809;
                                    var813 = var823;
                                    if (var823 < 0) {
                                        var814 += var815;
                                        var813 += var804;
                                    }
                                }
                            } else {
                                for (var830 in var788...var790 + 1) {
                                    if (!var85(var830, var814)) {
                                        var816 = false;
                                        break;
                                    }
                                    var var833: Int;
                                    var833 = var813 - var809;
                                    var813 = var833;
                                    if (var833 < 0) {
                                        var814 += var815;
                                        var813 += var804;
                                    }
                                }
                            }
                            var270 = var816;
                        }
                    }
                }
            } else {
                var270 = false;
            }
            if (var270) {
                var owner8: en.Hero;
                owner8 = this.owner;
                e2.bump(((e == null ? owner8.dir : ((owner8.cx + owner8.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * 0.4, 0.0, null);
                e2.setAffectS(8, cast(this.itemInf.props.duration, Float));
                tool.atk.AttackUtils.createFromHeroAndHit(this.owner, baseDamage * cast(super.get_curSkillInf().props.pct, Float), null, e2);
            }
        }
    }
}
