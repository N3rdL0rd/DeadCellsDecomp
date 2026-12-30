// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;

class LevelAreaAffect implements hxbit.Serializable {
    public static function isValidPosFor(level_: pr.Level, a: Int, cx: Int, cy: Int): Bool {
        var level_Map: LevelMap = level_.map;
        if (level_Map.hasColl(cx, cy)) {
            return false;
        }
        var level_Map2: LevelMap = level_.map;
        var rpBitvar49: Int = 5;
        var var44: Int = cx + cy * level_Map2.wid;
        var var16: Bool;
        if (var44 >= level_Map2.fastSpots.length) {
            var16 = false;
        } else {
            var var17: SpotFlags = level_Map2.fastSpots[var44];
            var16 = var17 != null && (31 < rpBitvar49 ? var17.high : var17.low) & 1 << rpBitvar49 != 0;
        }
        var isWaterSurface: Bool;
        if (var16) {
            var level_Map3: LevelMap = level_.map;
            var rpBitvar66: Int = 5;
            var var57: Int = cx + (cy - 1) * level_Map3.wid;
            var var22: Bool;
            if (var57 >= level_Map3.fastSpots.length) {
                var22 = false;
            } else {
                var var62: SpotFlags = level_Map3.fastSpots[var57];
                var22 = var62 != null && (31 < rpBitvar66 ? var62.high : var62.low) & 1 << rpBitvar66 != 0;
            }
            isWaterSurface = !var22;
        } else {
            isWaterSurface = false;
        }
        switch (a) {
            case 88:
                var areaAffect: tool.LevelAreaAffect;
                var rpMap = level_.map;
                if (cx >= 0 && cx < rpMap.wid && cy >= 0 && cy < rpMap.hei) {
                    areaAffect = level_.fastAoeAccess[cx + cy * level_.map.wid];
                } else {
                    areaAffect = null;
                }
                var level_Map5: LevelMap = level_.map;
                var var121: Bool;
                if (level_Map5.hasColl(cx, cy + 1)) {
                    var level_Map4: LevelMap = level_.map;
                    var rpBitvar116: Int = 5;
                    var var106: Int = cx + cy * level_Map4.wid;
                    var var109: Bool;
                    if (var106 >= level_Map4.fastSpots.length) {
                        var109 = false;
                    } else {
                        var var112: SpotFlags = level_Map4.fastSpots[var106];
                        var109 = var112 != null && (31 < rpBitvar116 ? var112.high : var112.low) & 1 << rpBitvar116 != 0;
                    }
                    var121 = !var109;
                } else {
                    var121 = false;
                }
                if (!var121 && (!isWaterSurface || areaAffect == null || areaAffect.a != 94 && (areaAffect.a != 88 || areaAffect.prevAffect != 94))) {
                    return false;
                }
            case 90:
                var level_Map6: LevelMap = level_.map;
                var rpBitvar143: Int = 5;
                var var133: Int = cx + cy * level_Map6.wid;
                var var136: Bool;
                if (var133 >= level_Map6.fastSpots.length) {
                    var136 = false;
                } else {
                    var var139: SpotFlags = level_Map6.fastSpots[var133];
                    var136 = var139 != null && (31 < rpBitvar143 ? var139.high : var139.low) & 1 << rpBitvar143 != 0;
                }
                if (var136) {
                    return false;
                }
            case 92:
                var level_Map7: LevelMap = level_.map;
                var var191: Bool;
                if (!(level_Map7.hasColl(cx, cy + 1))) {
                    var level_Map8: LevelMap = level_.map;
                    var rpBitvar185: Int = 5;
                    var var175: Int = cx + (cy + 1) * level_Map8.wid;
                    var var178: Bool;
                    if (var175 >= level_Map8.fastSpots.length) {
                        var178 = false;
                    } else {
                        var var181: SpotFlags = level_Map8.fastSpots[var175];
                        var178 = var181 != null && (31 < rpBitvar185 ? var181.high : var181.low) & 1 << rpBitvar185 != 0;
                    }
                    var191 = !var178;
                } else {
                    var191 = false;
                }
                if (var191) {
                    return false;
                }
            case 93:
                var level_Map9: LevelMap = level_.map;
                var var236: Bool;
                if (!(level_Map9.hasColl(cx, cy + 1))) {
                    var level_Map10: LevelMap = level_.map;
                    var rpBitvar230: Int = 5;
                    var var220: Int = cx + (cy + 1) * level_Map10.wid;
                    var var223: Bool;
                    if (var220 >= level_Map10.fastSpots.length) {
                        var223 = false;
                    } else {
                        var var226: SpotFlags = level_Map10.fastSpots[var220];
                        var223 = var226 != null && (31 < rpBitvar230 ? var226.high : var226.low) & 1 << rpBitvar230 != 0;
                    }
                    var236 = !var223;
                } else {
                    var236 = false;
                }
                if (var236) {
                    return false;
                }
            case 94:
                var level_Map11: LevelMap = level_.map;
                var var279: Bool;
                if (level_Map11.hasColl(cx, cy + 1)) {
                    var level_Map12: LevelMap = level_.map;
                    var rpBitvar273: Int = 5;
                    var var263: Int = cx + cy * level_Map12.wid;
                    var var266: Bool;
                    if (var263 >= level_Map12.fastSpots.length) {
                        var266 = false;
                    } else {
                        var var269: SpotFlags = level_Map12.fastSpots[var263];
                        var266 = var269 != null && (31 < rpBitvar273 ? var269.high : var269.low) & 1 << rpBitvar273 != 0;
                    }
                    var279 = !var266;
                } else {
                    var279 = false;
                }
                if (!var279 && !isWaterSurface) {
                    return false;
                }
            case 119:
                var level_Map13: LevelMap = level_.map;
                var rpBitvar296: Int = 5;
                var var286: Int = cx + cy * level_Map13.wid;
                var var289: Bool;
                if (var286 >= level_Map13.fastSpots.length) {
                    var289 = false;
                } else {
                    var var292: SpotFlags = level_Map13.fastSpots[var286];
                    var289 = var292 != null && (31 < rpBitvar296 ? var292.high : var292.low) & 1 << rpBitvar296 != 0;
                }
                if (var289) {
                    return false;
                }
            case 137:
                return false;
        }
        return true;
    }

