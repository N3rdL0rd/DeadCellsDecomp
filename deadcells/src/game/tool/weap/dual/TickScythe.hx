// This file has been completely decompiled.
package tool.weap.dual;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;

class CombinedTickScythe extends tool.Weapon {
    public var rightS: tool.weap.dual.TickScythe.TickScytheRight;
    public var leftS: tool.weap.dual.TickScythe.TickScytheLeft;
    public var combo: Int;
    public var lastWeap: tool.Weapon;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.combo = 0;
        super(o, i);
        this.rightS = new tool.weap.dual.TickScythe.TickScytheRight(o, this.item.clone(true, "TickScytheRight"));
        this.leftS = new tool.weap.dual.TickScythe.TickScytheLeft(o, this.item.clone(true, "TickScytheLeft"));
        this.rightS.share = this.leftS.share = false;
    }

    public override function onExecute(): Bool {
        var rightS: tool.Weapon = ((this.combo : Int) % 2 != 0 ? this.rightS : this.leftS);
        this.lastWeap = rightS;
        var n: Int = (this.combo : Int) % 3;
        this.lastWeap.set_cycle((n < 0 ? 0 : (n > 1 ? 1 : n)));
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
        colorsData.push({ key: tool.Weapon.WEAPON_GLOW_KEY, inner: (this.lastWeap.get_curSkillInf().glowColor == null ? 16777215 : cast(this.lastWeap.get_curSkillInf().glowColor, Int)) });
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
                            var value: Float;
                            if (areaBis.relativeTo == null) {
                                value = areaBis.x;
                            } else {
                                var areaBisRelativeTo2: Entity = areaBis.relativeTo;
                                value = ((areaBisRelativeTo2.cx + areaBisRelativeTo2.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var flag: Bool;
                            if (value >= (((e.cx + e.xr) * 24.0) - e.radius) - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (areaBis.relativeTo == null) {
                                    value2 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo3: Entity = areaBis.relativeTo;
                                    value2 = ((areaBisRelativeTo3.cx + areaBisRelativeTo3.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                                }
                                flag = value2 < (((e.cx + e.xr) * 24.0) + e.radius) + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                            var flag2: Bool;
                            if (flag) {
                                var value3: Float;
                                if (areaBis.relativeTo == null) {
                                    value3 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo6: Entity = areaBis.relativeTo;
                                        value3 = ((areaBisRelativeTo6.cy + areaBisRelativeTo6.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo8: Entity = areaBis.relativeTo;
                                        value3 = ((areaBisRelativeTo8.cy + areaBisRelativeTo8.yr) * 24.0) - areaBisRelativeTo8.hei * 0.5 + areaBis.y;
                                    }
                                }
                                flag2 = value3 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            if (flag2) {
                                var value5: Float;
                                if (areaBis.relativeTo == null) {
                                    value5 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo10: Entity = areaBis.relativeTo;
                                        value5 = ((areaBisRelativeTo10.cy + areaBisRelativeTo10.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo12: Entity = areaBis.relativeTo;
                                        value5 = ((areaBisRelativeTo12.cy + areaBisRelativeTo12.yr) * 24.0) - areaBisRelativeTo12.hei * 0.5 + areaBis.y;
                                    }
                                }
                                areaHits = value5 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                areaHits = false;
                            }
                        } else {
                            var value6: Float;
                            if (areaBis.relativeTo == null) {
                                value6 = areaBis.x;
                            } else {
                                var areaBisRelativeTo13: Entity = areaBis.relativeTo;
                                value6 = ((areaBisRelativeTo13.cx + areaBisRelativeTo13.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var flag3: Bool;
                            if (value6 >= (((e.cx + e.xr) * 24.0) - e.radius) - areaBis.widPx * 0.5) {
                                var value7: Float;
                                if (areaBis.relativeTo == null) {
                                    value7 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo15: Entity = areaBis.relativeTo;
                                    value7 = ((areaBisRelativeTo15.cx + areaBisRelativeTo15.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                                }
                                flag3 = value7 < (((e.cx + e.xr) * 24.0) + e.radius) + areaBis.widPx * 0.5;
                            } else {
                                flag3 = false;
                            }
                            var flag4: Bool;
                            if (flag3) {
                                var value8: Float;
                                if (areaBis.relativeTo == null) {
                                    value8 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo18: Entity = areaBis.relativeTo;
                                        value8 = ((areaBisRelativeTo18.cy + areaBisRelativeTo18.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo20: Entity = areaBis.relativeTo;
                                        value8 = ((areaBisRelativeTo20.cy + areaBisRelativeTo20.yr) * 24.0) - areaBisRelativeTo20.hei * 0.5 + areaBis.y;
                                    }
                                }
                                flag4 = value8 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - areaBis.heiPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                var value9: Float;
                                if (areaBis.relativeTo == null) {
                                    value9 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo22: Entity = areaBis.relativeTo;
                                        value9 = ((areaBisRelativeTo22.cy + areaBisRelativeTo22.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo24: Entity = areaBis.relativeTo;
                                        value9 = ((areaBisRelativeTo24.cy + areaBisRelativeTo24.yr) * 24.0) - areaBisRelativeTo24.hei * 0.5 + areaBis.y;
                                    }
                                }
                                areaHits = value9 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + areaBis.heiPx * 0.5;
                            } else {
                                areaHits = false;
                            }
                        }
                    } else {
                        if (areaBis.isCircle) {
                            var value4: Float;
                            if (areaBis.relativeTo == null) {
                                value4 = areaBis.x;
                            } else {
                                var areaBisRelativeTo25: Entity = areaBis.relativeTo;
                                value4 = (areaBisRelativeTo25.cx + areaBisRelativeTo25.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var value10: Float;
                            if (areaBis.relativeTo == null) {
                                value10 = areaBis.y;
                            } else {
                                if (areaBis.relativeTo.affects[0].length > 0) {
                                    var areaBisRelativeTo28: Entity = areaBis.relativeTo;
                                    value10 = (areaBisRelativeTo28.cy + areaBisRelativeTo28.yr) * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                } else {
                                    var areaBisRelativeTo30: Entity = areaBis.relativeTo;
                                    value10 = (areaBisRelativeTo30.cy + areaBisRelativeTo30.yr) * 24.0 - areaBisRelativeTo30.hei * 0.5 + areaBis.y;
                                }
                            }
                            var eX: Float = (e.cx + e.xr) * 24.0;
                            var eCenterY: Float = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                            areaHits = (value4 - eX) * (value4 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= ((areaBis.widPx / 24.0 * 24.0 * 0.5) + e.radius) * ((areaBis.widPx / 24.0) * 24.0 * 0.5 + e.radius);
                        } else {
                            var value13: Float;
                            if (areaBis.relativeTo == null) {
                                value13 = areaBis.x;
                            } else {
                                var areaBisRelativeTo31: Entity = areaBis.relativeTo;
                                value13 = (areaBisRelativeTo31.cx + areaBisRelativeTo31.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if (((e.cx + e.xr) * 24.0) >= (value13 - areaBis.widPx * 0.5) - e.radius * 0.75) {
                                var value14: Float;
                                if (areaBis.relativeTo == null) {
                                    value14 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo33: Entity = areaBis.relativeTo;
                                    value14 = (areaBisRelativeTo33.cx + areaBisRelativeTo33.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                flag7 = (e.cx + e.xr) * 24.0 < (value14 + areaBis.widPx * 0.5) + e.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag9: Bool;
                            if (flag7) {
                                var value15: Float;
                                if (areaBis.relativeTo == null) {
                                    value15 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo36: Entity = areaBis.relativeTo;
                                        value15 = (areaBisRelativeTo36.cy + areaBisRelativeTo36.yr) * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo38: Entity = areaBis.relativeTo;
                                        value15 = (areaBisRelativeTo38.cy + areaBisRelativeTo38.yr) * 24.0 - areaBisRelativeTo38.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCenterY: Float = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                                var value17: Float = value15 - areaBis.heiPx * 0.5;
                                flag9 = eCenterY >= value17 - e.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                            if (flag9) {
                                var value18: Float;
                                if (areaBis.relativeTo == null) {
                                    value18 = areaBis.y;
                                } else {
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo40: Entity = areaBis.relativeTo;
                                        var cy27: Float = areaBisRelativeTo40.cy;
                                        var value19: Float = cy27 + areaBisRelativeTo40.yr;
                                        value18 = value19 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo42: Entity = areaBis.relativeTo;
                                        var cy29: Float = areaBisRelativeTo42.cy;
                                        var value20: Float = cy29 + areaBisRelativeTo42.yr;
                                        value18 = value20 * 24.0 - areaBisRelativeTo42.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy14: Float = e.cy;
                                var value21: Float = (eCy14 + e.yr) * 24.0;
                                var value22: Float = value21 - e.hei * 0.5;
                                var value23: Float = value18 + areaBis.heiPx * 0.5;
                                areaHits = value22 < value23 + e.radius * 0.75;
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
        var flag11: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            flag11 = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag11 = false;
        }
        if (flag11 && areaHits && e.canBeHit()) {
        var levelMap: LevelMap = this.owner._level.map;
        var eCx15: Int = e.cx;
        var eCy15: Int = e.cy;
        if (!levelMap.hasColl(eCx15, eCy15)) {
        var owner3: en.Hero;
        var n2: Null<Int>;
        var owner: Entity;

            owner3 = this.owner;
            var flag12: Bool = false;
            n2 = null;
            owner = owner3;
            return owner3.sightCheck(e, flag12);
        } else {
            return true;
        }
        } else {
            return false;
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var owner: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner.life > 0 && !owner.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner.dx + owner.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner.cx + owner.xr;
                var left: Int;
                if (n == -1) {
                    left = owner.get_pf().left;
                } else {
                    var pf: Platform = owner.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner : Entity).bump(value, 0.0, true);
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
        ownerCd.unset("tickScytheHitRight");
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.unset("tickScytheHitLeft");
    }

    public function deathWave(e: Entity, baseDamage: Float): Void {
        var owner2: en.Hero = this.owner;
        this.owner._level.fx.dispShockWaveDir((e.cx + e.xr) * 24.0, ((e.cy + e.yr) * 24.0 - e.hei * 0.5), cast(this.itemInf.props.distance, Float), ((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))), null, null, null);
        var owner5: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.hitLines((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0 - e.hei * 0.5) + ((e == null ? owner5.dir : ((owner5.cx + owner5.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * e.radius), ((e == null ? owner3.dir : ((owner3.cx + owner3.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))), cast(super.get_curSkillInf().glowColor, Int), null);
        for (e2 in this.owner._level.getEntities(en.Mob)) {
            var flag: Bool;
            if (e != e2) {
                var owner6: en.Hero = this.owner;
                flag = ((e2 == null ? e.dir : ((e.cx + e.xr) * 24.0 > (e2.cx + e2.xr) * 24.0 ? -1 : 1))) == ((e == null ? owner6.dir : ((owner6.cx + owner6.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)));
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var dist: Float;
                if (e2 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e2 == null) {
                        distSq = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var dx: Float = (e.cx + e.xr) - (e2.cx + e2.xr);
                        var dy: Float = ((e.cy + e.yr) - heiScale * e.hei) - ((e2.cy + e2.yr) - heiScale * e2.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag2 = dist <= cast(this.itemInf.props.distance, Float);
            } else {
                flag2 = false;
            }
            var inRange: Bool;
            if (flag2) {
                var dy: Float = e.cy - e2.cy;
                inRange = (dy < 0.0 ? -dy : dy) <= 2.0;
            } else {
                inRange = false;
            }
            var flag4: Bool;
            if (inRange && e2.canBeHitBy(this.owner)) {
                var sightSelf: en.Hero = this.owner;
                flag4 = sightSelf.sightCheck(e2);
            } else {
                flag4 = false;
            }
            if (flag4) {
                var owner8: en.Hero = this.owner;
                e2.bump(((e == null ? owner8.dir : ((owner8.cx + owner8.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * 0.4, 0.0, null);
                e2.setAffectS(8, cast(this.itemInf.props.duration, Float));
                tool.atk.AttackUtils.createFromHeroAndHit(this.owner, baseDamage * cast(super.get_curSkillInf().props.pct, Float), null, e2);
            }
        }
    }
}

class TickScytheLeft extends tool.weap.dual.TickScythe {
    public var areaBis: Array<tool.Area>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.areaBis = ([] : Array<tool.Area>);
        super(o, i);
        var a1: tool.Area = new tool.Area(240.0, 84.0);
        a1.setRelativePos(this.owner, 0.0, -72.0);
        var a2: tool.Area = new tool.Area(72.0, cast 48);
        a2.setRelativePos(this.owner, 132.0, 48.0);
        this.areaBis = [a1, a2];
    }

    public override function get_otherAreas(): Array<tool.Area> {
        if (super.get_cycle() == 1) {
            return this.areaBis;
        }
        return ([] : Array<tool.Area>);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var cycle: Int = super.get_cycle();
        var dist: Int;
        var xr: Float;
        switch (cycle) {
            case 0:
                dist = 5;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner3: en.Hero = this.owner;
                var flag: Bool = owner3._level != null && owner3.getLevelMap() != null && (owner3.getLevelMap().hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= owner3.getLevelMap().getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = owner3.getLevelMap(); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag) {
                    var nextDist: Int = dist + 1;
                    for (x in 1...nextDist) {
                        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, (null : Null<Int>))) {
                            var owner4: en.Hero = this.owner;
                            var owner5: en.Hero = this.owner;
                            var fx2: Fx = this.owner._level.fx;
                            var cx3: Int = owner4.cx;
                            var cx4: Float = owner4.cx;
                            xr = owner4.xr;
                            var x2: Float = (cx4 + xr) * 24.0 + this.owner.dir * 24 * x;
                            var cy2: Int = owner5.cy;
                            xr = owner5.cy;
                            var yr2: Float = owner5.yr;
                            xr += owner5.yr;
                            xr *= 24.0;
                            fx2.groundStones(x2, xr, null, 0.5);
                        }
                    }
                    if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, (null : Null<Int>))) {
                        var owner6: en.Hero = this.owner;
                        var owner7: en.Hero = this.owner;
                        this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * dist, (owner7.cy + owner7.yr) * 24.0, null, 1.0);
                    }
                }
            case 1:
                dist = 4;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner8: en.Hero = this.owner;
                var flag2: Bool = owner8._level != null && owner8.getLevelMap() != null && (owner8.getLevelMap().hasColl(owner8.cx, owner8.cy + 1) && owner8.yr >= owner8.getLevelMap().getGroundYr(owner8.cx, owner8.cy, owner8.xr, owner8.yr) && owner8.dy == 0.0 || !owner8.ignoreSlopes && Math.abs(owner8.dy) < 0.1 && ({ var slopeMap: LevelMap = owner8.getLevelMap(); var slopeX: Int = owner8.cx; var slopeY: Int = owner8.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag2 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, (null : Null<Int>))) {
                    var owner9: en.Hero = this.owner;
                    var owner10: en.Hero = this.owner;
                    this.owner._level.fx.groundStones((owner9.cx + owner9.xr) * 24.0 + this.owner.dir * 24 * dist, (owner10.cy + owner10.yr) * 24.0, null, 1.33);
                    var owner11: en.Hero = this.owner;
                    var owner2: en.Hero = this.owner;
                    this.owner._level.fx.landDirt((owner11.cx + owner11.xr) * 24.0 + this.owner.dir * 24 * dist, (owner2.cy + owner2.yr) * 24.0);
                }
        }
        var anyHit: Bool = false;
        var owner12: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner12._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner12._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (!super.canHit(e, null) && !super.canHitBis(e)) {
                continue;
            }
            anyHit = true;
            if (Std.is(e, en.Mob)) {
                var ownerCd: tool.Cooldown = this.owner.cd;
                ownerCd.setF("tickScytheHitLeft", cast(this.itemInf.props.duration2, Float) * this.owner.cd.baseFps, false);
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.setTag(2, this.owner.cd.has("tickScytheHitRight"));
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                if (super.get_cycle() == 0) {
                    e.bump(0.2 * this.owner.dir, -cast(this.itemInf.props.height, Float), null);
                } else {
                    if (super.get_cycle() == 1) {
                        var dirBump: Int = (this.owner.cx + 4 * this.owner.dir < e.cx ? 1 : -1);
                        var value2: Float = 0.1 * dirBump;
                        if (e.life > 0 && !e.destroyed) {
                            var n2: Int = (value2 > 0.0 ? 1 : -1);
                            var value3: Float = 0.5 + (e.dx + e.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                            var absDiff: Float;
                            if (e.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var eCellX: Float = e.cx + e.xr;
                                var left: Int;
                                if (n2 == -1) {
                                    left = e.get_pf().left;
                                } else {
                                    var pf: Platform = e.get_pf();
                                    left = pf.left + pf.wid - 1 + 1;
                                }
                                var diff: Float = eCellX - left;
                                absDiff = (diff < 0.0 ? -diff : diff);
                            }
                            if (value3 < absDiff) {
                                e.bump(value2, 0.0, true);
                            }
                        }
                    }
                }
                if (e.life <= 0) {
                    super.deathWave(e, atk.finalDmg);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.unset("tickScytheHitRight");
        return anyHit;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.has("tickScytheHitRight")) {
            if (!this.critFeedback) {
                super.setCritFeedback(cast 99999);
            }
        } else {
            if (this.critFeedback) {
                super.stopCritFeedback();
            }
        }
    }
}

class TickScytheRight extends tool.weap.dual.TickScythe {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 3);
        this.owner._level.viewport.shakeS(0.7, 0.9, 0.4);
        var min: Int = 0;
        var max: Int = 0;
        if (super.get_cycle() == 0) {
            min = -3;
            max = 1;
        } else {
            if (super.get_cycle() == 1) {
                min = 2;
                max = 5;
            }
        }
        var nextMax: Int = max + 1;
        for (x in min...nextMax) {
            var owner2: en.Hero = this.owner;
            var flag: Bool;
            if (owner2._level != null) {
                var levelMap: LevelMap = owner2.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = owner2.getLevelMap();
                    var cx2: Int = owner2.cx;
                    var belowOwnerCy: Int = owner2.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowOwnerCy)) && owner2.yr >= owner2.getLevelMap().getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            levelMap3 = owner2.getLevelMap();
                            cx = owner2.cx;
                            cy = owner2.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, (null : Null<Int>))) {
                var owner3: en.Hero = this.owner;
                var owner4: en.Hero = this.owner;
                this.owner._level.fx.groundStones((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * x, (owner4.cy + owner4.yr) * 24.0, null, 0.5);
            }
        }
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (!super.canHit(e, null) && !super.canHitBis(e)) {
                continue;
            }
            anyHit = true;
            if (Std.is(e, en.Mob)) {
                var ownerCd: tool.Cooldown = this.owner.cd;
                ownerCd.setF("tickScytheHitRight", cast(this.itemInf.props.duration2, Float) * this.owner.cd.baseFps, false);
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.setTag(2, this.owner.cd.has("tickScytheHitLeft"));
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var value: Float = 0.3 * this.owner.dir;
                if (e.life > 0 && !e.destroyed) {
                    var n3: Int = (value > 0.0 ? 1 : -1);
                    var value2: Float = 0.5 + (e.dx + e.bdx + (value < 0.0 ? -value : value)) * 5.0;
                    var absDiff: Float;
                    if (e.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var eCellX: Float = e.cx + e.xr;
                        var left: Int;
                        if (n3 == -1) {
                            left = e.get_pf().left;
                        } else {
                            var pf: Platform = e.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float = eCellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value2 < absDiff) {
                        e.bump(value, 0.0, true);
                    }
                }
                if (Std.is(e, en.Mob) && e.life <= 0) {
                    super.deathWave(e, atk.finalDmg);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.unset("tickScytheHitLeft");
        return anyHit;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.has("tickScytheHitLeft")) {
            if (!this.critFeedback) {
                super.setCritFeedback(cast 99999);
            }
        } else {
            if (this.critFeedback) {
                super.stopCritFeedback();
            }
        }
    }
}
