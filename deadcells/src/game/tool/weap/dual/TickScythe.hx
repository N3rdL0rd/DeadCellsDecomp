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
                                var areaBisRelativeTo2: Entity;
                                areaBisRelativeTo2 = areaBis.relativeTo;
                                value = ((areaBisRelativeTo2.cx + areaBisRelativeTo2.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var flag: Bool;
                            if (value >= (((e.cx + e.xr) * 24.0) - e.radius) - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (areaBis.relativeTo == null) {
                                    value2 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo3: Entity;
                                    areaBisRelativeTo3 = areaBis.relativeTo;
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
                                        var areaBisRelativeTo6: Entity;
                                        areaBisRelativeTo6 = areaBis.relativeTo;
                                        value3 = ((areaBisRelativeTo6.cy + areaBisRelativeTo6.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo8: Entity;
                                        areaBisRelativeTo8 = areaBis.relativeTo;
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
                                        var areaBisRelativeTo10: Entity;
                                        areaBisRelativeTo10 = areaBis.relativeTo;
                                        value5 = ((areaBisRelativeTo10.cy + areaBisRelativeTo10.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo12: Entity;
                                        areaBisRelativeTo12 = areaBis.relativeTo;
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
                                var areaBisRelativeTo13: Entity;
                                areaBisRelativeTo13 = areaBis.relativeTo;
                                value6 = ((areaBisRelativeTo13.cx + areaBisRelativeTo13.xr) * 24.0) + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var flag3: Bool;
                            if (value6 >= (((e.cx + e.xr) * 24.0) - e.radius) - areaBis.widPx * 0.5) {
                                var value7: Float;
                                if (areaBis.relativeTo == null) {
                                    value7 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo15: Entity;
                                    areaBisRelativeTo15 = areaBis.relativeTo;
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
                                        var areaBisRelativeTo18: Entity;
                                        areaBisRelativeTo18 = areaBis.relativeTo;
                                        value8 = ((areaBisRelativeTo18.cy + areaBisRelativeTo18.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo20: Entity;
                                        areaBisRelativeTo20 = areaBis.relativeTo;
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
                                        var areaBisRelativeTo22: Entity;
                                        areaBisRelativeTo22 = areaBis.relativeTo;
                                        value9 = ((areaBisRelativeTo22.cy + areaBisRelativeTo22.yr) * 24.0) - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo24: Entity;
                                        areaBisRelativeTo24 = areaBis.relativeTo;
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
                                var areaBisRelativeTo25: Entity;
                                areaBisRelativeTo25 = areaBis.relativeTo;
                                value4 = (areaBisRelativeTo25.cx + areaBisRelativeTo25.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var value10: Float;
                            if (areaBis.relativeTo == null) {
                                value10 = areaBis.y;
                            } else {
                                if (areaBis.relativeTo.affects[0].length > 0) {
                                    var areaBisRelativeTo28: Entity;
                                    areaBisRelativeTo28 = areaBis.relativeTo;
                                    value10 = (areaBisRelativeTo28.cy + areaBisRelativeTo28.yr) * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                } else {
                                    var areaBisRelativeTo30: Entity;
                                    areaBisRelativeTo30 = areaBis.relativeTo;
                                    value10 = (areaBisRelativeTo30.cy + areaBisRelativeTo30.yr) * 24.0 - areaBisRelativeTo30.hei * 0.5 + areaBis.y;
                                }
                            }
                            var eX: Float;
                            eX = (e.cx + e.xr) * 24.0;
                            var eCenterY: Float;
                            eCenterY = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                            areaHits = (value4 - eX) * (value4 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= ((areaBis.widPx / 24.0 * 24.0 * 0.5) + e.radius) * ((areaBis.widPx / 24.0) * 24.0 * 0.5 + e.radius);
                        } else {
                            var value13: Float;
                            if (areaBis.relativeTo == null) {
                                value13 = areaBis.x;
                            } else {
                                var areaBisRelativeTo31: Entity;
                                areaBisRelativeTo31 = areaBis.relativeTo;
                                value13 = (areaBisRelativeTo31.cx + areaBisRelativeTo31.xr) * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if (((e.cx + e.xr) * 24.0) >= (value13 - areaBis.widPx * 0.5) - e.radius * 0.75) {
                                var value14: Float;
                                if (areaBis.relativeTo == null) {
                                    value14 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo33: Entity;
                                    areaBisRelativeTo33 = areaBis.relativeTo;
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
                                        var areaBisRelativeTo36: Entity;
                                        areaBisRelativeTo36 = areaBis.relativeTo;
                                        value15 = (areaBisRelativeTo36.cy + areaBisRelativeTo36.yr) * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo38: Entity;
                                        areaBisRelativeTo38 = areaBis.relativeTo;
                                        value15 = (areaBisRelativeTo38.cy + areaBisRelativeTo38.yr) * 24.0 - areaBisRelativeTo38.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCenterY: Float;
                                eCenterY = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                                var value17: Float;
                                value17 = value15 - areaBis.heiPx * 0.5;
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
                                        var areaBisRelativeTo40: Entity;
                                        areaBisRelativeTo40 = areaBis.relativeTo;
                                        var cy27: Float;
                                        cy27 = areaBisRelativeTo40.cy;
                                        var value19: Float;
                                        value19 = cy27 + areaBisRelativeTo40.yr;
                                        value18 = value19 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo42: Entity;
                                        areaBisRelativeTo42 = areaBis.relativeTo;
                                        var cy29: Float;
                                        cy29 = areaBisRelativeTo42.cy;
                                        var value20: Float;
                                        value20 = cy29 + areaBisRelativeTo42.yr;
                                        value18 = value20 * 24.0 - areaBisRelativeTo42.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var value21: Float;
                                value21 = (eCy14 + e.yr) * 24.0;
                                var value22: Float;
                                value22 = value21 - e.hei * 0.5;
                                var value23: Float;
                                value23 = value18 + areaBis.heiPx * 0.5;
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
        var flag12: Bool;
        var n2: Null<Int>;
        var owner: Entity;
        var hasColl: Bool;

            owner3 = this.owner;
            flag12 = false;
            n2 = null;
            owner = owner3;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var eCx16: Int;
                eCx16 = e.cx;
                var eCy16: Int;
                eCy16 = e.cy;
                hasColl = levelMap.hasColl(eCx16, eCy16);
            } else {
                hasColl = false;
            }

        if (hasColl) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var ownerCx: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var ownerCenterCy: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n2 != null) {
            var n7: Int = ownerCx;
            var n8: Int = ownerCenterCy;
            var n9: Int = eCx;
            var n: Int = eCenterCy;
            var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
            var levelMap3: LevelMap;
            var flag5: Bool;
            if (ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) {
                if (levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                    if (flag12) {
                        if (owner3._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = owner3._level.map;
                        }
                        if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                            if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                var rtIndex = ownerCenterCy - 1;
                                flag5 = !(levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) || ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
            } else {
                if (flag12) {
                    if (owner3._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = owner3._level.map;
                    }
                    if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                        if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                var rtIndex = ownerCenterCy - 1;
                                flag5 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag5 = true;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = false;
                }
            }
            var flag6: Bool;
            if (!flag5) {
                var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var n10: Int;
                n10 = cast(n2, Int);
                var cellIdx: Int;
                cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag6 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag6 = true; } else { flag6 = false; }
                }
            } else {
                flag6 = true;
            }
            var flag13: Bool;
            if (flag6) {
                var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var levelMap6: LevelMap;
                var flag14: Bool;
                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                    if (flag12) {
                        if (owner3._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = owner3._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                            if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag14 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag14 = true;
                                }
                            } else {
                                flag14 = false;
                            }
                        } else {
                            flag14 = false;
                        }
                    } else {
                        flag14 = false;
                    }
                } else {
                    flag14 = true;
                }
                var flag8: Bool;
                if (!flag14) {
                    var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var n12: Int;
                    n12 = cast(n2, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap7.wid;
                    if (cellIdx >= levelMap7.fastSpots.length) {
                        flag8 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                    }
                } else {
                    flag8 = true;
                }
                flag13 = !flag8;
            } else {
                flag13 = true;
            }
            if (flag13) {
                return false;
            }
            var diff: Int = eCenterCy - ownerCenterCy;
            var diff2: Int = eCx - ownerCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag15: Bool = absDiff > absDiff2;
            if (flag15) {
                n7 = ownerCenterCy;
                n8 = ownerCx;
                n9 = eCenterCy;
                n = eCx;
            }
            if (n9 < n7) {
                var n18: Int;
                n18 = n7;
                n7 = n9;
                n9 = n18;
                var n19: Int;
                n19 = n8;
                n8 = n;
                n = n19;
            }
            var diff3: Int = n9 - n7;
            var diff4: Int = n - n8;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n8;
            var n26: Int = (n8 < n ? 1 : -1);
            var result: Bool = true;
            if (flag15) {
                for (i in n7...n9 + 1) {
                    var levelMap8: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap9: LevelMap;
                    var list: Array<Int>;
                    var n27: Int;
                    var n28: Int;
                    var collision: Int;
                    var flag10: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag12) {
                            if (owner._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = owner._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                collision = levelMap9.collisions[n25 + i * levelMap9.wid];
                                if (collision & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag10 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag16: Bool;
                    if (!flag10) {
                        var levelMap10: LevelMap = (owner._level == null ? null : owner._level.map);
                        var n29: Int;
                        n29 = cast(n2, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag16 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag16 = true; } else { flag16 = false; }
                        }
                    } else {
                        flag16 = true;
                    }
                    if (!flag16) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                for (i2 in n7...n9 + 1) {
                    var levelMap11: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap12: LevelMap;
                    var list2: Array<Int>;
                    var n32: Int;
                    var n33: Int;
                    var collision2: Int;
                    var flag17: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag12) {
                            if (owner._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = owner._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                collision2 = levelMap12.collisions[i2 + n25 * levelMap12.wid];
                                if (collision2 & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag17 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag17 = true;
                                    }
                                } else {
                                    flag17 = false;
                                }
                            } else {
                                flag17 = false;
                            }
                        } else {
                            flag17 = false;
                        }
                    } else {
                        flag17 = true;
                    }
                    var flag18: Bool;
                    if (!flag17) {
                        var levelMap13: LevelMap = (owner._level == null ? null : owner._level.map);
                        var n34: Int;
                        n34 = cast(n2, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag18 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n34 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n34 != 0) { flag18 = true; } else { flag18 = false; }
                        }
                    } else {
                        flag18 = true;
                    }
                    if (!flag18) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            return result;
        }
        var n37: Int = ownerCx;
        var n38: Int = ownerCenterCy;
        var n39: Int = eCx;
        var n40: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag12 ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - ownerCenterCy;
            diff = eCx - ownerCx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag19: Bool = absDiff4 > absDiff;
        if (flag19) {
            n37 = ownerCenterCy;
            n38 = ownerCx;
            n39 = eCenterCy;
            n40 = eCx;
        }
        if (n39 < n37) {
            var n45: Int = n37;
            n37 = n39;
            n39 = n45;
            var n46: Int = n38;
            n38 = n40;
            n40 = n46;
        }
        var diff2: Int = n39 - n37;
        var diff3: Int = n40 - n38;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n51: Int = Math.floor(diff2 / 2.0);
        var n52: Int = n38;
        var n53: Int = (n38 < n40 ? 1 : -1);
        var result2: Bool = true;
        if (flag19) {
            for (i3 in n37...n39 + 1) {
                var isPositionEmptyWithoutOneWay2: Bool;
                isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n52, i3);
                if (!isPositionEmptyWithoutOneWay2) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n51 - absDiff3;
                n51 = diff;
                if (diff < 0) {
                    n52 += n53;
                    n51 += diff2;
                }
            }
        } else {
            for (i4 in n37...n39 + 1) {
                var isPositionEmptyWithoutOneWay2: Bool;
                isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n52);
                if (!isPositionEmptyWithoutOneWay2) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n51 - absDiff3;
                n51 = diff;
                if (diff < 0) {
                    n52 += n53;
                    n51 += diff2;
                }
            }
        }
        return result2;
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
                var ownerCellX: Float;
                ownerCellX = owner.cx + owner.xr;
                var left: Int;
                if (n == -1) {
                    left = owner.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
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
        for (e2 in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            var flag: Bool;
            if (e != e2) {
                var owner6: en.Hero;
                owner6 = this.owner;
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
                        var dx: Float;
                        dx = (e.cx + e.xr) - (e2.cx + e2.xr);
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
                var dy: Float;
                dy = e.cy - e2.cy;
                inRange = (dy < 0.0 ? -dy : dy) <= 2.0;
            } else {
                inRange = false;
            }
            var flag4: Bool;
            if (inRange && e2.canBeHitBy(this.owner)) {
                var sightSelf: en.Hero = this.owner;
                var pickFlag: Bool = false;
                var pickLimit: Null<Int> = null;
                var owner7: en.Hero;
                owner7 = sightSelf;
                var flag5: Bool;
                if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (owner7._level == null ? null : owner7._level.map);
                    var e2Cx5: Int;
                    e2Cx5 = e2.cx;
                    var e2Cy4: Int;
                    e2Cy4 = e2.cy;
                    if (e2Cx5 >= 0 && e2Cx5 < levelMap.wid && e2Cy4 >= 0 && e2Cy4 < levelMap.hei) {
                        var wid2: Int;
                        flag5 = levelMap.collisions[e2Cx5 + e2Cy4 * levelMap.wid] & 1 != 0;
                    } else {
                        flag5 = true;
                    }
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    flag4 = owner7.sightCheckCase((e2.cx - 1), e2.cy, (null : Null<Int>)) || owner7.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Int;
                    ownerCx = Std.int((owner7.cx + owner7.xr) * 24.0 / 24.0);
                    var ownerCenterCy: Int;
                    ownerCenterCy = Std.int((((owner7.cy + owner7.yr) * 24.0) - owner7.hei * 0.5) / 24.0);
                    var eCx: Int;
                    eCx = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var eCenterCy: Int;
                    eCenterCy = Std.int((((e2.cy + e2.yr) * 24.0) - e2.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int;
                        n5 = ownerCx;
                        var n6: Int;
                        n6 = ownerCenterCy;
                        var n7: Int;
                        n7 = eCx;
                        var n8: Int;
                        n8 = eCenterCy;
                        var levelMap2: LevelMap = (owner7._level == null ? null : owner7._level.map);
                        var levelMap3: LevelMap;
                        var flag6: Bool;
                        if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || (ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei ? levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                            if (pickFlag) {
                                levelMap3 = (owner7._level == null ? null : owner7._level.map);
                                if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                            var rtIndex = ownerCenterCy - 1;
                                            flag6 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap4: LevelMap = (owner7._level == null ? null : owner7._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            var cellIdx: Int;
                            cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            var levelMap5: LevelMap = (owner7._level == null ? null : owner7._level.map);
                            var levelMap6: LevelMap;
                            var flag9: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || (eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei ? levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (pickFlag) {
                                    levelMap6 = (owner7._level == null ? null : owner7._level.map);
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag9 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag9 = true;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = true;
                            }
                            var flag10: Bool;
                            if (!flag9) {
                                var levelMap7: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                var cellIdx: Int;
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag8 = !flag10;
                        } else {
                            flag8 = true;
                        }
                        if (flag8) {
                            flag4 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - ownerCenterCy;
                            var diff2: Int;
                            diff2 = eCx - ownerCx;
                            var flag11: Bool;
                            flag11 = ((diff < 0 ? -diff : diff)) > ((diff2 < 0 ? -diff2 : diff2));
                            if (flag11) {
                                n5 = ownerCenterCy;
                                n6 = ownerCx;
                                n7 = eCenterCy;
                                n8 = eCx;
                            }
                            if (n7 < n5) {
                                var tmpSwap: Int = n5;
                                n5 = n7;
                                n7 = tmpSwap;
                                tmpSwap = n6;
                                n6 = n8;
                                n8 = tmpSwap;
                            }
                            var diff3: Int;
                            diff3 = n7 - n5;
                            var diff4: Int;
                            diff4 = n8 - n6;
                            var absTmp2: Int;
                            var absTmp: Int = (diff4 < 0 ? -diff4 : diff4);
                            absTmp2 = Math.floor(absTmp);
                            var n15: Int;
                            n15 = Math.floor(diff3 / 2.0);
                            var n16: Int;
                            n16 = n6;
                            var n17: Int;
                            n17 = (n6 < n8 ? 1 : -1);
                            var flag12: Bool;
                            flag12 = true;
                            if (flag11) {
                                for (i in n5...n7 + 1) {
                                    var levelMap8: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                    var levelMap9: LevelMap;
                                    var flag13: Bool;
                                    if (!(n16 >= 0 && n16 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n16 >= 0 && n16 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n16 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n16 + i * levelMap8.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            levelMap9 = (owner7._level == null ? null : owner7._level.map);
                                            if (n16 >= 0 && n16 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n16 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n16, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag13 = n16 >= 0 && n16 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n16 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag13 = true;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    var flag14: Bool;
                                    if (!flag13) {
                                        var levelMap10: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var cellIdx: Int;
                                        cellIdx = n16 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag12 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n15 - absTmp2;
                                    n15 = diff;
                                    if (diff < 0) {
                                        n16 += n17;
                                        n15 += diff3;
                                    }
                                }
                            } else {
                                for (i2 in n5...n7 + 1) {
                                    var levelMap11: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                    var levelMap12: LevelMap;
                                    var flag15: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n16 >= 0 && n16 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n16 >= 0 && n16 < levelMap11.hei ? levelMap11.collisions[i2 + n16 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n16 * levelMap11.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            levelMap12 = (owner7._level == null ? null : owner7._level.map);
                                            if (i2 >= 0 && i2 < levelMap12.wid && n16 >= 0 && n16 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n16 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n16 + 1)) {
                                                        var rtIndex = n16 - 1;
                                                        flag15 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag15 = true;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    var flag16: Bool;
                                    if (!flag15) {
                                        var levelMap13: LevelMap = (owner7._level == null ? null : owner7._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n16 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag16 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag16 = true; } else { flag16 = false; }
                                        }
                                    } else {
                                        flag16 = true;
                                    }
                                    if (!flag16) {
                                        flag12 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n15 - absTmp2;
                                    n15 = diff;
                                    if (diff < 0) {
                                        n16 += n17;
                                        n15 += diff3;
                                    }
                                }
                            }
                            flag4 = flag12;
                        }
                    } else {
                        var n22: Int;
                        n22 = ownerCx;
                        var n23: Int;
                        n23 = ownerCenterCy;
                        var n24: Int;
                        n24 = eCx;
                        var n25: Int;
                        n25 = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner7.isPositionEmptyWithoutOneWay : owner7.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag4 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - ownerCenterCy;
                            var diff2: Int;
                            diff2 = eCx - ownerCx;
                            var flag17: Bool;
                            flag17 = ((diff < 0 ? -diff : diff)) > ((diff2 < 0 ? -diff2 : diff2));
                            if (flag17) {
                                n22 = ownerCenterCy;
                                n23 = ownerCx;
                                n24 = eCenterCy;
                                n25 = eCx;
                            }
                            if (n24 < n22) {
                                var tmpSwap: Int = n22;
                                n22 = n24;
                                n24 = tmpSwap;
                                tmpSwap = n23;
                                n23 = n25;
                                n25 = tmpSwap;
                            }
                            var diff3: Int;
                            diff3 = n24 - n22;
                            var diff4: Int;
                            diff4 = n25 - n23;
                            var absTmp3: Int;
                            var absTmp: Int = (diff4 < 0 ? -diff4 : diff4);
                            absTmp3 = Math.floor(absTmp);
                            var n30: Int;
                            n30 = Math.floor(diff3 / 2.0);
                            var n31: Int;
                            n31 = n23;
                            var n32: Int;
                            n32 = (n23 < n25 ? 1 : -1);
                            var flag18: Bool;
                            flag18 = true;
                            if (flag17) {
                                for (i3 in n22...n24 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n31, i3)) {
                                        flag18 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n30 - absTmp3;
                                    n30 = diff;
                                    if (diff < 0) {
                                        n31 += n32;
                                        n30 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n22...n24 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n31)) {
                                        flag18 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n30 - absTmp3;
                                    n30 = diff;
                                    if (diff < 0) {
                                        n31 += n32;
                                        n30 += diff3;
                                    }
                                }
                            }
                            flag4 = flag18;
                        }
                    }
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                var owner8: en.Hero;
                owner8 = this.owner;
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
        var flag: Bool;
        var xr: Float;
        var flag2: Bool;
        switch (cycle) {
            case 0:
                dist = 5;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner3: en.Hero = this.owner;
                flag = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag) {
                    var nextDist: Int;
                    nextDist = dist + 1;
                    for (x in 1...nextDist) {
                        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, (null : Null<Int>))) {
                            var owner4: en.Hero;
                            owner4 = this.owner;
                            var owner5: en.Hero;
                            owner5 = this.owner;
                            var fx2: Fx;
                            fx2 = this.owner._level.fx;
                            var cx3: Int;
                            cx3 = owner4.cx;
                            var cx4: Float;
                            cx4 = owner4.cx;
                            xr = owner4.xr;
                            var x2: Float;
                            x2 = (cx4 + xr) * 24.0 + this.owner.dir * 24 * x;
                            var cy2: Int;
                            cy2 = owner5.cy;
                            xr = owner5.cy;
                            var yr2: Float;
                            yr2 = owner5.yr;
                            xr += owner5.yr;
                            xr *= 24.0;
                            fx2.groundStones(x2, xr, null, 0.5);
                        }
                    }
                    if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, (null : Null<Int>))) {
                        var owner6: en.Hero;
                        owner6 = this.owner;
                        var owner7: en.Hero;
                        owner7 = this.owner;
                        this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * dist, (owner7.cy + owner7.yr) * 24.0, null, 1.0);
                    }
                }
            case 1:
                dist = 4;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner8: en.Hero = this.owner;
                flag2 = owner8._level != null && (owner8._level == null ? null : owner8._level.map) != null && ((owner8._level == null ? null : owner8._level.map).hasColl(owner8.cx, owner8.cy + 1) && owner8.yr >= (owner8._level == null ? null : owner8._level.map).getGroundYr(owner8.cx, owner8.cy, owner8.xr, owner8.yr) && owner8.dy == 0.0 || !owner8.ignoreSlopes && Math.abs(owner8.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner8._level == null ? null : owner8._level.map); var slopeX: Int = owner8.cx; var slopeY: Int = owner8.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag2 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, (null : Null<Int>))) {
                    var owner9: en.Hero;
                    owner9 = this.owner;
                    var owner10: en.Hero;
                    owner10 = this.owner;
                    this.owner._level.fx.groundStones((owner9.cx + owner9.xr) * 24.0 + this.owner.dir * 24 * dist, (owner10.cy + owner10.yr) * 24.0, null, 1.33);
                    var owner11: en.Hero;
                    owner11 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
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
                        var dirBump: Int;
                        dirBump = (this.owner.cx + 4 * this.owner.dir < e.cx ? 1 : -1);
                        var value2: Float;
                        value2 = 0.1 * dirBump;
                        if (e.life > 0 && !e.destroyed) {
                            var n2: Int;
                            n2 = (value2 > 0.0 ? 1 : -1);
                            var value3: Float;
                            value3 = 0.5 + (e.dx + e.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                            var absDiff: Float;
                            if (e.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var eCellX: Float;
                                eCellX = e.cx + e.xr;
                                var left: Int;
                                if (n2 == -1) {
                                    left = e.get_pf().left;
                                } else {
                                    var pf: Platform;
                                    pf = e.get_pf();
                                    left = pf.left + pf.wid - 1 + 1;
                                }
                                var diff: Float;
                                diff = eCellX - left;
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
            var owner2: en.Hero;
            owner2 = this.owner;
            var flag: Bool;
            if (owner2._level != null) {
                var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var cx2: Int;
                    cx2 = owner2.cx;
                    var belowOwnerCy: Int;
                    belowOwnerCy = owner2.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowOwnerCy)) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            if (owner2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner2._level.map;
                            }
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
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner4: en.Hero;
                owner4 = this.owner;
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
                    var n3: Int;
                    n3 = (value > 0.0 ? 1 : -1);
                    var value2: Float;
                    value2 = 0.5 + (e.dx + e.bdx + (value < 0.0 ? -value : value)) * 5.0;
                    var absDiff: Float;
                    if (e.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var eCellX: Float;
                        eCellX = e.cx + e.xr;
                        var left: Int;
                        if (n3 == -1) {
                            left = e.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = e.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = eCellX - left;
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