    @:s public var level: pr.Level;
    @:s public var cx: Int;
    @:s public var cy: Int;
    @:s public var frames: Float;
    @:s public var initDurationF: Float;
    @:s public var prevAffect: Null<Int>;
    @:s public var a: Int;
    @:s public var aDurationS: Float;
    @:s public var aValue: Float;
    @:s public var affixes: Array<String>;
    public function new(l: pr.Level) {
        this.level = l;
        this.cx = 0;
        this.cy = 0;
        this.frames = 0.0;
    }

    public static function waterPropagation(level_: pr.Level, affect: Int, cx: Int, cy: Int, aoeMinS: Float, aoeMaxS: Float, aDurationS: Float, aValue: Float): Void {
        if (!tool.LevelAreaAffect.isValidPosFor(level_, affect, cx, cy)) {
            return;
        }
        var level_Map: LevelMap = level_.map;
        var var15: tool.LevelAreaAffect;
        if (cx >= 0 && cx < level_Map.wid && cy >= 0 && cy < level_Map.hei) {
            var15 = level_.fastAoeAccess[cx + cy * level_.map.wid];
        } else {
            var15 = null;
        }
        if (var15 != null && var15.a == affect) {
            return;
        }
        var left: Int = cx;
        var right: Int = cx;
        while (true) {
            var level_Map2: LevelMap = level_.map;
            var spotK9: Int = 5;
            var var45: Int = left - 1 + cy * level_Map2.wid;
            var var23: Bool;
            if (var45 >= level_Map2.fastSpots.length) {
                var23 = false;
            } else {
                var var24: SpotFlags = level_Map2.fastSpots[var45];
                if (var24 != null && (spotK9 > 31 ? var24.high : var24.low) & 1 << spotK9 != 0) { var23 = true; } else { var23 = false; }
            }
            var var72: Bool;
            if (var23) {
                var level_Map3: LevelMap = level_.map;
                var72 = !(level_Map3.hasColl(left - 1, cy));
            } else {
                var72 = false;
            }
            if (!var72) {
                break;
            }
            left--;
        }
        while (true) {
            var level_Map4: LevelMap = level_.map;
            var spotK10: Int = 5;
            var var80: Int = left + 1 + cy * level_Map4.wid;
            var var83: Bool;
            if (var80 >= level_Map4.fastSpots.length) {
                var83 = false;
            } else {
                var var86: SpotFlags = level_Map4.fastSpots[var80];
                if (var86 != null && (spotK10 > 31 ? var86.high : var86.low) & 1 << spotK10 != 0) { var83 = true; } else { var83 = false; }
            }
            var var115: Bool;
            if (var83) {
                var level_Map5: LevelMap = level_.map;
                var115 = !(level_Map5.hasColl(right + 1, cy));
            } else {
                var115 = false;
            }
            if (!var115) {
                break;
            }
            right++;
        }
        for (ax in left...right + 1) {
            var var30: Float;
            var30 = cx - ax;
            if (Math.random() < 1.0 - (var30 < 0.0 ? -var30 : var30) / 16.0) {
                level_.addAreaAffectS(ax, cy, aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, null);
            }
        }
    }

