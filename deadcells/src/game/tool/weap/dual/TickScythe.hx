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
        var var1: tool.Cooldown.Weapon;
        if ((this.combo : Int) % 2 != 0) {
            var1 = this.rightS;
        } else {
            var1 = this.leftS;
        }
        this.lastWeap = var1;
        var var19: Int = (this.combo : Int) % 3;
        this.lastWeap.set_cycle((var19 < 0 ? 0 : (var19 > 1 ? 1 : var19)));
        if (this.owner.weaponsManager.canUseWeapon(this.lastWeap, this.owner, this.item.posID, true, null) && this.lastWeap.tryToUse()) {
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
        var var5: { var inner: Int; @:optional var key: Null<Int>; } = cast {};
        var5.key = tool.Cooldown.Weapon.WEAPON_GLOW_KEY;
        var var12: Int;
        if (this.lastWeap.get_curSkillInf().glowColor == null) {
            var12 = 16777215;
        } else {
            var12 = cast(this.lastWeap.get_curSkillInf().glowColor, Int);
        }
        var5.inner = var12;
        colorsData.push(cast var5);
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
                                var cx2: Int;
                                cx2 = areaBisRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = areaBisRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = areaBisRelativeTo2.xr;
                                var var83: Float;
                                var83 = (cx3 + areaBisRelativeTo2.xr) * 24.0;
                                var areaBisRelativeTo: Entity;
                                areaBisRelativeTo = areaBis.relativeTo;
                                var14 = var83 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var92: Float;
                            var92 = (eCx2 + e.xr) * 24.0;
                            var eRadius: Float;
                            eRadius = e.radius;
                            var var94: Float;
                            var94 = var92 - e.radius;
                            var areaBisWidPx: Float;
                            areaBisWidPx = areaBis.widPx;
                            var var19: Bool;
                            if (var14 >= var94 - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var105: Float;
                                if (areaBis.relativeTo == null) {
                                    var105 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo3: Entity;
                                    areaBisRelativeTo3 = areaBis.relativeTo;
                                    var cx4: Int;
                                    cx4 = areaBisRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = areaBisRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = areaBisRelativeTo3.xr;
                                    var var112: Float;
                                    var112 = (cx5 + areaBisRelativeTo3.xr) * 24.0;
                                    var areaBisRelativeTo4: Entity;
                                    areaBisRelativeTo4 = areaBis.relativeTo;
                                    var105 = var112 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                var eCx3: Int;
                                eCx3 = e.cx;
                                var eCx4: Float;
                                eCx4 = e.cx;
                                var eXr2: Float;
                                eXr2 = e.xr;
                                var var123: Float;
                                var123 = (eCx4 + e.xr) * 24.0;
                                var eRadius2: Float;
                                eRadius2 = e.radius;
                                var var125: Float;
                                var125 = var123 + e.radius;
                                var areaBisWidPx2: Float;
                                areaBisWidPx2 = areaBis.widPx;
                                var19 = var105 < var125 + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var19 = false;
                            }
                            var var21: Bool;
                            if (var19) {
                                var var136: Float;
                                if (areaBis.relativeTo == null) {
                                    var136 = areaBis.y;
                                } else {
                                    var areaBisRelativeTo5: Entity;
                                    areaBisRelativeTo5 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo6: Entity;
                                        areaBisRelativeTo6 = areaBis.relativeTo;
                                        var cy2: Int;
                                        cy2 = areaBisRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = areaBisRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = areaBisRelativeTo6.yr;
                                        var var151: Float;
                                        var151 = (cy3 + areaBisRelativeTo6.yr) * 24.0;
                                        var areaBisRelativeTo7: Entity;
                                        areaBisRelativeTo7 = areaBis.relativeTo;
                                        var136 = var151 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo8: Entity;
                                        areaBisRelativeTo8 = areaBis.relativeTo;
                                        var cy4: Int;
                                        cy4 = areaBisRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = areaBisRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = areaBisRelativeTo8.yr;
                                        var var164: Float;
                                        var164 = (cy5 + areaBisRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = areaBisRelativeTo8.hei;
                                        var136 = var164 - areaBisRelativeTo8.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var var175: Float;
                                var175 = (eCy2 + e.yr) * 24.0;
                                var eHei: Float;
                                eHei = e.hei;
                                var var179: Float;
                                var179 = var175 - e.hei * 0.5;
                                var eHei2: Float;
                                eHei2 = e.hei;
                                var var183: Float;
                                var183 = var179 - e.hei * 0.5;
                                var areaBisWidPx3: Float;
                                areaBisWidPx3 = areaBis.widPx;
                                var21 = var136 >= var183 - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                var var195: Float;
                                if (areaBis.relativeTo == null) {
                                    var195 = areaBis.y;
                                } else {
                                    var areaBisRelativeTo9: Entity;
                                    areaBisRelativeTo9 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo10: Entity;
                                        areaBisRelativeTo10 = areaBis.relativeTo;
                                        var cy6: Int;
                                        cy6 = areaBisRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = areaBisRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = areaBisRelativeTo10.yr;
                                        var var211: Float;
                                        var211 = (cy7 + areaBisRelativeTo10.yr) * 24.0;
                                        var areaBisRelativeTo11: Entity;
                                        areaBisRelativeTo11 = areaBis.relativeTo;
                                        var195 = var211 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo12: Entity;
                                        areaBisRelativeTo12 = areaBis.relativeTo;
                                        var cy8: Int;
                                        cy8 = areaBisRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = areaBisRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = areaBisRelativeTo12.yr;
                                        var var224: Float;
                                        var224 = (cy9 + areaBisRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = areaBisRelativeTo12.hei;
                                        var195 = var224 - areaBisRelativeTo12.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy3: Int;
                                eCy3 = e.cy;
                                var eCy4: Float;
                                eCy4 = e.cy;
                                var eYr2: Float;
                                eYr2 = e.yr;
                                var var235: Float;
                                var235 = (eCy4 + e.yr) * 24.0;
                                var eHei3: Float;
                                eHei3 = e.hei;
                                var var239: Float;
                                var239 = var235 - e.hei * 0.5;
                                var eHei4: Float;
                                eHei4 = e.hei;
                                var var243: Float;
                                var243 = var239 + e.hei * 0.5;
                                var areaBisWidPx4: Float;
                                areaBisWidPx4 = areaBis.widPx;
                                areaHits = var195 < var243 + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                var cx6: Int;
                                cx6 = areaBisRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = areaBisRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = areaBisRelativeTo13.xr;
                                var var264: Float;
                                var264 = (cx7 + areaBisRelativeTo13.xr) * 24.0;
                                var areaBisRelativeTo14: Entity;
                                areaBisRelativeTo14 = areaBis.relativeTo;
                                var257 = var264 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var eCx5: Int;
                            eCx5 = e.cx;
                            var eCx6: Float;
                            eCx6 = e.cx;
                            var eXr3: Float;
                            eXr3 = e.xr;
                            var var275: Float;
                            var275 = (eCx6 + e.xr) * 24.0;
                            var eRadius3: Float;
                            eRadius3 = e.radius;
                            var var277: Float;
                            var277 = var275 - e.radius;
                            var areaBisWidPx5: Float;
                            areaBisWidPx5 = areaBis.widPx;
                            var var308: Bool;
                            if (var257 >= var277 - areaBis.widPx * 0.5) {
                                var var283: Float;
                                if (areaBis.relativeTo == null) {
                                    var283 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo15: Entity;
                                    areaBisRelativeTo15 = areaBis.relativeTo;
                                    var cx8: Int;
                                    cx8 = areaBisRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = areaBisRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = areaBisRelativeTo15.xr;
                                    var var290: Float;
                                    var290 = (cx9 + areaBisRelativeTo15.xr) * 24.0;
                                    var areaBisRelativeTo16: Entity;
                                    areaBisRelativeTo16 = areaBis.relativeTo;
                                    var283 = var290 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                var eCx7: Int;
                                eCx7 = e.cx;
                                var eCx8: Float;
                                eCx8 = e.cx;
                                var eXr4: Float;
                                eXr4 = e.xr;
                                var var301: Float;
                                var301 = (eCx8 + e.xr) * 24.0;
                                var eRadius4: Float;
                                eRadius4 = e.radius;
                                var var303: Float;
                                var303 = var301 + e.radius;
                                var areaBisWidPx6: Float;
                                areaBisWidPx6 = areaBis.widPx;
                                var308 = var283 < var303 + areaBis.widPx * 0.5;
                            } else {
                                var308 = false;
                            }
                            var var363: Bool;
                            if (var308) {
                                var var310: Float;
                                if (areaBis.relativeTo == null) {
                                    var310 = areaBis.y;
                                } else {
                                    var areaBisRelativeTo17: Entity;
                                    areaBisRelativeTo17 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo18: Entity;
                                        areaBisRelativeTo18 = areaBis.relativeTo;
                                        var cy10: Int;
                                        cy10 = areaBisRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = areaBisRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = areaBisRelativeTo18.yr;
                                        var var326: Float;
                                        var326 = (cy11 + areaBisRelativeTo18.yr) * 24.0;
                                        var areaBisRelativeTo19: Entity;
                                        areaBisRelativeTo19 = areaBis.relativeTo;
                                        var310 = var326 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo20: Entity;
                                        areaBisRelativeTo20 = areaBis.relativeTo;
                                        var cy12: Int;
                                        cy12 = areaBisRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = areaBisRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = areaBisRelativeTo20.yr;
                                        var var339: Float;
                                        var339 = (cy13 + areaBisRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = areaBisRelativeTo20.hei;
                                        var310 = var339 - areaBisRelativeTo20.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy5: Int;
                                eCy5 = e.cy;
                                var eCy6: Float;
                                eCy6 = e.cy;
                                var eYr3: Float;
                                eYr3 = e.yr;
                                var var350: Float;
                                var350 = (eCy6 + e.yr) * 24.0;
                                var eHei5: Float;
                                eHei5 = e.hei;
                                var var354: Float;
                                var354 = var350 - e.hei * 0.5;
                                var eHei6: Float;
                                eHei6 = e.hei;
                                var var358: Float;
                                var358 = var354 - e.hei * 0.5;
                                var areaBisHeiPx: Float;
                                areaBisHeiPx = areaBis.heiPx;
                                var363 = var310 >= var358 - areaBis.heiPx * 0.5;
                            } else {
                                var363 = false;
                            }
                            if (var363) {
                                var var365: Float;
                                if (areaBis.relativeTo == null) {
                                    var365 = areaBis.y;
                                } else {
                                    var areaBisRelativeTo21: Entity;
                                    areaBisRelativeTo21 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo22: Entity;
                                        areaBisRelativeTo22 = areaBis.relativeTo;
                                        var cy14: Int;
                                        cy14 = areaBisRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = areaBisRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = areaBisRelativeTo22.yr;
                                        var var381: Float;
                                        var381 = (cy15 + areaBisRelativeTo22.yr) * 24.0;
                                        var areaBisRelativeTo23: Entity;
                                        areaBisRelativeTo23 = areaBis.relativeTo;
                                        var365 = var381 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo24: Entity;
                                        areaBisRelativeTo24 = areaBis.relativeTo;
                                        var cy16: Int;
                                        cy16 = areaBisRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = areaBisRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = areaBisRelativeTo24.yr;
                                        var var394: Float;
                                        var394 = (cy17 + areaBisRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = areaBisRelativeTo24.hei;
                                        var365 = var394 - areaBisRelativeTo24.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy7: Int;
                                eCy7 = e.cy;
                                var eCy8: Float;
                                eCy8 = e.cy;
                                var eYr4: Float;
                                eYr4 = e.yr;
                                var var405: Float;
                                var405 = (eCy8 + e.yr) * 24.0;
                                var eHei7: Float;
                                eHei7 = e.hei;
                                var var409: Float;
                                var409 = var405 - e.hei * 0.5;
                                var eHei8: Float;
                                eHei8 = e.hei;
                                var var413: Float;
                                var413 = var409 + e.hei * 0.5;
                                var areaBisHeiPx2: Float;
                                areaBisHeiPx2 = areaBis.heiPx;
                                areaHits = var365 < var413 + areaBis.heiPx * 0.5;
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
                                var cx10: Int;
                                cx10 = areaBisRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = areaBisRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = areaBisRelativeTo25.xr;
                                var var427: Float;
                                var427 = cx11 + areaBisRelativeTo25.xr;
                                var areaBisRelativeTo26: Entity;
                                areaBisRelativeTo26 = areaBis.relativeTo;
                                var13 = var427 * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var var438: Float;
                            if (areaBis.relativeTo == null) {
                                var438 = areaBis.y;
                            } else {
                                var areaBisRelativeTo27: Entity;
                                areaBisRelativeTo27 = areaBis.relativeTo;
                                if (areaBis.relativeTo.affects[0].length > 0) {
                                    var areaBisRelativeTo28: Entity;
                                    areaBisRelativeTo28 = areaBis.relativeTo;
                                    var cy18: Int;
                                    cy18 = areaBisRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = areaBisRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = areaBisRelativeTo28.yr;
                                    var var452: Float;
                                    var452 = cy19 + areaBisRelativeTo28.yr;
                                    var areaBisRelativeTo29: Entity;
                                    areaBisRelativeTo29 = areaBis.relativeTo;
                                    var438 = var452 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                } else {
                                    var areaBisRelativeTo30: Entity;
                                    areaBisRelativeTo30 = areaBis.relativeTo;
                                    var cy20: Int;
                                    cy20 = areaBisRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = areaBisRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = areaBisRelativeTo30.yr;
                                    var var466: Float;
                                    var466 = cy21 + areaBisRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = areaBisRelativeTo30.hei;
                                    var438 = var466 * 24.0 - areaBisRelativeTo30.hei * 0.5 + areaBis.y;
                                }
                            }
                            var eCx9: Int;
                            eCx9 = e.cx;
                            var eCx10: Float;
                            eCx10 = e.cx;
                            var eXr5: Float;
                            eXr5 = e.xr;
                            var var480: Float;
                            var480 = (eCx10 + e.xr) * 24.0;
                            var eCy9: Int;
                            eCy9 = e.cy;
                            var eCy10: Float;
                            eCy10 = e.cy;
                            var eYr5: Float;
                            eYr5 = e.yr;
                            var var486: Float;
                            var486 = (eCy10 + e.yr) * 24.0;
                            var eHei9: Float;
                            eHei9 = e.hei;
                            var var490: Float;
                            var490 = var486 - e.hei * 0.5;
                            var areaBisWidPx7: Float;
                            areaBisWidPx7 = areaBis.widPx;
                            var var503: Float;
                            var503 = areaBis.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius5: Float;
                            eRadius5 = e.radius;
                            var var505: Float;
                            var505 = var503 + e.radius;
                            var areaBisWidPx8: Float;
                            areaBisWidPx8 = areaBis.widPx;
                            var var507: Float;
                            var507 = areaBis.widPx / 24.0;
                            var eRadius6: Float;
                            eRadius6 = e.radius;
                            areaHits = (var13 - var480) * (var13 - var480) + (var438 - var490) * (var438 - var490) <= var505 * (var507 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var518: Float;
                            if (areaBis.relativeTo == null) {
                                var518 = areaBis.x;
                            } else {
                                var areaBisRelativeTo31: Entity;
                                areaBisRelativeTo31 = areaBis.relativeTo;
                                var cx12: Int;
                                cx12 = areaBisRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = areaBisRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = areaBisRelativeTo31.xr;
                                var var523: Float;
                                var523 = cx13 + areaBisRelativeTo31.xr;
                                var areaBisRelativeTo32: Entity;
                                areaBisRelativeTo32 = areaBis.relativeTo;
                                var518 = var523 * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            var eCx11: Int;
                            eCx11 = e.cx;
                            var eCx12: Float;
                            eCx12 = e.cx;
                            var eXr6: Float;
                            eXr6 = e.xr;
                            var var537: Float;
                            var537 = (eCx12 + e.xr) * 24.0;
                            var areaBisWidPx9: Float;
                            areaBisWidPx9 = areaBis.widPx;
                            var var541: Float;
                            var541 = var518 - areaBis.widPx * 0.5;
                            var eRadius7: Float;
                            eRadius7 = e.radius;
                            var var576: Bool;
                            if (var537 >= var541 - e.radius * 0.75) {
                                var var548: Float;
                                if (areaBis.relativeTo == null) {
                                    var548 = areaBis.x;
                                } else {
                                    var areaBisRelativeTo33: Entity;
                                    areaBisRelativeTo33 = areaBis.relativeTo;
                                    var cx14: Int;
                                    cx14 = areaBisRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = areaBisRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = areaBisRelativeTo33.xr;
                                    var var553: Float;
                                    var553 = cx15 + areaBisRelativeTo33.xr;
                                    var areaBisRelativeTo34: Entity;
                                    areaBisRelativeTo34 = areaBis.relativeTo;
                                    var548 = var553 * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                var eCx13: Int;
                                eCx13 = e.cx;
                                var eCx14: Float;
                                eCx14 = e.cx;
                                var eXr7: Float;
                                eXr7 = e.xr;
                                var var565: Float;
                                var565 = eCx14 + e.xr;
                                var areaBisWidPx10: Float;
                                areaBisWidPx10 = areaBis.widPx;
                                var var571: Float;
                                var571 = var548 + areaBis.widPx * 0.5;
                                var eRadius8: Float;
                                eRadius8 = e.radius;
                                var576 = var565 * 24.0 < var571 + e.radius * 0.75;
                            } else {
                                var576 = false;
                            }
                            var var634: Bool;
                            if (var576) {
                                var var579: Float;
                                if (areaBis.relativeTo == null) {
                                    var579 = areaBis.y;
                                } else {
                                    var areaBisRelativeTo35: Entity;
                                    areaBisRelativeTo35 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo36: Entity;
                                        areaBisRelativeTo36 = areaBis.relativeTo;
                                        var cy22: Int;
                                        cy22 = areaBisRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = areaBisRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = areaBisRelativeTo36.yr;
                                        var var593: Float;
                                        var593 = cy23 + areaBisRelativeTo36.yr;
                                        var areaBisRelativeTo37: Entity;
                                        areaBisRelativeTo37 = areaBis.relativeTo;
                                        var579 = var593 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo38: Entity;
                                        areaBisRelativeTo38 = areaBis.relativeTo;
                                        var cy24: Int;
                                        cy24 = areaBisRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = areaBisRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = areaBisRelativeTo38.yr;
                                        var var607: Float;
                                        var607 = cy25 + areaBisRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = areaBisRelativeTo38.hei;
                                        var579 = var607 * 24.0 - areaBisRelativeTo38.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy11: Int;
                                eCy11 = e.cy;
                                var eCy12: Float;
                                eCy12 = e.cy;
                                var eYr6: Float;
                                eYr6 = e.yr;
                                var var621: Float;
                                var621 = (eCy12 + e.yr) * 24.0;
                                var eHei10: Float;
                                eHei10 = e.hei;
                                var var625: Float;
                                var625 = var621 - e.hei * 0.5;
                                var areaBisHeiPx3: Float;
                                areaBisHeiPx3 = areaBis.heiPx;
                                var var629: Float;
                                var629 = var579 - areaBis.heiPx * 0.5;
                                var eRadius9: Float;
                                eRadius9 = e.radius;
                                var634 = var625 >= var629 - e.radius * 0.75;
                            } else {
                                var634 = false;
                            }
                            if (var634) {
                                var var637: Float;
                                if (areaBis.relativeTo == null) {
                                    var637 = areaBis.y;
                                } else {
                                    var areaBisRelativeTo39: Entity;
                                    areaBisRelativeTo39 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        var areaBisRelativeTo40: Entity;
                                        areaBisRelativeTo40 = areaBis.relativeTo;
                                        var cy26: Int;
                                        cy26 = areaBisRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = areaBisRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = areaBisRelativeTo40.yr;
                                        var var651: Float;
                                        var651 = cy27 + areaBisRelativeTo40.yr;
                                        var areaBisRelativeTo41: Entity;
                                        areaBisRelativeTo41 = areaBis.relativeTo;
                                        var637 = var651 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        var areaBisRelativeTo42: Entity;
                                        areaBisRelativeTo42 = areaBis.relativeTo;
                                        var cy28: Int;
                                        cy28 = areaBisRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = areaBisRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = areaBisRelativeTo42.yr;
                                        var var665: Float;
                                        var665 = cy29 + areaBisRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = areaBisRelativeTo42.hei;
                                        var637 = var665 * 24.0 - areaBisRelativeTo42.hei * 0.5 + areaBis.y;
                                    }
                                }
                                var eCy13: Int;
                                eCy13 = e.cy;
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var eYr7: Float;
                                eYr7 = e.yr;
                                var var679: Float;
                                var679 = (eCy14 + e.yr) * 24.0;
                                var eHei11: Float;
                                eHei11 = e.hei;
                                var var683: Float;
                                var683 = var679 - e.hei * 0.5;
                                var areaBisHeiPx4: Float;
                                areaBisHeiPx4 = areaBis.heiPx;
                                var var687: Float;
                                var687 = var637 + areaBis.heiPx * 0.5;
                                var eRadius10: Float;
                                eRadius10 = e.radius;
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
        var var719: Bool;
        if (var702 && areaHits && e.canBeHit()) {
            var map2: LevelMap = this.owner._level.map;
            var eCx15: Int = e.cx;
            var eCy15: Int = e.cy;
            var719 = eCx15 < 0 || eCx15 >= map2.wid || eCy15 < 0 || eCy15 >= map2.hei || map2.collisions[eCx15 + eCy15 * map2.wid] & 1 != 0;
        } else {
            return false;
        }
        var owner3: en.Hero;
        var var721: Bool;
        var var32: Null<Int>;
        var var722: Entity;
        var var35: Bool;
        if (!var719) {
            owner3 = this.owner;
            var721 = false;
            var32 = null;
            var722 = owner3;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var35 = false;
            } else {
                var var28: LevelMap;
                if (owner3._level == null) {
                    var28 = null;
                } else {
                    var28 = owner3._level.map;
                }
                var eCx16: Int;
                eCx16 = e.cx;
                var eCy16: Int;
                eCy16 = e.cy;
                var35 = eCx16 < 0 || eCx16 >= var28.wid || eCy16 < 0 || eCy16 >= var28.hei || var28.collisions[eCx16 + eCy16 * var28.wid] & 1 != 0;
            }
        } else {
            return true;
        }
        if (var35) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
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
            var var802: LevelMap;
            if (owner3._level == null) {
                var802 = null;
            } else {
                var802 = owner3._level.map;
            }
            var var37: LevelMap;
            var var49: Bool;
            if (var764 >= 0 && var764 < var802.wid && var777 >= 0 && var777 < var802.hei) {
                if (var764 < 0 || var764 >= var802.wid || var777 < 0 || var777 >= var802.hei || var802.collisions[var764 + var777 * var802.wid] & 1 != 0 && var802.collisions[var764 + var777 * var802.wid] & 4 == 0) {
                    if (var721) {
                        if (owner3._level == null) {
                            var37 = null;
                        } else {
                            var37 = owner3._level.map;
                        }
                        if (var764 >= 0 && var764 < var37.wid && var777 >= 0 && var777 < var37.hei) {
                            if (var37.collisions[var764 + var777 * var37.wid] & 8 != 0) {
                                if (var764 < 0 || var764 >= var37.wid || var777 + 1 < 0 || var777 + 1 >= var37.hei || var37.collisions[var764 + (var777 + 1) * var37.wid] & 1 != 0) {
                                    var49 = var764 >= 0 && var764 < var37.wid && var777 - 1 >= 0 && var777 - 1 < var37.hei && var37.collisions[var764 + (var777 - 1) * var37.wid] & 512 != 0;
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
                            if (var764 < 0 || var764 >= var37.wid || var777 + 1 < 0 || var777 + 1 >= var37.hei || var37.collisions[var764 + (var777 + 1) * var37.wid] & 1 != 0) {
                                var49 = var764 >= 0 && var764 < var37.wid && var777 - 1 >= 0 && var777 - 1 < var37.hei && var37.collisions[var764 + (var777 - 1) * var37.wid] & 512 != 0;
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
                var var888: LevelMap;
                if (owner3._level == null) {
                    var888 = null;
                } else {
                    var888 = owner3._level.map;
                }
                var var890: Int;
                var890 = cast(var32, Int);
                var var893: Int;
                var893 = var764 + var777 * var888.wid;
                if (var893 >= var888.fastSpots.length) {
                    var51 = false;
                } else {
                    var var52: SpotFlags;
                    var52 = var888.fastSpots[var893];
                    if (var52 != null) {
                        var var901: Int;
                        if (var890 > 31) {
                            var901 = var52.high;
                        } else {
                            var901 = var52.low;
                        }
                        var51 = var901 & 1 << var890 != 0;
                    } else {
                        var51 = false;
                    }
                }
            } else {
                var51 = true;
            }
            var var1017: Bool;
            if (var51) {
                var var907: LevelMap;
                if (owner3._level == null) {
                    var907 = null;
                } else {
                    var907 = owner3._level.map;
                }
                var var47: LevelMap;
                var var53: Bool;
                if (var786 >= 0 && var786 < var907.wid && var799 >= 0 && var799 < var907.hei) {
                    if (var786 < 0 || var786 >= var907.wid || var799 < 0 || var799 >= var907.hei || var907.collisions[var786 + var799 * var907.wid] & 1 != 0 && var907.collisions[var786 + var799 * var907.wid] & 4 == 0) {
                        if (var721) {
                            if (owner3._level == null) {
                                var47 = null;
                            } else {
                                var47 = owner3._level.map;
                            }
                            if (var786 >= 0 && var786 < var47.wid && var799 >= 0 && var799 < var47.hei) {
                                if (var47.collisions[var786 + var799 * var47.wid] & 8 != 0) {
                                    if (var786 < 0 || var786 >= var47.wid || var799 + 1 < 0 || var799 + 1 >= var47.hei || var47.collisions[var786 + (var799 + 1) * var47.wid] & 1 != 0) {
                                        var53 = var786 >= 0 && var786 < var47.wid && var799 - 1 >= 0 && var799 - 1 < var47.hei && var47.collisions[var786 + (var799 - 1) * var47.wid] & 512 != 0;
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
                } else {
                    if (var721) {
                        if (owner3._level == null) {
                            var47 = null;
                        } else {
                            var47 = owner3._level.map;
                        }
                        if (var786 >= 0 && var786 < var47.wid && var799 >= 0 && var799 < var47.hei) {
                            if (var47.collisions[var786 + var799 * var47.wid] & 8 != 0) {
                                if (var786 < 0 || var786 >= var47.wid || var799 + 1 < 0 || var799 + 1 >= var47.hei || var47.collisions[var786 + (var799 + 1) * var47.wid] & 1 != 0) {
                                    var53 = var786 >= 0 && var786 < var47.wid && var799 - 1 >= 0 && var799 - 1 < var47.hei && var47.collisions[var786 + (var799 - 1) * var47.wid] & 512 != 0;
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
                }
                var var54: Bool;
                if (!var53) {
                    var var998: LevelMap;
                    if (owner3._level == null) {
                        var998 = null;
                    } else {
                        var998 = owner3._level.map;
                    }
                    var var1000: Int;
                    var1000 = cast(var32, Int);
                    var var1003: Int;
                    var1003 = var786 + var799 * var998.wid;
                    if (var1003 >= var998.fastSpots.length) {
                        var54 = false;
                    } else {
                        var var1008: SpotFlags;
                        var1008 = var998.fastSpots[var1003];
                        if (var1008 != null) {
                            var var1012: Int;
                            if (var1000 > 31) {
                                var1012 = var1008.high;
                            } else {
                                var1012 = var1008.low;
                            }
                            var54 = var1012 & 1 << var1000 != 0;
                        } else {
                            var54 = false;
                        }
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
            if (var1023 > var1025) {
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
            var var1032: Int = Math.floor((var43 - var41 < 0 ? -var1030 : var1030));
            var var1036: Int = Math.floor(var1029 / 2.0);
            var var58: Int = var41;
            var var59: Int = (var41 < var43 ? 1 : -1);
            var var1037: Bool = true;
            if (var1026) {
                var var61: Int;
                var61 = var42 + 1;
                for (var1038 in var800...var61) {
                    var var1040: LevelMap;
                    if (var722._level == null) {
                        var1040 = null;
                    } else {
                        var1040 = var722._level.map;
                    }
                    var var1073: LevelMap;
                    var var1079: Array<Int>;
                    var var1080: Int;
                    var var1082: Int;
                    var var1084: Int;
                    var var67: Bool;
                    if (var58 >= 0 && var58 < var1040.wid && var1038 >= 0 && var1038 < var1040.hei) {
                        var var1059: Bool;
                        if (var58 >= 0 && var58 < var1040.wid && var1038 >= 0 && var1038 < var1040.hei) {
                            var wid2: Int;
                            wid2 = var1040.wid;
                            var1059 = var1040.collisions[var58 + var1038 * var1040.wid] & 1 != 0;
                        } else {
                            var1059 = true;
                        }
                        if (var1059) {
                            var wid3: Int;
                            wid3 = var1040.wid;
                            if (var1040.collisions[var58 + var1038 * var1040.wid] & 4 == 0) {
                                if (var721) {
                                    if (var722._level == null) {
                                        var1073 = null;
                                    } else {
                                        var1073 = var722._level.map;
                                    }
                                    if (var58 >= 0 && var58 < var1073.wid && var1038 >= 0 && var1038 < var1073.hei) {
                                        var1079 = var1073.collisions;
                                        var1080 = var1073.wid;
                                        var1082 = var58 + var1038 * var1080;
                                        var1084 = var1079[var1082];
                                        if (var1084 & 8 != 0) {
                                            if (var58 < 0 || var58 >= var1073.wid || var1038 + 1 < 0 || var1038 + 1 >= var1073.hei || var1073.collisions[var58 + (var1038 + 1) * var1073.wid] & 1 != 0) {
                                                var67 = var58 >= 0 && var58 < var1073.wid && var1038 - 1 >= 0 && var1038 - 1 < var1073.hei && var1073.collisions[var58 + (var1038 - 1) * var1073.wid] & 512 != 0;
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
                        } else {
                            var67 = true;
                        }
                    } else {
                        if (var721) {
                            if (var722._level == null) {
                                var1073 = null;
                            } else {
                                var1073 = var722._level.map;
                            }
                            if (var58 >= 0 && var58 < var1073.wid && var1038 >= 0 && var1038 < var1073.hei) {
                                var1079 = var1073.collisions;
                                var1080 = var1073.wid;
                                var1082 = var58 + var1038 * var1080;
                                var1084 = var1079[var1082];
                                if (var1084 & 8 != 0) {
                                    if (var58 < 0 || var58 >= var1073.wid || var1038 + 1 < 0 || var1038 + 1 >= var1073.hei || var1073.collisions[var58 + (var1038 + 1) * var1073.wid] & 1 != 0) {
                                        var67 = var58 >= 0 && var58 < var1073.wid && var1038 - 1 >= 0 && var1038 - 1 < var1073.hei && var1073.collisions[var58 + (var1038 - 1) * var1073.wid] & 512 != 0;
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
                    }
                    var var69: Bool;
                    if (!var67) {
                        var var1127: LevelMap;
                        if (var722._level == null) {
                            var1127 = null;
                        } else {
                            var1127 = var722._level.map;
                        }
                        var var1129: Int;
                        var1129 = cast(var32, Int);
                        var wid4: Int;
                        wid4 = var1127.wid;
                        var var1132: Int;
                        var1132 = var58 + var1038 * var1127.wid;
                        if (var1132 >= var1127.fastSpots.length) {
                            var69 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            fastSpots2 = cast var1127.fastSpots;
                            var var1137: SpotFlags;
                            var1137 = var1127.fastSpots[var1132];
                            if (var1137 != null) {
                                var var1141: Int;
                                if (var1129 > 31) {
                                    var1141 = var1137.high;
                                } else {
                                    var1141 = var1137.low;
                                }
                                var69 = var1141 & 1 << var1129 != 0;
                            } else {
                                var69 = false;
                            }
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
                var var1153: Int;
                var1153 = var42 + 1;
                for (var1154 in var800...var1153) {
                    var var1156: LevelMap;
                    if (var722._level == null) {
                        var1156 = null;
                    } else {
                        var1156 = var722._level.map;
                    }
                    var var1192: LevelMap;
                    var var1198: Array<Int>;
                    var var1199: Int;
                    var var1201: Int;
                    var var1203: Int;
                    var var1247: Bool;
                    if (var1154 >= 0 && var1154 < var1156.wid && var58 >= 0 && var58 < var1156.hei) {
                        var var1178: Bool;
                        if (var1154 >= 0 && var1154 < var1156.wid && var58 >= 0 && var58 < var1156.hei) {
                            var wid5: Int;
                            wid5 = var1156.wid;
                            var1178 = var1156.collisions[var1154 + var58 * var1156.wid] & 1 != 0;
                        } else {
                            var1178 = true;
                        }
                        if (var1178) {
                            var wid6: Int;
                            wid6 = var1156.wid;
                            if (var1156.collisions[var1154 + var58 * var1156.wid] & 4 == 0) {
                                if (var721) {
                                    if (var722._level == null) {
                                        var1192 = null;
                                    } else {
                                        var1192 = var722._level.map;
                                    }
                                    if (var1154 >= 0 && var1154 < var1192.wid && var58 >= 0 && var58 < var1192.hei) {
                                        var1198 = var1192.collisions;
                                        var1199 = var1192.wid;
                                        var1201 = var1154 + var58 * var1199;
                                        var1203 = var1198[var1201];
                                        if (var1203 & 8 != 0) {
                                            if (var1154 < 0 || var1154 >= var1192.wid || var58 + 1 < 0 || var58 + 1 >= var1192.hei || var1192.collisions[var1154 + (var58 + 1) * var1192.wid] & 1 != 0) {
                                                var1247 = var1154 >= 0 && var1154 < var1192.wid && var58 - 1 >= 0 && var58 - 1 < var1192.hei && var1192.collisions[var1154 + (var58 - 1) * var1192.wid] & 512 != 0;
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
                        } else {
                            var1247 = true;
                        }
                    } else {
                        if (var721) {
                            if (var722._level == null) {
                                var1192 = null;
                            } else {
                                var1192 = var722._level.map;
                            }
                            if (var1154 >= 0 && var1154 < var1192.wid && var58 >= 0 && var58 < var1192.hei) {
                                var1198 = var1192.collisions;
                                var1199 = var1192.wid;
                                var1201 = var1154 + var58 * var1199;
                                var1203 = var1198[var1201];
                                if (var1203 & 8 != 0) {
                                    if (var1154 < 0 || var1154 >= var1192.wid || var58 + 1 < 0 || var58 + 1 >= var1192.hei || var1192.collisions[var1154 + (var58 + 1) * var1192.wid] & 1 != 0) {
                                        var1247 = var1154 >= 0 && var1154 < var1192.wid && var58 - 1 >= 0 && var58 - 1 < var1192.hei && var1192.collisions[var1154 + (var58 - 1) * var1192.wid] & 512 != 0;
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
                    }
                    var var1257: Bool;
                    if (!var1247) {
                        var var1249: LevelMap;
                        if (var722._level == null) {
                            var1249 = null;
                        } else {
                            var1249 = var722._level.map;
                        }
                        var var1251: Int;
                        var1251 = cast(var32, Int);
                        var wid7: Int;
                        wid7 = var1249.wid;
                        var var1254: Int;
                        var1254 = var1154 + var58 * var1249.wid;
                        if (var1254 >= var1249.fastSpots.length) {
                            var1257 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            fastSpots3 = cast var1249.fastSpots;
                            var var1260: SpotFlags;
                            var1260 = var1249.fastSpots[var1254];
                            if (var1260 != null) {
                                var var1264: Int;
                                if (var1251 > 31) {
                                    var1264 = var1260.high;
                                } else {
                                    var1264 = var1260.low;
                                }
                                var1257 = var1264 & 1 << var1251 != 0;
                            } else {
                                var1257 = false;
                            }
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
        var var70: ((Int, Int) -> Bool);
        if (var721) {
            var70 = owner3.isPositionEmptyWithoutOneWay;
        } else {
            var70 = owner3.isPositionEmpty;
        }
        var var1282: Int;
        var var1284: Int;
        if (var70(var764, var777) && var70(var786, var799)) {
            var var1281: Int = var799 - var777;
            var1282 = var786 - var764;
            var1284 = (var1281 < 0 ? -var1281 : var1281);
        } else {
            return false;
        }
        var var1286: Int = (var1282 < 0 ? -var1282 : var1282);
        var var1287: Bool = var1284 > var1286;
        if (var1284 > var1286) {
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
        var var1295: Int = Math.floor((var1277 - var1275 < 0 ? -var1291 : var1291));
        var var1299: Int = Math.floor(var1290 / 2.0);
        var var1300: Int = var1275;
        var var1301: Int = (var1275 < var1277 ? 1 : -1);
        var var1302: Bool = true;
        if (var1287) {
            var var1305: Int = var1276 + 1;
            for (var1306 in var1274...var1305) {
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
            var var1315: Int = var1276 + 1;
            for (var1316 in var1274...var1315) {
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
                owner2.bump(var32, 0.0, true);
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
        var fx2: Fx = this.owner._level.fx;
        var var89: Float = e.cx + e.xr;
        var var99: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        var propsDistance: Float = cast(this.itemInf.props.distance, Float);
        var var101: Int;
        if (e == null) {
            var101 = owner2.dir;
        } else {
            var101 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        fx2.dispShockWaveDir(var89 * 24.0, var99, propsDistance, var101, null, null, null);
        var owner5: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        var fx3: Fx = this.owner._level.fx;
        var var119: Float = e.cx + e.xr;
        var var131: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        var var132: Int;
        if (e == null) {
            var132 = owner5.dir;
        } else {
            var132 = ((e.cx + e.xr) * 24.0 < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1);
        }
        var var148: Float = var131 + var132 * e.radius;
        var var149: Int;
        if (e == null) {
            var149 = owner3.dir;
        } else {
            var149 = ((e.cx + e.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
        }
        fx3.hitLines(var119 * 24.0, var148, var149, cast(super.get_curSkillInf().glowColor, Int), null);
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var36: Bool;
            if (e != e2) {
                var owner6: en.Hero;
                owner6 = this.owner;
                var var169: Int;
                if (e2 == null) {
                    var169 = e.dir;
                } else {
                    var eCx: Int;
                    eCx = e.cx;
                    var eCx2: Float;
                    eCx2 = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var var173: Float;
                    var173 = eCx2 + e.xr;
                    var e2Cx: Int;
                    e2Cx = e2.cx;
                    var e2Cx2: Float;
                    e2Cx2 = e2.cx;
                    var e2Xr: Float;
                    e2Xr = e2.xr;
                    var169 = ((e2Cx2 + e2.xr) * 24.0 < var173 * 24.0 ? -1 : 1);
                }
                var var182: Int;
                if (e == null) {
                    var182 = owner6.dir;
                } else {
                    var cx2: Int;
                    cx2 = owner6.cx;
                    var cx3: Float;
                    cx3 = owner6.cx;
                    var xr2: Float;
                    xr2 = owner6.xr;
                    var var186: Float;
                    var186 = cx3 + owner6.xr;
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCx4: Float;
                    eCx4 = e.cx;
                    var eXr2: Float;
                    eXr2 = e.xr;
                    var182 = ((eCx4 + e.xr) * 24.0 < var186 * 24.0 ? -1 : 1);
                }
                var36 = var169 == var182;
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
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr3: Float;
                        eXr3 = e.xr;
                        var var203: Float;
                        var203 = eCx6 + e.xr;
                        var e2Cx3: Int;
                        e2Cx3 = e2.cx;
                        var e2Cx4: Float;
                        e2Cx4 = e2.cx;
                        var e2Xr2: Float;
                        e2Xr2 = e2.xr;
                        var var208: Float;
                        var208 = var203 - (e2Cx4 + e2.xr);
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var212: Float;
                        var212 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var214: Float;
                        var214 = var212 - 0.020833333333333332 * e.hei;
                        var e2Cy: Int;
                        e2Cy = e2.cy;
                        var e2Cy2: Float;
                        e2Cy2 = e2.cy;
                        var e2Yr: Float;
                        e2Yr = e2.yr;
                        var var218: Float;
                        var218 = e2Cy2 + e2.yr;
                        var e2Hei: Float;
                        e2Hei = e2.hei;
                        var var220: Float;
                        var220 = var218 - 0.020833333333333332 * e2.hei;
                        var198 = var208 * var208 + (var214 - var220) * (var214 - var220);
                    }
                    var196 = Math.sqrt(var198);
                }
                var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                itemInf2 = this.itemInf;
                var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps = this.itemInf.props;
                var distance2: Null<Float>;
                distance2 = itemInfProps.distance;
                var40 = var196 <= cast(itemInfProps.distance, Float);
            } else {
                var40 = false;
            }
            var var41: Bool;
            if (var40) {
                var e2Cy3: Int;
                e2Cy3 = e2.cy;
                var var233: Float;
                var233 = e.cy - e2.cy;
                var41 = (var233 < 0.0 ? -var233 : var233) <= 2.0;
            } else {
                var41 = false;
            }
            var var270: Bool;
            if (var41 && e2.canBeHitBy(this.owner)) {
                var owner7: en.Hero;
                owner7 = this.owner;
                var var46: Bool;
                if (!Std.is(e2, en.inter.Door) && !Std.is(e2, en.active.EtheralDoorSocle)) {
                    var46 = false;
                } else {
                    var var45: LevelMap;
                    if (owner7._level == null) {
                        var45 = null;
                    } else {
                        var45 = owner7._level.map;
                    }
                    var e2Cx5: Int;
                    e2Cx5 = e2.cx;
                    var e2Cy4: Int;
                    e2Cy4 = e2.cy;
                    if (e2Cx5 >= 0 && e2Cx5 < var45.wid && e2Cy4 >= 0 && e2Cy4 < var45.hei) {
                        var wid2: Int;
                        wid2 = var45.wid;
                        var46 = var45.collisions[e2Cx5 + e2Cy4 * var45.wid] & 1 != 0;
                    } else {
                        var46 = true;
                    }
                }
                if (var46) {
                    var e2Cx6: Int;
                    e2Cx6 = e2.cx;
                    var var260: Int;
                    var260 = e2.cx - 1;
                    var e2Cy5: Int;
                    e2Cy5 = e2.cy;
                    var270 = owner7.sightCheckCase(var260, e2.cy, false, null) || owner7.sightCheckCase(e2.cx + 1, e2.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = owner7.cx;
                    var cx5: Float;
                    cx5 = owner7.cx;
                    var xr3: Float;
                    xr3 = owner7.xr;
                    var var279: Int;
                    var279 = Std.int((cx5 + owner7.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = owner7.cy;
                    var cy3: Float;
                    cy3 = owner7.cy;
                    var yr2: Float;
                    yr2 = owner7.yr;
                    var var285: Float;
                    var285 = (cy3 + owner7.yr) * 24.0;
                    var hei2: Float;
                    hei2 = owner7.hei;
                    var var292: Int;
                    var292 = Std.int((var285 - owner7.hei * 0.5) / 24.0);
                    var e2Cx7: Int;
                    e2Cx7 = e2.cx;
                    var e2Cx8: Float;
                    e2Cx8 = e2.cx;
                    var e2Xr3: Float;
                    e2Xr3 = e2.xr;
                    var var301: Int;
                    var301 = Std.int((e2Cx8 + e2.xr) * 24.0 / 24.0);
                    var e2Cy6: Int;
                    e2Cy6 = e2.cy;
                    var e2Cy7: Float;
                    e2Cy7 = e2.cy;
                    var e2Yr2: Float;
                    e2Yr2 = e2.yr;
                    var var307: Float;
                    var307 = (e2Cy7 + e2.yr) * 24.0;
                    var e2Hei2: Float;
                    e2Hei2 = e2.hei;
                    var var314: Int;
                    var314 = Std.int((var307 - e2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var315: Int;
                        var315 = var279;
                        var var56: Int;
                        var56 = var292;
                        var var57: Int;
                        var57 = var301;
                        var var58: Int;
                        var58 = var314;
                        var var317: LevelMap;
                        if (owner7._level == null) {
                            var317 = null;
                        } else {
                            var317 = owner7._level.map;
                        }
                        var var49: LevelMap;
                        var var64: Bool;
                        if (var279 >= 0 && var279 < var317.wid && var292 >= 0 && var292 < var317.hei) {
                            var var336: Bool;
                            if (var279 >= 0 && var279 < var317.wid && var292 >= 0 && var292 < var317.hei) {
                                var wid3: Int;
                                wid3 = var317.wid;
                                var336 = var317.collisions[var279 + var292 * var317.wid] & 1 != 0;
                            } else {
                                var336 = true;
                            }
                            if (var336) {
                                var wid5: Int;
                                wid5 = var317.wid;
                                if (var317.collisions[var279 + var292 * var317.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner7._level == null) {
                                            var49 = null;
                                        } else {
                                            var49 = owner7._level.map;
                                        }
                                        if (var279 >= 0 && var279 < var49.wid && var292 >= 0 && var292 < var49.hei) {
                                            if (var49.collisions[var279 + var292 * var49.wid] & 8 != 0) {
                                                if (var279 < 0 || var279 >= var49.wid || var292 + 1 < 0 || var292 + 1 >= var49.hei || var49.collisions[var279 + (var292 + 1) * var49.wid] & 1 != 0) {
                                                    var64 = var279 >= 0 && var279 < var49.wid && var292 - 1 >= 0 && var292 - 1 < var49.hei && var49.collisions[var279 + (var292 - 1) * var49.wid] & 512 != 0;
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
                                if (owner7._level == null) {
                                    var49 = null;
                                } else {
                                    var49 = owner7._level.map;
                                }
                                if (var279 >= 0 && var279 < var49.wid && var292 >= 0 && var292 < var49.hei) {
                                    if (var49.collisions[var279 + var292 * var49.wid] & 8 != 0) {
                                        if (var279 < 0 || var279 >= var49.wid || var292 + 1 < 0 || var292 + 1 >= var49.hei || var49.collisions[var279 + (var292 + 1) * var49.wid] & 1 != 0) {
                                            var64 = var279 >= 0 && var279 < var49.wid && var292 - 1 >= 0 && var292 - 1 < var49.hei && var49.collisions[var279 + (var292 - 1) * var49.wid] & 512 != 0;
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
                        var var66: Bool;
                        if (!var64) {
                            var var403: LevelMap;
                            if (owner7._level == null) {
                                var403 = null;
                            } else {
                                var403 = owner7._level.map;
                            }
                            var var405: Int;
                            var405 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var403.wid;
                            var var408: Int;
                            var408 = var279 + var292 * var403.wid;
                            if (var408 >= var403.fastSpots.length) {
                                var66 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var403.fastSpots;
                                var var67: SpotFlags;
                                var67 = var403.fastSpots[var408];
                                if (var67 != null) {
                                    var var415: Int;
                                    if (var405 > 31) {
                                        var415 = var67.high;
                                    } else {
                                        var415 = var67.low;
                                    }
                                    var66 = var415 & 1 << var405 != 0;
                                } else {
                                    var66 = false;
                                }
                            }
                        } else {
                            var66 = true;
                        }
                        var var531: Bool;
                        if (var66) {
                            var var421: LevelMap;
                            if (owner7._level == null) {
                                var421 = null;
                            } else {
                                var421 = owner7._level.map;
                            }
                            var var62: LevelMap;
                            var var68: Bool;
                            if (var301 >= 0 && var301 < var421.wid && var314 >= 0 && var314 < var421.hei) {
                                var var443: Bool;
                                if (var301 >= 0 && var301 < var421.wid && var314 >= 0 && var314 < var421.hei) {
                                    var wid7: Int;
                                    wid7 = var421.wid;
                                    var443 = var421.collisions[var301 + var314 * var421.wid] & 1 != 0;
                                } else {
                                    var443 = true;
                                }
                                if (var443) {
                                    var wid8: Int;
                                    wid8 = var421.wid;
                                    if (var421.collisions[var301 + var314 * var421.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var62 = null;
                                            } else {
                                                var62 = owner7._level.map;
                                            }
                                            if (var301 >= 0 && var301 < var62.wid && var314 >= 0 && var314 < var62.hei) {
                                                if (var62.collisions[var301 + var314 * var62.wid] & 8 != 0) {
                                                    if (var301 < 0 || var301 >= var62.wid || var314 + 1 < 0 || var314 + 1 >= var62.hei || var62.collisions[var301 + (var314 + 1) * var62.wid] & 1 != 0) {
                                                        var68 = var301 >= 0 && var301 < var62.wid && var314 - 1 >= 0 && var314 - 1 < var62.hei && var62.collisions[var301 + (var314 - 1) * var62.wid] & 512 != 0;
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
                                } else {
                                    var68 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner7._level == null) {
                                        var62 = null;
                                    } else {
                                        var62 = owner7._level.map;
                                    }
                                    if (var301 >= 0 && var301 < var62.wid && var314 >= 0 && var314 < var62.hei) {
                                        if (var62.collisions[var301 + var314 * var62.wid] & 8 != 0) {
                                            if (var301 < 0 || var301 >= var62.wid || var314 + 1 < 0 || var314 + 1 >= var62.hei || var62.collisions[var301 + (var314 + 1) * var62.wid] & 1 != 0) {
                                                var68 = var301 >= 0 && var301 < var62.wid && var314 - 1 >= 0 && var314 - 1 < var62.hei && var62.collisions[var301 + (var314 - 1) * var62.wid] & 512 != 0;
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
                            }
                            var var69: Bool;
                            if (!var68) {
                                var var512: LevelMap;
                                if (owner7._level == null) {
                                    var512 = null;
                                } else {
                                    var512 = owner7._level.map;
                                }
                                var var514: Int;
                                var514 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var512.wid;
                                var var517: Int;
                                var517 = var301 + var314 * var512.wid;
                                if (var517 >= var512.fastSpots.length) {
                                    var69 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var512.fastSpots;
                                    var var522: SpotFlags;
                                    var522 = var512.fastSpots[var517];
                                    if (var522 != null) {
                                        var var526: Int;
                                        if (var514 > 31) {
                                            var526 = var522.high;
                                        } else {
                                            var526 = var522.low;
                                        }
                                        var69 = var526 & 1 << var514 != 0;
                                    } else {
                                        var69 = false;
                                    }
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
                            var var537: Int;
                            var537 = (var534 < 0 ? -var534 : var534);
                            var var539: Int;
                            var539 = (var535 < 0 ? -var535 : var535);
                            var var540: Bool;
                            var540 = var537 > var539;
                            if (var537 > var539) {
                                var315 = var292;
                                var56 = var279;
                                var57 = var314;
                                var58 = var301;
                            }
                            if (var57 < var315) {
                                var var541: Int;
                                var541 = var315;
                                var315 = var57;
                                var57 = var541;
                                var var542: Int;
                                var542 = var56;
                                var56 = var58;
                                var58 = var542;
                            }
                            var var543: Int;
                            var543 = var57 - var315;
                            var var544: Int;
                            var544 = var58 - var56;
                            var var546: Int;
                            var546 = Math.floor((var58 - var56 < 0 ? -var544 : var544));
                            var var550: Int;
                            var550 = Math.floor(var543 / 2.0);
                            var var73: Int;
                            var73 = var56;
                            var var74: Int;
                            var74 = (var56 < var58 ? 1 : -1);
                            var var551: Bool;
                            var551 = true;
                            if (var540) {
                                var var76: Int;
                                var76 = var57 + 1;
                                for (var552 in var315...var76) {
                                    var var554: LevelMap;
                                    if (owner7._level == null) {
                                        var554 = null;
                                    } else {
                                        var554 = owner7._level.map;
                                    }
                                    var var587: LevelMap;
                                    var var82: Bool;
                                    if (var73 >= 0 && var73 < var554.wid && var552 >= 0 && var552 < var554.hei) {
                                        var var573: Bool;
                                        if (var73 >= 0 && var73 < var554.wid && var552 >= 0 && var552 < var554.hei) {
                                            var wid4: Int;
                                            wid4 = var554.wid;
                                            var573 = var554.collisions[var73 + var552 * var554.wid] & 1 != 0;
                                        } else {
                                            var573 = true;
                                        }
                                        if (var573) {
                                            var wid10: Int;
                                            wid10 = var554.wid;
                                            if (var554.collisions[var73 + var552 * var554.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner7._level == null) {
                                                        var587 = null;
                                                    } else {
                                                        var587 = owner7._level.map;
                                                    }
                                                    if (var73 >= 0 && var73 < var587.wid && var552 >= 0 && var552 < var587.hei) {
                                                        if (var587.collisions[var73 + var552 * var587.wid] & 8 != 0) {
                                                            if (var73 < 0 || var73 >= var587.wid || var552 + 1 < 0 || var552 + 1 >= var587.hei || var587.collisions[var73 + (var552 + 1) * var587.wid] & 1 != 0) {
                                                                var82 = var73 >= 0 && var73 < var587.wid && var552 - 1 >= 0 && var552 - 1 < var587.hei && var587.collisions[var73 + (var552 - 1) * var587.wid] & 512 != 0;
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
                                        } else {
                                            var82 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var587 = null;
                                            } else {
                                                var587 = owner7._level.map;
                                            }
                                            if (var73 >= 0 && var73 < var587.wid && var552 >= 0 && var552 < var587.hei) {
                                                if (var587.collisions[var73 + var552 * var587.wid] & 8 != 0) {
                                                    if (var73 < 0 || var73 >= var587.wid || var552 + 1 < 0 || var552 + 1 >= var587.hei || var587.collisions[var73 + (var552 + 1) * var587.wid] & 1 != 0) {
                                                        var82 = var73 >= 0 && var73 < var587.wid && var552 - 1 >= 0 && var552 - 1 < var587.hei && var587.collisions[var73 + (var552 - 1) * var587.wid] & 512 != 0;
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
                                    }
                                    var var84: Bool;
                                    if (!var82) {
                                        var var641: LevelMap;
                                        if (owner7._level == null) {
                                            var641 = null;
                                        } else {
                                            var641 = owner7._level.map;
                                        }
                                        var var643: Int;
                                        var643 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var641.wid;
                                        var var646: Int;
                                        var646 = var73 + var552 * var641.wid;
                                        if (var646 >= var641.fastSpots.length) {
                                            var84 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var641.fastSpots;
                                            var var651: SpotFlags;
                                            var651 = var641.fastSpots[var646];
                                            if (var651 != null) {
                                                var var655: Int;
                                                if (var643 > 31) {
                                                    var655 = var651.high;
                                                } else {
                                                    var655 = var651.low;
                                                }
                                                var84 = var655 & 1 << var643 != 0;
                                            } else {
                                                var84 = false;
                                            }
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
                                var var667: Int;
                                var667 = var57 + 1;
                                for (var668 in var315...var667) {
                                    var var670: LevelMap;
                                    if (owner7._level == null) {
                                        var670 = null;
                                    } else {
                                        var670 = owner7._level.map;
                                    }
                                    var var706: LevelMap;
                                    var var761: Bool;
                                    if (var668 >= 0 && var668 < var670.wid && var73 >= 0 && var73 < var670.hei) {
                                        var var692: Bool;
                                        if (var668 >= 0 && var668 < var670.wid && var73 >= 0 && var73 < var670.hei) {
                                            var wid12: Int;
                                            wid12 = var670.wid;
                                            var692 = var670.collisions[var668 + var73 * var670.wid] & 1 != 0;
                                        } else {
                                            var692 = true;
                                        }
                                        if (var692) {
                                            var wid13: Int;
                                            wid13 = var670.wid;
                                            if (var670.collisions[var668 + var73 * var670.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner7._level == null) {
                                                        var706 = null;
                                                    } else {
                                                        var706 = owner7._level.map;
                                                    }
                                                    if (var668 >= 0 && var668 < var706.wid && var73 >= 0 && var73 < var706.hei) {
                                                        if (var706.collisions[var668 + var73 * var706.wid] & 8 != 0) {
                                                            if (var668 < 0 || var668 >= var706.wid || var73 + 1 < 0 || var73 + 1 >= var706.hei || var706.collisions[var668 + (var73 + 1) * var706.wid] & 1 != 0) {
                                                                var761 = var668 >= 0 && var668 < var706.wid && var73 - 1 >= 0 && var73 - 1 < var706.hei && var706.collisions[var668 + (var73 - 1) * var706.wid] & 512 != 0;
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
                                        } else {
                                            var761 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var706 = null;
                                            } else {
                                                var706 = owner7._level.map;
                                            }
                                            if (var668 >= 0 && var668 < var706.wid && var73 >= 0 && var73 < var706.hei) {
                                                if (var706.collisions[var668 + var73 * var706.wid] & 8 != 0) {
                                                    if (var668 < 0 || var668 >= var706.wid || var73 + 1 < 0 || var73 + 1 >= var706.hei || var706.collisions[var668 + (var73 + 1) * var706.wid] & 1 != 0) {
                                                        var761 = var668 >= 0 && var668 < var706.wid && var73 - 1 >= 0 && var73 - 1 < var706.hei && var706.collisions[var668 + (var73 - 1) * var706.wid] & 512 != 0;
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
                                    }
                                    var var771: Bool;
                                    if (!var761) {
                                        var var763: LevelMap;
                                        if (owner7._level == null) {
                                            var763 = null;
                                        } else {
                                            var763 = owner7._level.map;
                                        }
                                        var var765: Int;
                                        var765 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var763.wid;
                                        var var768: Int;
                                        var768 = var668 + var73 * var763.wid;
                                        if (var768 >= var763.fastSpots.length) {
                                            var771 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var763.fastSpots;
                                            var var774: SpotFlags;
                                            var774 = var763.fastSpots[var768];
                                            if (var774 != null) {
                                                var var778: Int;
                                                if (var765 > 31) {
                                                    var778 = var774.high;
                                                } else {
                                                    var778 = var774.low;
                                                }
                                                var771 = var778 & 1 << var765 != 0;
                                            } else {
                                                var771 = false;
                                            }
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
                        var var85: ((Int, Int) -> Bool);
                        if (false) {
                            var85 = owner7.isPositionEmptyWithoutOneWay;
                        } else {
                            var85 = owner7.isPositionEmpty;
                        }
                        if (var85(var279, var292) && var85(var301, var314)) {
                            var var795: Int;
                            var795 = var314 - var292;
                            var var796: Int;
                            var796 = var301 - var279;
                            var var798: Int;
                            var798 = (var795 < 0 ? -var795 : var795);
                            var var800: Int;
                            var800 = (var796 < 0 ? -var796 : var796);
                            var var801: Bool;
                            var801 = var798 > var800;
                            if (var798 > var800) {
                                var788 = var292;
                                var789 = var279;
                                var790 = var314;
                                var791 = var301;
                            }
                            if (var790 < var788) {
                                var var802: Int;
                                var802 = var788;
                                var788 = var790;
                                var790 = var802;
                                var var803: Int;
                                var803 = var789;
                                var789 = var791;
                                var791 = var803;
                            }
                            var var804: Int;
                            var804 = var790 - var788;
                            var var805: Int;
                            var805 = var791 - var789;
                            var var809: Int;
                            var809 = Math.floor((var791 - var789 < 0 ? -var805 : var805));
                            var var813: Int;
                            var813 = Math.floor(var804 / 2.0);
                            var var814: Int;
                            var814 = var789;
                            var var815: Int;
                            var815 = (var789 < var791 ? 1 : -1);
                            var var816: Bool;
                            var816 = true;
                            if (var801) {
                                var var819: Int;
                                var819 = var790 + 1;
                                for (var820 in var788...var819) {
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
                                var var829: Int;
                                var829 = var790 + 1;
                                for (var830 in var788...var829) {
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
                        } else {
                            var270 = false;
                        }
                    }
                }
            } else {
                var270 = false;
            }
            if (var270) {
                var owner8: en.Hero;
                owner8 = this.owner;
                var var839: Int;
                if (e == null) {
                    var839 = owner8.dir;
                } else {
                    var cx6: Int;
                    cx6 = owner8.cx;
                    var cx7: Float;
                    cx7 = owner8.cx;
                    var xr4: Float;
                    xr4 = owner8.xr;
                    var var843: Float;
                    var843 = cx7 + owner8.xr;
                    var eCx7: Int;
                    eCx7 = e.cx;
                    var eCx8: Float;
                    eCx8 = e.cx;
                    var eXr4: Float;
                    eXr4 = e.xr;
                    var839 = ((eCx8 + e.xr) * 24.0 < var843 * 24.0 ? -1 : 1);
                }
                e2.bump(var839 * 0.4, 0.0, null);
                var itemInf3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                itemInf3 = this.itemInf;
                var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                itemInfProps2 = this.itemInf.props;
                var duration4: Null<Float>;
                duration4 = itemInfProps2.duration;
                e2.setAffectS(8, cast(itemInfProps2.duration, Float));
                var owner4: en.Hero;
                owner4 = this.owner;
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                curSkillInf = super.get_curSkillInf();
                var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                props2 = curSkillInf.props;
                tool.atk.AttackUtils.createFromHeroAndHit(owner4, baseDamage * cast(curSkillInf.props.pct, Float), null, e2);
            }
        }
    }
}
