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
        var var12: Int;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
        var var5: { var inner: Int; @:optional var key: Null<Int>; } = cast {};
        var5.key = tool.Cooldown.Weapon.WEAPON_GLOW_KEY;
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
        var var14: Float;
        var areaBisRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var83: Float;
        var areaBisRelativeTo: Entity;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var92: Float;
        var eRadius: Float;
        var var94: Float;
        var areaBisWidPx: Float;
        var var105: Float;
        var areaBisRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var112: Float;
        var areaBisRelativeTo4: Entity;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var123: Float;
        var eRadius2: Float;
        var var125: Float;
        var areaBisWidPx2: Float;
        var var19: Bool;
        var var136: Float;
        var areaBisRelativeTo5: Entity;
        var areaBisRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var151: Float;
        var areaBisRelativeTo7: Entity;
        var areaBisRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var164: Float;
        var hei2: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var175: Float;
        var eHei: Float;
        var var179: Float;
        var eHei2: Float;
        var var183: Float;
        var areaBisWidPx3: Float;
        var var21: Bool;
        var var195: Float;
        var areaBisRelativeTo9: Entity;
        var areaBisRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var211: Float;
        var areaBisRelativeTo11: Entity;
        var areaBisRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var224: Float;
        var hei3: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var235: Float;
        var eHei3: Float;
        var var239: Float;
        var eHei4: Float;
        var var243: Float;
        var areaBisWidPx4: Float;
        var var257: Float;
        var areaBisRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var264: Float;
        var areaBisRelativeTo14: Entity;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var275: Float;
        var eRadius3: Float;
        var var277: Float;
        var areaBisWidPx5: Float;
        var var283: Float;
        var areaBisRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var290: Float;
        var areaBisRelativeTo16: Entity;
        var eCx7: Int;
        var eCx8: Float;
        var eXr4: Float;
        var var301: Float;
        var eRadius4: Float;
        var var303: Float;
        var areaBisWidPx6: Float;
        var var308: Bool;
        var var310: Float;
        var areaBisRelativeTo17: Entity;
        var areaBisRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var326: Float;
        var areaBisRelativeTo19: Entity;
        var areaBisRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var339: Float;
        var hei4: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr3: Float;
        var var350: Float;
        var eHei5: Float;
        var var354: Float;
        var eHei6: Float;
        var var358: Float;
        var areaBisHeiPx: Float;
        var var363: Bool;
        var var365: Float;
        var areaBisRelativeTo21: Entity;
        var areaBisRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var381: Float;
        var areaBisRelativeTo23: Entity;
        var areaBisRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var394: Float;
        var hei5: Float;
        var eCy7: Int;
        var eCy8: Float;
        var eYr4: Float;
        var var405: Float;
        var eHei7: Float;
        var var409: Float;
        var eHei8: Float;
        var var413: Float;
        var areaBisHeiPx2: Float;
        var var13: Float;
        var areaBisRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var427: Float;
        var areaBisRelativeTo26: Entity;
        var var438: Float;
        var areaBisRelativeTo27: Entity;
        var areaBisRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var452: Float;
        var areaBisRelativeTo29: Entity;
        var areaBisRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var466: Float;
        var hei6: Float;
        var eCx9: Int;
        var eCx10: Float;
        var eXr5: Float;
        var var480: Float;
        var eCy9: Int;
        var eCy10: Float;
        var eYr5: Float;
        var var486: Float;
        var eHei9: Float;
        var var490: Float;
        var areaBisWidPx7: Float;
        var var503: Float;
        var eRadius5: Float;
        var var505: Float;
        var areaBisWidPx8: Float;
        var var507: Float;
        var eRadius6: Float;
        var var518: Float;
        var areaBisRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var523: Float;
        var areaBisRelativeTo32: Entity;
        var eCx11: Int;
        var eCx12: Float;
        var eXr6: Float;
        var var537: Float;
        var areaBisWidPx9: Float;
        var var541: Float;
        var eRadius7: Float;
        var var548: Float;
        var areaBisRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var553: Float;
        var areaBisRelativeTo34: Entity;
        var eCx13: Int;
        var eCx14: Float;
        var eXr7: Float;
        var var565: Float;
        var areaBisWidPx10: Float;
        var var571: Float;
        var eRadius8: Float;
        var var576: Bool;
        var var579: Float;
        var areaBisRelativeTo35: Entity;
        var areaBisRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var593: Float;
        var areaBisRelativeTo37: Entity;
        var areaBisRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var607: Float;
        var hei7: Float;
        var eCy11: Int;
        var eCy12: Float;
        var eYr6: Float;
        var var621: Float;
        var eHei10: Float;
        var var625: Float;
        var areaBisHeiPx3: Float;
        var var629: Float;
        var eRadius9: Float;
        var var634: Bool;
        var var637: Float;
        var areaBisRelativeTo39: Entity;
        var areaBisRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var651: Float;
        var areaBisRelativeTo41: Entity;
        var areaBisRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var665: Float;
        var hei8: Float;
        var eCy13: Int;
        var eCy14: Float;
        var eYr7: Float;
        var var679: Float;
        var eHei11: Float;
        var var683: Float;
        var areaBisHeiPx4: Float;
        var var687: Float;
        var eRadius10: Float;
        var var702: Bool;
        var var719: Bool;
        var owner3: en.Hero;
        var var721: Bool;
        var var32: Null<Int>;
        var var722: Entity;
        var var35: Bool;
        var var28: LevelMap;
        var eCx16: Int;
        var eCy16: Int;
        var var802: LevelMap;
        var var37: LevelMap;
        var var49: Bool;
        var var888: LevelMap;
        var var890: Int;
        var var893: Int;
        var var51: Bool;
        var var52: SpotFlags;
        var var901: Int;
        var var907: LevelMap;
        var var47: LevelMap;
        var var53: Bool;
        var var998: LevelMap;
        var var1000: Int;
        var var1003: Int;
        var var54: Bool;
        var var1008: SpotFlags;
        var var1012: Int;
        var var1017: Bool;
        var var1027: Int;
        var var1028: Int;
        var var61: Int;
        var var1040: LevelMap;
        var wid2: Int;
        var var1059: Bool;
        var wid3: Int;
        var var1073: LevelMap;
        var var1079: Array<Int>;
        var var1080: Int;
        var var1082: Int;
        var var1084: Int;
        var var67: Bool;
        var var1127: LevelMap;
        var var1129: Int;
        var wid4: Int;
        var var1132: Int;
        var var69: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var1137: SpotFlags;
        var var1141: Int;
        var var1147: Int;
        var var1153: Int;
        var var1156: LevelMap;
        var wid5: Int;
        var var1178: Bool;
        var wid6: Int;
        var var1192: LevelMap;
        var var1198: Array<Int>;
        var var1199: Int;
        var var1201: Int;
        var var1203: Int;
        var var1247: Bool;
        var var1249: LevelMap;
        var var1251: Int;
        var wid7: Int;
        var var1254: Int;
        var var1257: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1260: SpotFlags;
        var var1264: Int;
        var var1270: Int;
        var var70: ((Int, Int) -> Bool);
        var var1282: Int;
        var var1284: Int;
        var var1307: Bool;
        var var1309: Int;
        var var1317: Bool;
        var var1319: Int;
        var areaHits: Bool = false;
        if (this.get_otherAreas() == null) {
            return false;
        }
        for (areaBis in this.get_otherAreas()) {
            if (!areaHits) {
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (areaBis.isCircle) {
                            if (areaBis.relativeTo == null) {
                                var14 = areaBis.x;
                            } else {
                                areaBisRelativeTo2 = areaBis.relativeTo;
                                cx2 = areaBisRelativeTo2.cx;
                                cx3 = areaBisRelativeTo2.cx;
                                xr2 = areaBisRelativeTo2.xr;
                                var83 = (cx3 + areaBisRelativeTo2.xr) * 24.0;
                                areaBisRelativeTo = areaBis.relativeTo;
                                var14 = var83 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var92 = (eCx2 + e.xr) * 24.0;
                            eRadius = e.radius;
                            var94 = var92 - e.radius;
                            areaBisWidPx = areaBis.widPx;
                            if (var14 >= var94 - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (areaBis.relativeTo == null) {
                                    var105 = areaBis.x;
                                } else {
                                    areaBisRelativeTo3 = areaBis.relativeTo;
                                    cx4 = areaBisRelativeTo3.cx;
                                    cx5 = areaBisRelativeTo3.cx;
                                    xr3 = areaBisRelativeTo3.xr;
                                    var112 = (cx5 + areaBisRelativeTo3.xr) * 24.0;
                                    areaBisRelativeTo4 = areaBis.relativeTo;
                                    var105 = var112 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                eCx3 = e.cx;
                                eCx4 = e.cx;
                                eXr2 = e.xr;
                                var123 = (eCx4 + e.xr) * 24.0;
                                eRadius2 = e.radius;
                                var125 = var123 + e.radius;
                                areaBisWidPx2 = areaBis.widPx;
                                var19 = var105 < var125 + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var19 = false;
                            }
                            if (var19) {
                                if (areaBis.relativeTo == null) {
                                    var136 = areaBis.y;
                                } else {
                                    areaBisRelativeTo5 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        areaBisRelativeTo6 = areaBis.relativeTo;
                                        cy2 = areaBisRelativeTo6.cy;
                                        cy3 = areaBisRelativeTo6.cy;
                                        yr2 = areaBisRelativeTo6.yr;
                                        var151 = (cy3 + areaBisRelativeTo6.yr) * 24.0;
                                        areaBisRelativeTo7 = areaBis.relativeTo;
                                        var136 = var151 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        areaBisRelativeTo8 = areaBis.relativeTo;
                                        cy4 = areaBisRelativeTo8.cy;
                                        cy5 = areaBisRelativeTo8.cy;
                                        yr3 = areaBisRelativeTo8.yr;
                                        var164 = (cy5 + areaBisRelativeTo8.yr) * 24.0;
                                        hei2 = areaBisRelativeTo8.hei;
                                        var136 = var164 - areaBisRelativeTo8.hei * 0.5 + areaBis.y;
                                    }
                                }
                                eCy = e.cy;
                                eCy2 = e.cy;
                                eYr = e.yr;
                                var175 = (eCy2 + e.yr) * 24.0;
                                eHei = e.hei;
                                var179 = var175 - e.hei * 0.5;
                                eHei2 = e.hei;
                                var183 = var179 - e.hei * 0.5;
                                areaBisWidPx3 = areaBis.widPx;
                                var21 = var136 >= var183 - areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                if (areaBis.relativeTo == null) {
                                    var195 = areaBis.y;
                                } else {
                                    areaBisRelativeTo9 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        areaBisRelativeTo10 = areaBis.relativeTo;
                                        cy6 = areaBisRelativeTo10.cy;
                                        cy7 = areaBisRelativeTo10.cy;
                                        yr4 = areaBisRelativeTo10.yr;
                                        var211 = (cy7 + areaBisRelativeTo10.yr) * 24.0;
                                        areaBisRelativeTo11 = areaBis.relativeTo;
                                        var195 = var211 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        areaBisRelativeTo12 = areaBis.relativeTo;
                                        cy8 = areaBisRelativeTo12.cy;
                                        cy9 = areaBisRelativeTo12.cy;
                                        yr5 = areaBisRelativeTo12.yr;
                                        var224 = (cy9 + areaBisRelativeTo12.yr) * 24.0;
                                        hei3 = areaBisRelativeTo12.hei;
                                        var195 = var224 - areaBisRelativeTo12.hei * 0.5 + areaBis.y;
                                    }
                                }
                                eCy3 = e.cy;
                                eCy4 = e.cy;
                                eYr2 = e.yr;
                                var235 = (eCy4 + e.yr) * 24.0;
                                eHei3 = e.hei;
                                var239 = var235 - e.hei * 0.5;
                                eHei4 = e.hei;
                                var243 = var239 + e.hei * 0.5;
                                areaBisWidPx4 = areaBis.widPx;
                                areaHits = var195 < var243 + areaBis.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                areaHits = false;
                            }
                        } else {
                            if (areaBis.relativeTo == null) {
                                var257 = areaBis.x;
                            } else {
                                areaBisRelativeTo13 = areaBis.relativeTo;
                                cx6 = areaBisRelativeTo13.cx;
                                cx7 = areaBisRelativeTo13.cx;
                                xr4 = areaBisRelativeTo13.xr;
                                var264 = (cx7 + areaBisRelativeTo13.xr) * 24.0;
                                areaBisRelativeTo14 = areaBis.relativeTo;
                                var257 = var264 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            eCx5 = e.cx;
                            eCx6 = e.cx;
                            eXr3 = e.xr;
                            var275 = (eCx6 + e.xr) * 24.0;
                            eRadius3 = e.radius;
                            var277 = var275 - e.radius;
                            areaBisWidPx5 = areaBis.widPx;
                            if (var257 >= var277 - areaBis.widPx * 0.5) {
                                if (areaBis.relativeTo == null) {
                                    var283 = areaBis.x;
                                } else {
                                    areaBisRelativeTo15 = areaBis.relativeTo;
                                    cx8 = areaBisRelativeTo15.cx;
                                    cx9 = areaBisRelativeTo15.cx;
                                    xr5 = areaBisRelativeTo15.xr;
                                    var290 = (cx9 + areaBisRelativeTo15.xr) * 24.0;
                                    areaBisRelativeTo16 = areaBis.relativeTo;
                                    var283 = var290 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                eCx7 = e.cx;
                                eCx8 = e.cx;
                                eXr4 = e.xr;
                                var301 = (eCx8 + e.xr) * 24.0;
                                eRadius4 = e.radius;
                                var303 = var301 + e.radius;
                                areaBisWidPx6 = areaBis.widPx;
                                var308 = var283 < var303 + areaBis.widPx * 0.5;
                            } else {
                                var308 = false;
                            }
                            if (var308) {
                                if (areaBis.relativeTo == null) {
                                    var310 = areaBis.y;
                                } else {
                                    areaBisRelativeTo17 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        areaBisRelativeTo18 = areaBis.relativeTo;
                                        cy10 = areaBisRelativeTo18.cy;
                                        cy11 = areaBisRelativeTo18.cy;
                                        yr6 = areaBisRelativeTo18.yr;
                                        var326 = (cy11 + areaBisRelativeTo18.yr) * 24.0;
                                        areaBisRelativeTo19 = areaBis.relativeTo;
                                        var310 = var326 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        areaBisRelativeTo20 = areaBis.relativeTo;
                                        cy12 = areaBisRelativeTo20.cy;
                                        cy13 = areaBisRelativeTo20.cy;
                                        yr7 = areaBisRelativeTo20.yr;
                                        var339 = (cy13 + areaBisRelativeTo20.yr) * 24.0;
                                        hei4 = areaBisRelativeTo20.hei;
                                        var310 = var339 - areaBisRelativeTo20.hei * 0.5 + areaBis.y;
                                    }
                                }
                                eCy5 = e.cy;
                                eCy6 = e.cy;
                                eYr3 = e.yr;
                                var350 = (eCy6 + e.yr) * 24.0;
                                eHei5 = e.hei;
                                var354 = var350 - e.hei * 0.5;
                                eHei6 = e.hei;
                                var358 = var354 - e.hei * 0.5;
                                areaBisHeiPx = areaBis.heiPx;
                                var363 = var310 >= var358 - areaBis.heiPx * 0.5;
                            } else {
                                var363 = false;
                            }
                            if (var363) {
                                if (areaBis.relativeTo == null) {
                                    var365 = areaBis.y;
                                } else {
                                    areaBisRelativeTo21 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        areaBisRelativeTo22 = areaBis.relativeTo;
                                        cy14 = areaBisRelativeTo22.cy;
                                        cy15 = areaBisRelativeTo22.cy;
                                        yr8 = areaBisRelativeTo22.yr;
                                        var381 = (cy15 + areaBisRelativeTo22.yr) * 24.0;
                                        areaBisRelativeTo23 = areaBis.relativeTo;
                                        var365 = var381 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        areaBisRelativeTo24 = areaBis.relativeTo;
                                        cy16 = areaBisRelativeTo24.cy;
                                        cy17 = areaBisRelativeTo24.cy;
                                        yr9 = areaBisRelativeTo24.yr;
                                        var394 = (cy17 + areaBisRelativeTo24.yr) * 24.0;
                                        hei5 = areaBisRelativeTo24.hei;
                                        var365 = var394 - areaBisRelativeTo24.hei * 0.5 + areaBis.y;
                                    }
                                }
                                eCy7 = e.cy;
                                eCy8 = e.cy;
                                eYr4 = e.yr;
                                var405 = (eCy8 + e.yr) * 24.0;
                                eHei7 = e.hei;
                                var409 = var405 - e.hei * 0.5;
                                eHei8 = e.hei;
                                var413 = var409 + e.hei * 0.5;
                                areaBisHeiPx2 = areaBis.heiPx;
                                areaHits = var365 < var413 + areaBis.heiPx * 0.5;
                            } else {
                                areaHits = false;
                            }
                        }
                    } else {
                        if (areaBis.isCircle) {
                            if (areaBis.relativeTo == null) {
                                var13 = areaBis.x;
                            } else {
                                areaBisRelativeTo25 = areaBis.relativeTo;
                                cx10 = areaBisRelativeTo25.cx;
                                cx11 = areaBisRelativeTo25.cx;
                                xr6 = areaBisRelativeTo25.xr;
                                var427 = cx11 + areaBisRelativeTo25.xr;
                                areaBisRelativeTo26 = areaBis.relativeTo;
                                var13 = var427 * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            if (areaBis.relativeTo == null) {
                                var438 = areaBis.y;
                            } else {
                                areaBisRelativeTo27 = areaBis.relativeTo;
                                if (areaBis.relativeTo.affects[0].length > 0) {
                                    areaBisRelativeTo28 = areaBis.relativeTo;
                                    cy18 = areaBisRelativeTo28.cy;
                                    cy19 = areaBisRelativeTo28.cy;
                                    yr10 = areaBisRelativeTo28.yr;
                                    var452 = cy19 + areaBisRelativeTo28.yr;
                                    areaBisRelativeTo29 = areaBis.relativeTo;
                                    var438 = var452 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                } else {
                                    areaBisRelativeTo30 = areaBis.relativeTo;
                                    cy20 = areaBisRelativeTo30.cy;
                                    cy21 = areaBisRelativeTo30.cy;
                                    yr11 = areaBisRelativeTo30.yr;
                                    var466 = cy21 + areaBisRelativeTo30.yr;
                                    hei6 = areaBisRelativeTo30.hei;
                                    var438 = var466 * 24.0 - areaBisRelativeTo30.hei * 0.5 + areaBis.y;
                                }
                            }
                            eCx9 = e.cx;
                            eCx10 = e.cx;
                            eXr5 = e.xr;
                            var480 = (eCx10 + e.xr) * 24.0;
                            eCy9 = e.cy;
                            eCy10 = e.cy;
                            eYr5 = e.yr;
                            var486 = (eCy10 + e.yr) * 24.0;
                            eHei9 = e.hei;
                            var490 = var486 - e.hei * 0.5;
                            areaBisWidPx7 = areaBis.widPx;
                            var503 = areaBis.widPx / 24.0 * 24.0 * 0.5;
                            eRadius5 = e.radius;
                            var505 = var503 + e.radius;
                            areaBisWidPx8 = areaBis.widPx;
                            var507 = areaBis.widPx / 24.0;
                            eRadius6 = e.radius;
                            areaHits = (var13 - var480) * (var13 - var480) + (var438 - var490) * (var438 - var490) <= var505 * (var507 * 24.0 * 0.5 + e.radius);
                        } else {
                            if (areaBis.relativeTo == null) {
                                var518 = areaBis.x;
                            } else {
                                areaBisRelativeTo31 = areaBis.relativeTo;
                                cx12 = areaBisRelativeTo31.cx;
                                cx13 = areaBisRelativeTo31.cx;
                                xr7 = areaBisRelativeTo31.xr;
                                var523 = cx13 + areaBisRelativeTo31.xr;
                                areaBisRelativeTo32 = areaBis.relativeTo;
                                var518 = var523 * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                            }
                            eCx11 = e.cx;
                            eCx12 = e.cx;
                            eXr6 = e.xr;
                            var537 = (eCx12 + e.xr) * 24.0;
                            areaBisWidPx9 = areaBis.widPx;
                            var541 = var518 - areaBis.widPx * 0.5;
                            eRadius7 = e.radius;
                            if (var537 >= var541 - e.radius * 0.75) {
                                if (areaBis.relativeTo == null) {
                                    var548 = areaBis.x;
                                } else {
                                    areaBisRelativeTo33 = areaBis.relativeTo;
                                    cx14 = areaBisRelativeTo33.cx;
                                    cx15 = areaBisRelativeTo33.cx;
                                    xr8 = areaBisRelativeTo33.xr;
                                    var553 = cx15 + areaBisRelativeTo33.xr;
                                    areaBisRelativeTo34 = areaBis.relativeTo;
                                    var548 = var553 * 24.0 + areaBis.x * areaBis.relativeTo.dir;
                                }
                                eCx13 = e.cx;
                                eCx14 = e.cx;
                                eXr7 = e.xr;
                                var565 = eCx14 + e.xr;
                                areaBisWidPx10 = areaBis.widPx;
                                var571 = var548 + areaBis.widPx * 0.5;
                                eRadius8 = e.radius;
                                var576 = var565 * 24.0 < var571 + e.radius * 0.75;
                            } else {
                                var576 = false;
                            }
                            if (var576) {
                                if (areaBis.relativeTo == null) {
                                    var579 = areaBis.y;
                                } else {
                                    areaBisRelativeTo35 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        areaBisRelativeTo36 = areaBis.relativeTo;
                                        cy22 = areaBisRelativeTo36.cy;
                                        cy23 = areaBisRelativeTo36.cy;
                                        yr12 = areaBisRelativeTo36.yr;
                                        var593 = cy23 + areaBisRelativeTo36.yr;
                                        areaBisRelativeTo37 = areaBis.relativeTo;
                                        var579 = var593 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        areaBisRelativeTo38 = areaBis.relativeTo;
                                        cy24 = areaBisRelativeTo38.cy;
                                        cy25 = areaBisRelativeTo38.cy;
                                        yr13 = areaBisRelativeTo38.yr;
                                        var607 = cy25 + areaBisRelativeTo38.yr;
                                        hei7 = areaBisRelativeTo38.hei;
                                        var579 = var607 * 24.0 - areaBisRelativeTo38.hei * 0.5 + areaBis.y;
                                    }
                                }
                                eCy11 = e.cy;
                                eCy12 = e.cy;
                                eYr6 = e.yr;
                                var621 = (eCy12 + e.yr) * 24.0;
                                eHei10 = e.hei;
                                var625 = var621 - e.hei * 0.5;
                                areaBisHeiPx3 = areaBis.heiPx;
                                var629 = var579 - areaBis.heiPx * 0.5;
                                eRadius9 = e.radius;
                                var634 = var625 >= var629 - e.radius * 0.75;
                            } else {
                                var634 = false;
                            }
                            if (var634) {
                                if (areaBis.relativeTo == null) {
                                    var637 = areaBis.y;
                                } else {
                                    areaBisRelativeTo39 = areaBis.relativeTo;
                                    if (areaBis.relativeTo.affects[0].length > 0) {
                                        areaBisRelativeTo40 = areaBis.relativeTo;
                                        cy26 = areaBisRelativeTo40.cy;
                                        cy27 = areaBisRelativeTo40.cy;
                                        yr14 = areaBisRelativeTo40.yr;
                                        var651 = cy27 + areaBisRelativeTo40.yr;
                                        areaBisRelativeTo41 = areaBis.relativeTo;
                                        var637 = var651 * 24.0 - areaBis.relativeTo.hei * 0.5 + areaBis.y;
                                    } else {
                                        areaBisRelativeTo42 = areaBis.relativeTo;
                                        cy28 = areaBisRelativeTo42.cy;
                                        cy29 = areaBisRelativeTo42.cy;
                                        yr15 = areaBisRelativeTo42.yr;
                                        var665 = cy29 + areaBisRelativeTo42.yr;
                                        hei8 = areaBisRelativeTo42.hei;
                                        var637 = var665 * 24.0 - areaBisRelativeTo42.hei * 0.5 + areaBis.y;
                                    }
                                }
                                eCy13 = e.cy;
                                eCy14 = e.cy;
                                eYr7 = e.yr;
                                var679 = (eCy14 + e.yr) * 24.0;
                                eHei11 = e.hei;
                                var683 = var679 - e.hei * 0.5;
                                areaBisHeiPx4 = areaBis.heiPx;
                                var687 = var637 + areaBis.heiPx * 0.5;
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
            var719 = eCx15 < 0 || eCx15 >= map2.wid || eCy15 < 0 || eCy15 >= map2.hei || map2.collisions[eCx15 + eCy15 * map2.wid] & 1 != 0;
        } else {
            return false;
        }
        if (!var719) {
            owner3 = this.owner;
            var721 = false;
            var32 = null;
            var722 = owner3;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var35 = false;
            } else {
                if (owner3._level == null) {
                    var28 = null;
                } else {
                    var28 = owner3._level.map;
                }
                eCx16 = e.cx;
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
            if (owner3._level == null) {
                var802 = null;
            } else {
                var802 = owner3._level.map;
            }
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
            if (!var49) {
                if (owner3._level == null) {
                    var888 = null;
                } else {
                    var888 = owner3._level.map;
                }
                var890 = cast(var32, Int);
                var893 = var764 + var777 * var888.wid;
                if (var893 >= var888.fastSpots.length) {
                    var51 = false;
                } else {
                    var52 = var888.fastSpots[var893];
                    if (var52 != null) {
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
            if (var51) {
                if (owner3._level == null) {
                    var907 = null;
                } else {
                    var907 = owner3._level.map;
                }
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
                if (!var53) {
                    if (owner3._level == null) {
                        var998 = null;
                    } else {
                        var998 = owner3._level.map;
                    }
                    var1000 = cast(var32, Int);
                    var1003 = var786 + var799 * var998.wid;
                    if (var1003 >= var998.fastSpots.length) {
                        var54 = false;
                    } else {
                        var1008 = var998.fastSpots[var1003];
                        if (var1008 != null) {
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
                var1027 = var800;
                var800 = var42;
                var42 = var1027;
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
                var61 = var42 + 1;
                for (var1038 in var800...var61) {
                    if (var722._level == null) {
                        var1040 = null;
                    } else {
                        var1040 = var722._level.map;
                    }
                    if (var58 >= 0 && var58 < var1040.wid && var1038 >= 0 && var1038 < var1040.hei) {
                        if (var58 >= 0 && var58 < var1040.wid && var1038 >= 0 && var1038 < var1040.hei) {
                            wid2 = var1040.wid;
                            var1059 = var1040.collisions[var58 + var1038 * var1040.wid] & 1 != 0;
                        } else {
                            var1059 = true;
                        }
                        if (var1059) {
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
                    if (!var67) {
                        if (var722._level == null) {
                            var1127 = null;
                        } else {
                            var1127 = var722._level.map;
                        }
                        var1129 = cast(var32, Int);
                        wid4 = var1127.wid;
                        var1132 = var58 + var1038 * var1127.wid;
                        if (var1132 >= var1127.fastSpots.length) {
                            var69 = false;
                        } else {
                            fastSpots2 = cast var1127.fastSpots;
                            var1137 = var1127.fastSpots[var1132];
                            if (var1137 != null) {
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
                    var1147 = var1036 - var1032;
                    var1036 = var1147;
                    if (var1147 < 0) {
                        var58 += var59;
                        var1036 += var1029;
                    }
                }
            } else {
                var1153 = var42 + 1;
                for (var1154 in var800...var1153) {
                    if (var722._level == null) {
                        var1156 = null;
                    } else {
                        var1156 = var722._level.map;
                    }
                    if (var1154 >= 0 && var1154 < var1156.wid && var58 >= 0 && var58 < var1156.hei) {
                        if (var1154 >= 0 && var1154 < var1156.wid && var58 >= 0 && var58 < var1156.hei) {
                            wid5 = var1156.wid;
                            var1178 = var1156.collisions[var1154 + var58 * var1156.wid] & 1 != 0;
                        } else {
                            var1178 = true;
                        }
                        if (var1178) {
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
                    if (!var1247) {
                        if (var722._level == null) {
                            var1249 = null;
                        } else {
                            var1249 = var722._level.map;
                        }
                        var1251 = cast(var32, Int);
                        wid7 = var1249.wid;
                        var1254 = var1154 + var58 * var1249.wid;
                        if (var1254 >= var1249.fastSpots.length) {
                            var1257 = false;
                        } else {
                            fastSpots3 = cast var1249.fastSpots;
                            var1260 = var1249.fastSpots[var1254];
                            if (var1260 != null) {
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
        if (var721) {
            var70 = owner3.isPositionEmptyWithoutOneWay;
        } else {
            var70 = owner3.isPositionEmpty;
        }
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
                var1307 = var70(var1300, var1306);
                if (!var1307) {
                    var1302 = false;
                    break;
                }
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
                var1317 = var70(var1316, var1300);
                if (!var1317) {
                    var1302 = false;
                    break;
                }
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
        var var45: Float;
        var var49: Float;
        var var51: Int;
        var pf: Platform;
        var var58: Float;
        super.onExecute();
        var owner2: en.Hero = this.owner;
        var var32: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var35: Int = (var32 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            if (owner2.get_pf() == null) {
                var45 = 0.0;
            } else {
                var49 = owner2.cx + owner2.xr;
                if (var35 == -1) {
                    var51 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var51 = pf.left + pf.wid - 1 + 1;
                }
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
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1298137088);
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1300234240);
        if (get3 != null) {
            ownerCd2.cdList.remove(get3);
            get3.frames = 0.0;
            ownerCd2.fastCheck.remove(get3.k);
        }
    }

    public function deathWave(e: Entity, baseDamage: Float): Void {
        var var101: Int;
        var var132: Int;
        var var149: Int;
        var owner6: en.Hero;
        var var169: Int;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var173: Float;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var var182: Int;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var186: Float;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var36: Bool;
        var var196: Float;
        var var198: Float;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var203: Float;
        var e2Cx3: Int;
        var e2Cx4: Float;
        var e2Xr2: Float;
        var var208: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var212: Float;
        var eHei: Float;
        var var214: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var var218: Float;
        var e2Hei: Float;
        var var220: Float;
        var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var distance2: Null<Float>;
        var var40: Bool;
        var e2Cy3: Int;
        var var233: Float;
        var var41: Bool;
        var owner7: en.Hero;
        var var46: Bool;
        var var45: LevelMap;
        var e2Cx5: Int;
        var e2Cy4: Int;
        var wid2: Int;
        var e2Cx6: Int;
        var var260: Int;
        var e2Cy5: Int;
        var var270: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var279: Int;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var285: Float;
        var hei2: Float;
        var var292: Int;
        var e2Cx7: Int;
        var e2Cx8: Float;
        var e2Xr3: Float;
        var var301: Int;
        var e2Cy6: Int;
        var e2Cy7: Float;
        var e2Yr2: Float;
        var var307: Float;
        var e2Hei2: Float;
        var var314: Int;
        var var315: Int;
        var var56: Int;
        var var57: Int;
        var var58: Int;
        var var317: LevelMap;
        var wid3: Int;
        var var336: Bool;
        var wid5: Int;
        var var49: LevelMap;
        var var64: Bool;
        var var403: LevelMap;
        var var405: Int;
        var wid6: Int;
        var var408: Int;
        var var66: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var67: SpotFlags;
        var var415: Int;
        var var421: LevelMap;
        var wid7: Int;
        var var443: Bool;
        var wid8: Int;
        var var62: LevelMap;
        var var68: Bool;
        var var512: LevelMap;
        var var514: Int;
        var wid9: Int;
        var var517: Int;
        var var69: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var522: SpotFlags;
        var var526: Int;
        var var531: Bool;
        var var534: Int;
        var var535: Int;
        var var537: Int;
        var var539: Int;
        var var540: Bool;
        var var541: Int;
        var var542: Int;
        var var543: Int;
        var var544: Int;
        var var546: Int;
        var var550: Int;
        var var73: Int;
        var var74: Int;
        var var551: Bool;
        var var76: Int;
        var var554: LevelMap;
        var wid4: Int;
        var var573: Bool;
        var wid10: Int;
        var var587: LevelMap;
        var var82: Bool;
        var var641: LevelMap;
        var var643: Int;
        var wid11: Int;
        var var646: Int;
        var var84: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var651: SpotFlags;
        var var655: Int;
        var var661: Int;
        var var667: Int;
        var var670: LevelMap;
        var wid12: Int;
        var var692: Bool;
        var wid13: Int;
        var var706: LevelMap;
        var var761: Bool;
        var var763: LevelMap;
        var var765: Int;
        var wid14: Int;
        var var768: Int;
        var var771: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var774: SpotFlags;
        var var778: Int;
        var var784: Int;
        var var788: Int;
        var var789: Int;
        var var790: Int;
        var var791: Int;
        var var85: ((Int, Int) -> Bool);
        var var795: Int;
        var var796: Int;
        var var798: Int;
        var var800: Int;
        var var801: Bool;
        var var802: Int;
        var var803: Int;
        var var804: Int;
        var var805: Int;
        var var809: Int;
        var var813: Int;
        var var814: Int;
        var var815: Int;
        var var816: Bool;
        var var819: Int;
        var var823: Int;
        var var829: Int;
        var var833: Int;
        var owner8: en.Hero;
        var var839: Int;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var843: Float;
        var eCx7: Int;
        var eCx8: Float;
        var eXr4: Float;
        var itemInf3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration4: Null<Float>;
        var owner4: en.Hero;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var owner2: en.Hero = this.owner;
        var fx2: Fx = this.owner._level.fx;
        var var89: Float = e.cx + e.xr;
        var var99: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        var propsDistance: Float = cast(this.itemInf.props.distance, Float);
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
        if (e == null) {
            var132 = owner5.dir;
        } else {
            var132 = ((e.cx + e.xr) * 24.0 < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1);
        }
        var var148: Float = var131 + var132 * e.radius;
        if (e == null) {
            var149 = owner3.dir;
        } else {
            var149 = ((e.cx + e.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
        }
        fx3.hitLines(var119 * 24.0, var148, var149, cast(super.get_curSkillInf().glowColor, Int), null);
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e != e2) {
                owner6 = this.owner;
                if (e2 == null) {
                    var169 = e.dir;
                } else {
                    eCx = e.cx;
                    eCx2 = e.cx;
                    eXr = e.xr;
                    var173 = eCx2 + e.xr;
                    e2Cx = e2.cx;
                    e2Cx2 = e2.cx;
                    e2Xr = e2.xr;
                    var169 = ((e2Cx2 + e2.xr) * 24.0 < var173 * 24.0 ? -1 : 1);
                }
                if (e == null) {
                    var182 = owner6.dir;
                } else {
                    cx2 = owner6.cx;
                    cx3 = owner6.cx;
                    xr2 = owner6.xr;
                    var186 = cx3 + owner6.xr;
                    eCx3 = e.cx;
                    eCx4 = e.cx;
                    eXr2 = e.xr;
                    var182 = ((eCx4 + e.xr) * 24.0 < var186 * 24.0 ? -1 : 1);
                }
                var36 = var169 == var182;
            } else {
                var36 = false;
            }
            if (var36) {
                if (e2 == null) {
                    var196 = 99999.0;
                } else {
                    if (e2 == null) {
                        var198 = 99999.0;
                    } else {
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr3 = e.xr;
                        var203 = eCx6 + e.xr;
                        e2Cx3 = e2.cx;
                        e2Cx4 = e2.cx;
                        e2Xr2 = e2.xr;
                        var208 = var203 - (e2Cx4 + e2.xr);
                        eCy = e.cy;
                        eCy2 = e.cy;
                        eYr = e.yr;
                        var212 = eCy2 + e.yr;
                        eHei = e.hei;
                        var214 = var212 - 0.020833333333333332 * e.hei;
                        e2Cy = e2.cy;
                        e2Cy2 = e2.cy;
                        e2Yr = e2.yr;
                        var218 = e2Cy2 + e2.yr;
                        e2Hei = e2.hei;
                        var220 = var218 - 0.020833333333333332 * e2.hei;
                        var198 = var208 * var208 + (var214 - var220) * (var214 - var220);
                    }
                    var196 = Math.sqrt(var198);
                }
                itemInf2 = this.itemInf;
                itemInfProps = this.itemInf.props;
                distance2 = itemInfProps.distance;
                var40 = var196 <= cast(itemInfProps.distance, Float);
            } else {
                var40 = false;
            }
            if (var40) {
                e2Cy3 = e2.cy;
                var233 = e.cy - e2.cy;
                var41 = (var233 < 0.0 ? -var233 : var233) <= 2.0;
            } else {
                var41 = false;
            }
            if (var41 && e2.canBeHitBy(this.owner)) {
                owner7 = this.owner;
                if (!Std.is(e2, en.inter.Door) && !Std.is(e2, en.active.EtheralDoorSocle)) {
                    var46 = false;
                } else {
                    if (owner7._level == null) {
                        var45 = null;
                    } else {
                        var45 = owner7._level.map;
                    }
                    e2Cx5 = e2.cx;
                    e2Cy4 = e2.cy;
                    if (e2Cx5 >= 0 && e2Cx5 < var45.wid && e2Cy4 >= 0 && e2Cy4 < var45.hei) {
                        wid2 = var45.wid;
                        var46 = var45.collisions[e2Cx5 + e2Cy4 * var45.wid] & 1 != 0;
                    } else {
                        var46 = true;
                    }
                }
                if (var46) {
                    e2Cx6 = e2.cx;
                    var260 = e2.cx - 1;
                    e2Cy5 = e2.cy;
                    var270 = owner7.sightCheckCase(var260, e2.cy, false, null) || owner7.sightCheckCase(e2.cx + 1, e2.cy, false, null);
                } else {
                    cx4 = owner7.cx;
                    cx5 = owner7.cx;
                    xr3 = owner7.xr;
                    var279 = Std.int((cx5 + owner7.xr) * 24.0 / 24.0);
                    cy2 = owner7.cy;
                    cy3 = owner7.cy;
                    yr2 = owner7.yr;
                    var285 = (cy3 + owner7.yr) * 24.0;
                    hei2 = owner7.hei;
                    var292 = Std.int((var285 - owner7.hei * 0.5) / 24.0);
                    e2Cx7 = e2.cx;
                    e2Cx8 = e2.cx;
                    e2Xr3 = e2.xr;
                    var301 = Std.int((e2Cx8 + e2.xr) * 24.0 / 24.0);
                    e2Cy6 = e2.cy;
                    e2Cy7 = e2.cy;
                    e2Yr2 = e2.yr;
                    var307 = (e2Cy7 + e2.yr) * 24.0;
                    e2Hei2 = e2.hei;
                    var314 = Std.int((var307 - e2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var315 = var279;
                        var56 = var292;
                        var57 = var301;
                        var58 = var314;
                        if (owner7._level == null) {
                            var317 = null;
                        } else {
                            var317 = owner7._level.map;
                        }
                        if (var279 >= 0 && var279 < var317.wid && var292 >= 0 && var292 < var317.hei) {
                            if (var279 >= 0 && var279 < var317.wid && var292 >= 0 && var292 < var317.hei) {
                                wid3 = var317.wid;
                                var336 = var317.collisions[var279 + var292 * var317.wid] & 1 != 0;
                            } else {
                                var336 = true;
                            }
                            if (var336) {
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
                        if (!var64) {
                            if (owner7._level == null) {
                                var403 = null;
                            } else {
                                var403 = owner7._level.map;
                            }
                            var405 = cast(null, Int);
                            wid6 = var403.wid;
                            var408 = var279 + var292 * var403.wid;
                            if (var408 >= var403.fastSpots.length) {
                                var66 = false;
                            } else {
                                fastSpots2 = cast var403.fastSpots;
                                var67 = var403.fastSpots[var408];
                                if (var67 != null) {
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
                        if (var66) {
                            if (owner7._level == null) {
                                var421 = null;
                            } else {
                                var421 = owner7._level.map;
                            }
                            if (var301 >= 0 && var301 < var421.wid && var314 >= 0 && var314 < var421.hei) {
                                if (var301 >= 0 && var301 < var421.wid && var314 >= 0 && var314 < var421.hei) {
                                    wid7 = var421.wid;
                                    var443 = var421.collisions[var301 + var314 * var421.wid] & 1 != 0;
                                } else {
                                    var443 = true;
                                }
                                if (var443) {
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
                            if (!var68) {
                                if (owner7._level == null) {
                                    var512 = null;
                                } else {
                                    var512 = owner7._level.map;
                                }
                                var514 = cast(null, Int);
                                wid9 = var512.wid;
                                var517 = var301 + var314 * var512.wid;
                                if (var517 >= var512.fastSpots.length) {
                                    var69 = false;
                                } else {
                                    fastSpots3 = cast var512.fastSpots;
                                    var522 = var512.fastSpots[var517];
                                    if (var522 != null) {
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
                            var534 = var314 - var292;
                            var535 = var301 - var279;
                            var537 = (var534 < 0 ? -var534 : var534);
                            var539 = (var535 < 0 ? -var535 : var535);
                            var540 = var537 > var539;
                            if (var537 > var539) {
                                var315 = var292;
                                var56 = var279;
                                var57 = var314;
                                var58 = var301;
                            }
                            if (var57 < var315) {
                                var541 = var315;
                                var315 = var57;
                                var57 = var541;
                                var542 = var56;
                                var56 = var58;
                                var58 = var542;
                            }
                            var543 = var57 - var315;
                            var544 = var58 - var56;
                            var546 = Math.floor((var58 - var56 < 0 ? -var544 : var544));
                            var550 = Math.floor(var543 / 2.0);
                            var73 = var56;
                            var74 = (var56 < var58 ? 1 : -1);
                            var551 = true;
                            if (var540) {
                                var76 = var57 + 1;
                                for (var552 in var315...var76) {
                                    if (owner7._level == null) {
                                        var554 = null;
                                    } else {
                                        var554 = owner7._level.map;
                                    }
                                    if (var73 >= 0 && var73 < var554.wid && var552 >= 0 && var552 < var554.hei) {
                                        if (var73 >= 0 && var73 < var554.wid && var552 >= 0 && var552 < var554.hei) {
                                            wid4 = var554.wid;
                                            var573 = var554.collisions[var73 + var552 * var554.wid] & 1 != 0;
                                        } else {
                                            var573 = true;
                                        }
                                        if (var573) {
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
                                    if (!var82) {
                                        if (owner7._level == null) {
                                            var641 = null;
                                        } else {
                                            var641 = owner7._level.map;
                                        }
                                        var643 = cast(null, Int);
                                        wid11 = var641.wid;
                                        var646 = var73 + var552 * var641.wid;
                                        if (var646 >= var641.fastSpots.length) {
                                            var84 = false;
                                        } else {
                                            fastSpots4 = cast var641.fastSpots;
                                            var651 = var641.fastSpots[var646];
                                            if (var651 != null) {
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
                                    var661 = var550 - var546;
                                    var550 = var661;
                                    if (var661 < 0) {
                                        var73 += var74;
                                        var550 += var543;
                                    }
                                }
                            } else {
                                var667 = var57 + 1;
                                for (var668 in var315...var667) {
                                    if (owner7._level == null) {
                                        var670 = null;
                                    } else {
                                        var670 = owner7._level.map;
                                    }
                                    if (var668 >= 0 && var668 < var670.wid && var73 >= 0 && var73 < var670.hei) {
                                        if (var668 >= 0 && var668 < var670.wid && var73 >= 0 && var73 < var670.hei) {
                                            wid12 = var670.wid;
                                            var692 = var670.collisions[var668 + var73 * var670.wid] & 1 != 0;
                                        } else {
                                            var692 = true;
                                        }
                                        if (var692) {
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
                                    if (!var761) {
                                        if (owner7._level == null) {
                                            var763 = null;
                                        } else {
                                            var763 = owner7._level.map;
                                        }
                                        var765 = cast(null, Int);
                                        wid14 = var763.wid;
                                        var768 = var668 + var73 * var763.wid;
                                        if (var768 >= var763.fastSpots.length) {
                                            var771 = false;
                                        } else {
                                            fastSpots5 = cast var763.fastSpots;
                                            var774 = var763.fastSpots[var768];
                                            if (var774 != null) {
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
                        var788 = var279;
                        var789 = var292;
                        var790 = var301;
                        var791 = var314;
                        if (false) {
                            var85 = owner7.isPositionEmptyWithoutOneWay;
                        } else {
                            var85 = owner7.isPositionEmpty;
                        }
                        if (var85(var279, var292) && var85(var301, var314)) {
                            var795 = var314 - var292;
                            var796 = var301 - var279;
                            var798 = (var795 < 0 ? -var795 : var795);
                            var800 = (var796 < 0 ? -var796 : var796);
                            var801 = var798 > var800;
                            if (var798 > var800) {
                                var788 = var292;
                                var789 = var279;
                                var790 = var314;
                                var791 = var301;
                            }
                            if (var790 < var788) {
                                var802 = var788;
                                var788 = var790;
                                var790 = var802;
                                var803 = var789;
                                var789 = var791;
                                var791 = var803;
                            }
                            var804 = var790 - var788;
                            var805 = var791 - var789;
                            var809 = Math.floor((var791 - var789 < 0 ? -var805 : var805));
                            var813 = Math.floor(var804 / 2.0);
                            var814 = var789;
                            var815 = (var789 < var791 ? 1 : -1);
                            var816 = true;
                            if (var801) {
                                var819 = var790 + 1;
                                for (var820 in var788...var819) {
                                    if (!var85(var814, var820)) {
                                        var816 = false;
                                        break;
                                    }
                                    var823 = var813 - var809;
                                    var813 = var823;
                                    if (var823 < 0) {
                                        var814 += var815;
                                        var813 += var804;
                                    }
                                }
                            } else {
                                var829 = var790 + 1;
                                for (var830 in var788...var829) {
                                    if (!var85(var830, var814)) {
                                        var816 = false;
                                        break;
                                    }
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
                owner8 = this.owner;
                if (e == null) {
                    var839 = owner8.dir;
                } else {
                    cx6 = owner8.cx;
                    cx7 = owner8.cx;
                    xr4 = owner8.xr;
                    var843 = cx7 + owner8.xr;
                    eCx7 = e.cx;
                    eCx8 = e.cx;
                    eXr4 = e.xr;
                    var839 = ((eCx8 + e.xr) * 24.0 < var843 * 24.0 ? -1 : 1);
                }
                e2.bump(var839 * 0.4, 0.0, null);
                itemInf3 = this.itemInf;
                itemInfProps2 = this.itemInf.props;
                duration4 = itemInfProps2.duration;
                e2.setAffectS(8, cast(itemInfProps2.duration, Float));
                owner4 = this.owner;
                curSkillInf = super.get_curSkillInf();
                props2 = curSkillInf.props;
                tool.atk.AttackUtils.createFromHeroAndHit(owner4, baseDamage * cast(curSkillInf.props.pct, Float), null, e2);
            }
        }
    }
}