    public static function electricityWaterPropagation(level_: pr.Level, cx: Int, cy: Int, aDurationS: Float, aValue: Float): Void {
        tool.LevelAreaAffect.waterPropagation(level_, 93, cx, cy, 2.0, 6.0, aDurationS, aValue);
    }

    public static function iceWaterPropagation(level_: pr.Level, cx: Int, cy: Int, aDurationS: Float, aValue: Float): Void {
        tool.LevelAreaAffect.waterPropagation(level_, 92, cx, cy, 9.0, 12.0, aDurationS, aValue);
    }

    public function init(x: Int, y: Int, durationS: Float, a: Int, aDurationS: Float, aValue: Float, affixes: Array<String>): Void {
        if (this.frames > 0.0 && this.cx + this.cy * this.level.map.wid < this.level.fastAoeAccess.length) {
            var levelFastAoeAccess: Array<tool.LevelAreaAffect> = cast this.level.fastAoeAccess;
            var var47: Int = this.cx + this.cy * this.level.map.wid;
            levelFastAoeAccess[var47] = null;
        }
        this.cx = x;
        this.cy = y;
        this.prevAffect = null;
        this.setDurationS(durationS);
        this.initDurationF = this.frames;
        this.a = a;
        this.aDurationS = aDurationS;
        this.aValue = aValue;
        this.affixes = affixes;
        if (this.frames > 0.0 && this.cx + this.cy * this.level.map.wid < this.level.fastAoeAccess.length) {
            var levelFastAoeAccess2: Array<tool.LevelAreaAffect> = cast this.level.fastAoeAccess;
            var var70: Int = this.cx + this.cy * this.level.map.wid;
            levelFastAoeAccess2[var70] = this;
        }
        var levelCd: Pkg_libs_Cooldown = this.level.cd;
        var var83: Int = 0 | (this.cx + this.cy * this.level.map.wid & 4194303);
        levelCd._setCd(var83, 0.1 * this.level.cd.baseFps, false, null);
    }

    public function applyAnotherAffect(aoeDurationS: Float, a: Int, aDurationS: Float, aValue: Float, affixes: Array<String>): Void {
        var prev: Int = this.a;
        if (aoeDurationS > 0.0 && a == 88 && prev == 90) {
            this.init(this.cx, this.cy, aoeDurationS, a, aDurationS, aValue, affixes);
            this.prevAffect = 90;
            return;
        }
        if (aoeDurationS > 0.0 && a == 94 && prev == 90) {
            this.init(this.cx, this.cy, aoeDurationS, a, aDurationS, aValue, affixes);
            this.prevAffect = 90;
            return;
        }
        if (a == 88 && prev == 94) {
            this.init(this.cx, this.cy, 6.0 + Math.random() * 4.0, a, aDurationS, aValue, affixes);
            this.prevAffect = 94;
            return;
        }
        if (a == 94 && (prev == 90 || prev == 119)) {
            this.init(this.cx, this.cy, aoeDurationS, a, aDurationS, aValue, affixes);
            this.prevAffect = 94;
            return;
        }
        if (a == 94 && prev == 88) {
            this.prevAffect = 94;
            this.setDurationS(this.frames / 60.0 + 2.0);
            return;
        }
        if (a != 93 && a != 92 || prev != 137) {
            return;
        }
        var aoeMinS: Float = (a == 92 ? 9.0 : 2.0);
        var aoeMaxS: Float = (a == 92 ? 12.0 : 6.0);
        this.init(this.cx, this.cy, aoeMinS + Math.random() * (aoeMaxS - aoeMinS), a, aDurationS, aValue, affixes);
        this.prevAffect = 137;
        this.spreadAffectThroughWater(a, aoeMinS, aoeMaxS, aDurationS, aValue, affixes);
    }

