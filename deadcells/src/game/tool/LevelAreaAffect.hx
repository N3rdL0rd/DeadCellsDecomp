// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;

class LevelAreaAffect implements hxbit.Serializable {
    public static function isValidPosFor(level: pr.Level, a: Int, cx: Int, cy: Int): Bool {
        var level_Map: LevelMap = level.map;
        if (level_Map.hasColl(cx, cy)) {
            return false;
        }
        var level_Map2: LevelMap = level.map;
        var rpBitvar49: Int = 5;
        var cellIdx: Int = cx + cy * level_Map2.wid;
        var flag: Bool;
        if (cellIdx >= level_Map2.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot: SpotFlags = level_Map2.fastSpots[cellIdx];
            flag = fastSpot != null && (31 < rpBitvar49 ? fastSpot.high : fastSpot.low) & 1 << rpBitvar49 != 0;
        }
        var isWaterSurface: Bool;
        if (flag) {
            var level_Map3: LevelMap = level.map;
            var rpBitvar66: Int = 5;
            var cellIdx: Int = cx + (cy - 1) * level_Map3.wid;
            var flag2: Bool;
            if (cellIdx >= level_Map3.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot2: SpotFlags = level_Map3.fastSpots[cellIdx];
                flag2 = fastSpot2 != null && (31 < rpBitvar66 ? fastSpot2.high : fastSpot2.low) & 1 << rpBitvar66 != 0;
            }
            isWaterSurface = !flag2;
        } else {
            isWaterSurface = false;
        }
        switch (a) {
            case 88:
                var areaAffect: tool.LevelAreaAffect;
                var rpMap = level.map;
                if (cx >= 0 && cx < rpMap.wid && cy >= 0 && cy < rpMap.hei) {
                    areaAffect = level.fastAoeAccess[cx + cy * level.map.wid];
                } else {
                    areaAffect = null;
                }
                var level_Map5: LevelMap = level.map;
                var flag3: Bool;
                if (level_Map5.hasColl(cx, cy + 1)) {
                    var level_Map4: LevelMap = level.map;
                    var rpBitvar116: Int = 5;
                    var cellIdx: Int = cx + cy * level_Map4.wid;
                    var flag4: Bool;
                    if (cellIdx >= level_Map4.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot3: SpotFlags = level_Map4.fastSpots[cellIdx];
                        flag4 = fastSpot3 != null && (31 < rpBitvar116 ? fastSpot3.high : fastSpot3.low) & 1 << rpBitvar116 != 0;
                    }
                    flag3 = !flag4;
                } else {
                    flag3 = false;
                }
                if (!flag3 && (!isWaterSurface || areaAffect == null || areaAffect.a != 94 && (areaAffect.a != 88 || areaAffect.prevAffect != 94))) {
                    return false;
                }
            case 90:
                var level_Map6: LevelMap = level.map;
                var rpBitvar143: Int = 5;
                var cellIdx: Int = cx + cy * level_Map6.wid;
                var flag5: Bool;
                if (cellIdx >= level_Map6.fastSpots.length) {
                    flag5 = false;
                } else {
                    var fastSpot4: SpotFlags = level_Map6.fastSpots[cellIdx];
                    flag5 = fastSpot4 != null && (31 < rpBitvar143 ? fastSpot4.high : fastSpot4.low) & 1 << rpBitvar143 != 0;
                }
                if (flag5) {
                    return false;
                }
            case 92:
                var level_Map7: LevelMap = level.map;
                var flag6: Bool;
                if (!(level_Map7.hasColl(cx, cy + 1))) {
                    var level_Map8: LevelMap = level.map;
                    var rpBitvar185: Int = 5;
                    var cellIdx: Int = cx + (cy + 1) * level_Map8.wid;
                    var flag7: Bool;
                    if (cellIdx >= level_Map8.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot5: SpotFlags = level_Map8.fastSpots[cellIdx];
                        flag7 = fastSpot5 != null && (31 < rpBitvar185 ? fastSpot5.high : fastSpot5.low) & 1 << rpBitvar185 != 0;
                    }
                    flag6 = !flag7;
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    return false;
                }
            case 93:
                var level_Map9: LevelMap = level.map;
                var flag8: Bool;
                if (!(level_Map9.hasColl(cx, cy + 1))) {
                    var level_Map10: LevelMap = level.map;
                    var rpBitvar230: Int = 5;
                    var cellIdx: Int = cx + (cy + 1) * level_Map10.wid;
                    var flag9: Bool;
                    if (cellIdx >= level_Map10.fastSpots.length) {
                        flag9 = false;
                    } else {
                        var fastSpot6: SpotFlags = level_Map10.fastSpots[cellIdx];
                        flag9 = fastSpot6 != null && (31 < rpBitvar230 ? fastSpot6.high : fastSpot6.low) & 1 << rpBitvar230 != 0;
                    }
                    flag8 = !flag9;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    return false;
                }
            case 94:
                var level_Map11: LevelMap = level.map;
                var flag10: Bool;
                if (level_Map11.hasColl(cx, cy + 1)) {
                    var level_Map12: LevelMap = level.map;
                    var rpBitvar273: Int = 5;
                    var cellIdx: Int = cx + cy * level_Map12.wid;
                    var flag11: Bool;
                    if (cellIdx >= level_Map12.fastSpots.length) {
                        flag11 = false;
                    } else {
                        var fastSpot7: SpotFlags = level_Map12.fastSpots[cellIdx];
                        flag11 = fastSpot7 != null && (31 < rpBitvar273 ? fastSpot7.high : fastSpot7.low) & 1 << rpBitvar273 != 0;
                    }
                    flag10 = !flag11;
                } else {
                    flag10 = false;
                }
                if (!flag10 && !isWaterSurface) {
                    return false;
                }
            case 119:
                var level_Map13: LevelMap = level.map;
                var rpBitvar296: Int = 5;
                var cellIdx2: Int = cx + cy * level_Map13.wid;
                var flag12: Bool;
                if (cellIdx2 >= level_Map13.fastSpots.length) {
                    flag12 = false;
                } else {
                    var fastSpot8: SpotFlags = level_Map13.fastSpots[cellIdx2];
                    flag12 = fastSpot8 != null && (31 < rpBitvar296 ? fastSpot8.high : fastSpot8.low) & 1 << rpBitvar296 != 0;
                }
                if (flag12) {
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

    public static function waterPropagation(level: pr.Level, affect: Int, cx: Int, cy: Int, aoeMinS: Float, aoeMaxS: Float, aDurationS: Float, aValue: Float): Void {
        if (!tool.LevelAreaAffect.isValidPosFor(level, affect, cx, cy)) {
            return;
        }
        var level_Map: LevelMap = level.map;
        var fastAoeAcces: tool.LevelAreaAffect;
        if (cx >= 0 && cx < level_Map.wid && cy >= 0 && cy < level_Map.hei) {
            fastAoeAcces = level.fastAoeAccess[cx + cy * level.map.wid];
        } else {
            fastAoeAcces = null;
        }
        if (fastAoeAcces != null && fastAoeAcces.a == affect) {
            return;
        }
        var left: Int = cx;
        var right: Int = cx;
        while (true) {
            var level_Map2: LevelMap = level.map;
            var spotK9: Int = 5;
            var idx: Int = left - 1 + cy * level_Map2.wid;
            var flag: Bool;
            if (idx >= level_Map2.fastSpots.length) {
                flag = false;
            } else {
                var fastSpot: SpotFlags = level_Map2.fastSpots[idx];
                if (fastSpot != null && (spotK9 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK9 != 0) { flag = true; } else { flag = false; }
            }
            var noColl: Bool;
            if (flag) {
                var level_Map3: LevelMap = level.map;
                noColl = !(level_Map3.hasColl(left - 1, cy));
            } else {
                noColl = false;
            }
            if (!noColl) {
                break;
            }
            left--;
        }
        while (true) {
            var level_Map4: LevelMap = level.map;
            var spotK10: Int = 5;
            var idx: Int = left + 1 + cy * level_Map4.wid;
            var flag3: Bool;
            if (idx >= level_Map4.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot2: SpotFlags = level_Map4.fastSpots[idx];
                if (fastSpot2 != null && (spotK10 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK10 != 0) { flag3 = true; } else { flag3 = false; }
            }
            var noColl: Bool;
            if (flag3) {
                var level_Map5: LevelMap = level.map;
                noColl = !(level_Map5.hasColl(right + 1, cy));
            } else {
                noColl = false;
            }
            if (!noColl) {
                break;
            }
            right++;
        }
        for (ax in left...right + 1) {
            var diff: Float;
            diff = cx - ax;
            if (Math.random() < 1.0 - (diff < 0.0 ? -diff : diff) / 16.0) {
                level.addAreaAffectS(ax, cy, aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, null);
            }
        }
    }

    public static function electricityWaterPropagation(level: pr.Level, cx: Int, cy: Int, aDurationS: Float, aValue: Float): Void {
        tool.LevelAreaAffect.waterPropagation(level, 93, cx, cy, 2.0, 6.0, aDurationS, aValue);
    }

    public static function iceWaterPropagation(level: pr.Level, cx: Int, cy: Int, aDurationS: Float, aValue: Float): Void {
        tool.LevelAreaAffect.waterPropagation(level, 92, cx, cy, 9.0, 12.0, aDurationS, aValue);
    }

    public function init(x: Int, y: Int, durationS: Float, a: Int, aDurationS: Float, aValue: Float, affixes: Array<String>): Void {
        if (this.frames > 0.0 && this.cx + this.cy * this.level.map.wid < this.level.fastAoeAccess.length) {
            var levelFastAoeAccess: Array<tool.LevelAreaAffect> = cast this.level.fastAoeAccess;
            var cellIdx: Int = this.cx + this.cy * this.level.map.wid;
            levelFastAoeAccess[cellIdx] = null;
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
            var cellIdx: Int = this.cx + this.cy * this.level.map.wid;
            levelFastAoeAccess2[cellIdx] = this;
        }
        var levelCd: Pkg_libs_Cooldown = this.level.cd;
        var n3: Int = 0 | (this.cx + this.cy * this.level.map.wid & 4194303);
        levelCd._setF(n3, 0.1 * this.level.cd.baseFps, true, null);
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
        var levelMap: LevelMap = level.map;
        var levelAreaAffect: tool.LevelAreaAffect;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            levelAreaAffect = level.fastAoeAccess[x + y * level.map.wid];
        } else {
            levelAreaAffect = null;
        }
        if (levelAreaAffect != null && levelAreaAffect.a == 137) {
            var level2: pr.Level = this.level;
            var x2: Int = this.cx + 1;
            var y2: Int = this.cy;
            var levelMap: LevelMap = level2.map;
            var levelAreaAffect: tool.LevelAreaAffect;
            if (x2 >= 0 && x2 < levelMap.wid && y2 >= 0 && y2 < levelMap.hei) {
                levelAreaAffect = level2.fastAoeAccess[x2 + y2 * level2.map.wid];
            } else {
                levelAreaAffect = null;
            }
            levelAreaAffect.applyAnotherAffect(aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, affixes);
        }
        var level3: pr.Level = this.level;
        var x3: Int = this.cx - 1;
        var y3: Int = this.cy;
        var levelMap2: LevelMap = level3.map;
        var levelAreaAffect2: tool.LevelAreaAffect;
        if (x3 >= 0 && x3 < levelMap2.wid && y3 >= 0 && y3 < levelMap2.hei) {
            levelAreaAffect2 = level3.fastAoeAccess[x3 + y3 * level3.map.wid];
        } else {
            levelAreaAffect2 = null;
        }
        if (levelAreaAffect2 != null && levelAreaAffect2.a == 137) {
            var level4: pr.Level = this.level;
            var x4: Int = this.cx - 1;
            var y4: Int = this.cy;
            var levelMap: LevelMap = level4.map;
            var levelAreaAffect: tool.LevelAreaAffect;
            if (x4 >= 0 && x4 < levelMap.wid && y4 >= 0 && y4 < levelMap.hei) {
                levelAreaAffect = level4.fastAoeAccess[x4 + y4 * level4.map.wid];
            } else {
                levelAreaAffect = null;
            }
            levelAreaAffect.applyAnotherAffect(aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, affixes);
        }
        var levelMap3: LevelMap = this.level.map;
        var spotK1: Int = 5;
        var i1: Int = this.cx + 1 + (this.cy + 1) * levelMap3.wid;
        var f1: Bool;
        if (i1 >= levelMap3.fastSpots.length) {
            f1 = false;
        } else {
            var s1: SpotFlags = levelMap3.fastSpots[i1];
            if (s1 != null && (spotK1 > 31 ? s1.high : s1.low) & 1 << spotK1 != 0) { f1 = true; } else { f1 = false; }
        }
        if (f1) {
            tool.LevelAreaAffect.waterPropagation(this.level, affect, this.cx + 1, this.cy + 1, aoeMinS, aoeMaxS, aDurationS, aValue);
        }
        var levelMap4: LevelMap = this.level.map;
        var spotK2: Int = 5;
        var i2: Int = this.cx - 1 + (this.cy + 1) * levelMap4.wid;
        var f2: Bool;
        if (i2 >= levelMap4.fastSpots.length) {
            f2 = false;
        } else {
            var s2: SpotFlags = levelMap4.fastSpots[i2];
            if (s2 != null && (spotK2 > 31 ? s2.high : s2.low) & 1 << spotK2 != 0) { f2 = true; } else { f2 = false; }
        }
        if (f2) {
            tool.LevelAreaAffect.waterPropagation(this.level, affect, this.cx - 1, this.cy + 1, aoeMinS, aoeMaxS, aDurationS, aValue);
        }
    }

    public function applyTo(e: Entity): Void {
        if (!(0.0 < this.frames) || this.aDurationS <= 0.0 || e.cd.has("aoeApply" + this.a)) {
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
        var flag: Bool;
        switch (a2) {
            case 88:
                if (this.aValue == 0.0) {
                    return;
                }
                var levelMap: LevelMap = this.level.map;
                var cellIdx: Int = this.cx + this.cy * levelMap.wid;
                if (cellIdx >= levelMap.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap.fastSpots[cellIdx];
                    var spotK13: Int = 5;
                    if (fastSpot != null && (spotK13 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK13 != 0) { flag = true; } else { flag = false; }
                }
                if (flag) {
                    var tick: Float;
                    tick = 0.15;
                    if (!e.cd.hasSetS("fireInWater", tick, false)) {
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
                    var n2: Int;
                    n2 = 348127232 | (this.a & 2097151);
                    eCd2._setF(n2, 0.7 * e.cd.baseFps, false);
                }
            case 89, 90, 93, 94, 137:
                e.setAffectS(this.a, this.aDurationS, this.aValue, null);
                var eCd3: tool.Cooldown = e.cd;
                var n3: Int = 348127232 | (this.a & 2097151);
                eCd3._setF(n3, 0.7 * e.cd.baseFps, false);
            case 92:
                e.setAffectS(15, 0.4);
                var eCd4: tool.Cooldown = e.cd;
                var n4: Int = 348127232 | (this.a & 2097151);
                eCd4._setF(n4, 0.2 * e.cd.baseFps, false);
            case 119:
                e.setAffectS(this.a, this.aDurationS, this.aValue, null);
                e.setAffectS(89, this.aDurationS, this.aValue, null);
                e.setAffectS(90, this.aDurationS, this.aValue, null);
                var eCd5: tool.Cooldown = e.cd;
                var n5: Int = 348127232 | (this.a & 2097151);
                eCd5._setF(n5, 1.4 * e.cd.baseFps, false);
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