    public function spreadAffectThroughWater(affect: Int, aoeMinS: Float, aoeMaxS: Float, aDurationS: Float, aValue: Float, affixes: Array<String>): Void {
        var level: pr.Level = this.level;
        var x: Int = this.cx + 1;
        var y: Int = this.cy;
        var map: LevelMap = level.map;
        var n: tool.LevelAreaAffect;
        if (x >= 0 && x < map.wid && y >= 0 && y < map.hei) {
            n = level.fastAoeAccess[x + y * level.map.wid];
        } else {
            n = null;
        }
        if (n != null && n.a == 137) {
            var level2: pr.Level = this.level;
            var x2: Int = this.cx + 1;
            var y2: Int = this.cy;
            var map2: LevelMap = level2.map;
            var n2: tool.LevelAreaAffect;
            if (x2 >= 0 && x2 < map2.wid && y2 >= 0 && y2 < map2.hei) {
                n2 = level2.fastAoeAccess[x2 + y2 * level2.map.wid];
            } else {
                n2 = null;
            }
            n2.applyAnotherAffect(aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, affixes);
        }
        var level3: pr.Level = this.level;
        var x3: Int = this.cx - 1;
        var y3: Int = this.cy;
        var map3: LevelMap = level3.map;
        var n3: tool.LevelAreaAffect;
        if (x3 >= 0 && x3 < map3.wid && y3 >= 0 && y3 < map3.hei) {
            n3 = level3.fastAoeAccess[x3 + y3 * level3.map.wid];
        } else {
            n3 = null;
        }
        if (n3 != null && n3.a == 137) {
            var level4: pr.Level = this.level;
            var x4: Int = this.cx - 1;
            var y4: Int = this.cy;
            var map4: LevelMap = level4.map;
            var n4: tool.LevelAreaAffect;
            if (x4 >= 0 && x4 < map4.wid && y4 >= 0 && y4 < map4.hei) {
                n4 = level4.fastAoeAccess[x4 + y4 * level4.map.wid];
            } else {
                n4 = null;
            }
            n4.applyAnotherAffect(aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, affixes);
        }
        var map5: LevelMap = this.level.map;
        var spotK1: Int = 5;
        var i1: Int = this.cx + 1 + (this.cy + 1) * map5.wid;
        var f1: Bool;
        if (i1 >= map5.fastSpots.length) {
            f1 = false;
        } else {
            var s1: SpotFlags = map5.fastSpots[i1];
            if (s1 != null && (spotK1 > 31 ? s1.high : s1.low) & 1 << spotK1 != 0) { f1 = true; } else { f1 = false; }
        }
        if (f1) {
            tool.LevelAreaAffect.waterPropagation(this.level, affect, this.cx + 1, this.cy + 1, aoeMinS, aoeMaxS, aDurationS, aValue);
        }
        var map6: LevelMap = this.level.map;
        var spotK2: Int = 5;
        var i2: Int = this.cx - 1 + (this.cy + 1) * map6.wid;
        var f2: Bool;
        if (i2 >= map6.fastSpots.length) {
            f2 = false;
        } else {
            var s2: SpotFlags = map6.fastSpots[i2];
            if (s2 != null && (spotK2 > 31 ? s2.high : s2.low) & 1 << spotK2 != 0) { f2 = true; } else { f2 = false; }
        }
        if (f2) {
            tool.LevelAreaAffect.waterPropagation(this.level, affect, this.cx - 1, this.cy + 1, aoeMinS, aoeMaxS, aDurationS, aValue);
        }
    }

    public function applyTo(e: Entity): Void {
        if (!(0.0 < this.frames) || this.aDurationS <= 0.0 || e.cd.fastCheck.exists(348127232 | (this.a & 2097151))) {
            return;
        }
        if (e.affects[28].length <= 0 && e.canBeHit()) {
            this.applyToInternal(e);
            return;
        }
    }

    public function applyToInternal(e: Entity): Void {
        if (this.affixes != null) {
            for (affix in this.affixes) {
                e.addReceivedAffix(affix);
            }
        }
        var a2: Int = this.a;
        var var18: Bool;
        switch (a2) {
            case 88:
                if (this.aValue == 0.0) {
                    return;
                }
                var levelMap: LevelMap = this.level.map;
                var var45: Int = this.cx + this.cy * levelMap.wid;
                if (var45 >= levelMap.fastSpots.length) {
                    var18 = false;
                } else {
                    var var19: SpotFlags;
                    var19 = levelMap.fastSpots[var45];
                    var spotK13: Int = 5;
                    if (var19 != null && (spotK13 > 31 ? var19.high : var19.low) & 1 << spotK13 != 0) { var18 = true; } else { var18 = false; }
                }
                if (var18) {
                    var tick: Float;
                    tick = 0.15;
                    if (!e.cd._hasSetF(350224384, tick * e.cd.baseFps, false)) {
                        var atk: tool.atk.AttackData = (e._team == this.level.teamMob ? tool.atk.AttackUtils.createFromHero(null, this.aValue * tick * 2.0, null) : tool.atk.AttackUtils.createFromMob(null, this.aValue * tick * 2.0, null));
                        atk.addTag(7);
                        atk.addTag(8);
                        atk.addTag(9);
                        atk.breachBonus = -1.0;
                        atk.dmgType = DamageType.Fire;
                        tool.atk.AttackUtils.hit(atk, e);
                        if (e.affects[94].length > 0) {
                            e.oilExplosion();
                        }
                    }
                } else {
                    e.setAffectS(this.a, this.aDurationS, this.aValue, null);
                    var eCd2: tool.Cooldown;
                    eCd2 = e.cd;
                    var var97: Int;
                    var97 = 348127232 | (this.a & 2097151);
                    eCd2._setF(var97, 0.7 * e.cd.baseFps, false);
                }
            case 89, 90, 93, 94, 137:
                e.setAffectS(this.a, this.aDurationS, this.aValue, null);
                var eCd3: tool.Cooldown = e.cd;
                var var123: Int = 348127232 | (this.a & 2097151);
                eCd3._setF(var123, 0.7 * e.cd.baseFps, false);
            case 92:
                e.setAffectS(15, 0.4);
                var eCd4: tool.Cooldown = e.cd;
                var var148: Int = 348127232 | (this.a & 2097151);
                eCd4._setF(var148, 0.2 * e.cd.baseFps, false);
            case 119:
                e.setAffectS(this.a, this.aDurationS, this.aValue, null);
                e.setAffectS(89, this.aDurationS, this.aValue, null);
                e.setAffectS(90, this.aDurationS, this.aValue, null);
                var eCd5: tool.Cooldown = e.cd;
                var var182: Int = 348127232 | (this.a & 2097151);
                eCd5._setF(var182, 1.4 * e.cd.baseFps, false);
        }
    }

    public function dispose(): Void {
        this.level = null;
        this.frames = 0.0;
    }

    public function setDurationS(t: Float): Void {
        this.frames = t * 60.0;
        if (this.frames <= 0.0 && this.cx + this.cy * this.level.map.wid < this.level.fastAoeAccess.length) {
            var levelFastAoeAccess: Array<tool.LevelAreaAffect> = cast this.level.fastAoeAccess;
            levelFastAoeAccess[this.cx + this.cy * this.level.map.wid] = null;
        }
    }

}
