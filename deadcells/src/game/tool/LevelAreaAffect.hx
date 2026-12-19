// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;

class LevelAreaAffect implements hxbit.Serializable {
    public static function isValidPosFor(level_: pr.Level, a: Int, cx: Int, cy: Int): Bool {
        var level_Map: LevelMap = level_.map;
        if (cx < 0 || cx >= level_Map.wid || cy < 0 || cy >= level_Map.hei || level_Map.collisions[cx + cy * level_Map.wid] & 1 != 0) {
            return false;
        }
        var level_Map2: LevelMap = level_.map;
        var var44: Int = cx + cy * level_Map2.wid;
        var var16: Bool;
        if (var44 >= level_Map2.fastSpots.length) {
            var16 = false;
        } else {
            var var17: SpotFlags = level_Map2.fastSpots[var44];
            if (var17 != null) {
                var var49: Int;
                if (31 < 5) {
                    var49 = var17.high;
                } else {
                    var49 = var17.low;
                }
                var16 = var49 & 1 << 5 != 0;
            } else {
                var16 = false;
            }
        }
        var isWaterSurface: Bool;
        if (var16) {
            var level_Map3: LevelMap = level_.map;
            var var57: Int = cx + (cy - 1) * level_Map3.wid;
            var var22: Bool;
            if (var57 >= level_Map3.fastSpots.length) {
                var22 = false;
            } else {
                var var62: SpotFlags;
                var62 = level_Map3.fastSpots[var57];
                if (var62 != null) {
                    var var66: Int;
                    if (31 < 5) {
                        var66 = var62.high;
                    } else {
                        var66 = var62.low;
                    }
                    var22 = var66 & 1 << 5 != 0;
                } else {
                    var22 = false;
                }
            }
            isWaterSurface = !var22;
        } else {
            isWaterSurface = false;
        }
        var areaAffect: tool.LevelAreaAffect;
        var var121: Bool;
        var var136: Bool;
        var var191: Bool;
        var var236: Bool;
        var var279: Bool;
        var var289: Bool;
        switch (a) {
            case 88:
                if (cx >= 0 && cx < level_.map.wid && cy >= 0 && cy < level_.map.hei) {
                    areaAffect = level_.fastAoeAccess[cx + cy * level_.map.wid];
                } else {
                    areaAffect = null;
                }
                var level_Map5: LevelMap = level_.map;
                if (cx < 0 || cx >= level_Map5.wid || cy + 1 < 0 || cy + 1 >= level_Map5.hei || level_Map5.collisions[cx + (cy + 1) * level_Map5.wid] & 1 != 0) {
                    var level_Map4: LevelMap;
                    level_Map4 = level_.map;
                    var var106: Int;
                    var106 = cx + cy * level_Map4.wid;
                    var var109: Bool;
                    if (var106 >= level_Map4.fastSpots.length) {
                        var109 = false;
                    } else {
                        var var112: SpotFlags;
                        var112 = level_Map4.fastSpots[var106];
                        if (var112 != null) {
                            var var116: Int;
                            if (31 < 5) {
                                var116 = var112.high;
                            } else {
                                var116 = var112.low;
                            }
                            var109 = var116 & 1 << 5 != 0;
                        } else {
                            var109 = false;
                        }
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
                var var133: Int = cx + cy * level_Map6.wid;
                if (var133 >= level_Map6.fastSpots.length) {
                    var136 = false;
                } else {
                    var var139: SpotFlags;
                    var139 = level_Map6.fastSpots[var133];
                    if (var139 != null) {
                        var var143: Int;
                        if (31 < 5) {
                            var143 = var139.high;
                        } else {
                            var143 = var139.low;
                        }
                        var136 = var143 & 1 << 5 != 0;
                    } else {
                        var136 = false;
                    }
                }
                if (var136) {
                    return false;
                }
            case 92:
                var level_Map7: LevelMap = level_.map;
                if (!(cx < 0 || cx >= level_Map7.wid || cy + 1 < 0 || cy + 1 >= level_Map7.hei || level_Map7.collisions[cx + (cy + 1) * level_Map7.wid] & 1 != 0)) {
                    var level_Map8: LevelMap;
                    level_Map8 = level_.map;
                    var var175: Int;
                    var175 = cx + (cy + 1) * level_Map8.wid;
                    var var178: Bool;
                    if (var175 >= level_Map8.fastSpots.length) {
                        var178 = false;
                    } else {
                        var var181: SpotFlags;
                        var181 = level_Map8.fastSpots[var175];
                        if (var181 != null) {
                            var var185: Int;
                            if (31 < 5) {
                                var185 = var181.high;
                            } else {
                                var185 = var181.low;
                            }
                            var178 = var185 & 1 << 5 != 0;
                        } else {
                            var178 = false;
                        }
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
                if (!(cx < 0 || cx >= level_Map9.wid || cy + 1 < 0 || cy + 1 >= level_Map9.hei || level_Map9.collisions[cx + (cy + 1) * level_Map9.wid] & 1 != 0)) {
                    var level_Map10: LevelMap;
                    level_Map10 = level_.map;
                    var var220: Int;
                    var220 = cx + (cy + 1) * level_Map10.wid;
                    var var223: Bool;
                    if (var220 >= level_Map10.fastSpots.length) {
                        var223 = false;
                    } else {
                        var var226: SpotFlags;
                        var226 = level_Map10.fastSpots[var220];
                        if (var226 != null) {
                            var var230: Int;
                            if (31 < 5) {
                                var230 = var226.high;
                            } else {
                                var230 = var226.low;
                            }
                            var223 = var230 & 1 << 5 != 0;
                        } else {
                            var223 = false;
                        }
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
                if (cx < 0 || cx >= level_Map11.wid || cy + 1 < 0 || cy + 1 >= level_Map11.hei || level_Map11.collisions[cx + (cy + 1) * level_Map11.wid] & 1 != 0) {
                    var level_Map12: LevelMap;
                    level_Map12 = level_.map;
                    var var263: Int;
                    var263 = cx + cy * level_Map12.wid;
                    var var266: Bool;
                    if (var263 >= level_Map12.fastSpots.length) {
                        var266 = false;
                    } else {
                        var var269: SpotFlags;
                        var269 = level_Map12.fastSpots[var263];
                        if (var269 != null) {
                            var var273: Int;
                            if (31 < 5) {
                                var273 = var269.high;
                            } else {
                                var273 = var269.low;
                            }
                            var266 = var273 & 1 << 5 != 0;
                        } else {
                            var266 = false;
                        }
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
                var var286: Int = cx + cy * level_Map13.wid;
                if (var286 >= level_Map13.fastSpots.length) {
                    var289 = false;
                } else {
                    var var292: SpotFlags;
                    var292 = level_Map13.fastSpots[var286];
                    if (var292 != null) {
                        var var296: Int;
                        if (31 < 5) {
                            var296 = var292.high;
                        } else {
                            var296 = var292.low;
                        }
                        var289 = var296 & 1 << 5 != 0;
                    } else {
                        var289 = false;
                    }
                }
                if (var289) {
                    return false;
                }
            case 137:
                return false;
        }
        return true;
    }

    public var level: pr.Level;
    public var cx: Int;
    public var cy: Int;
    public var frames: Float;
    public var initDurationF: Float;
    public var prevAffect: Null<Int>;
    public var a: Int;
    public var aDurationS: Float;
    public var aValue: Float;
    public var affixes: Array<String>;
    public var __uid: Int;

    public function new(l: pr.Level) {
        var var7: Int = hxbit.Serializer.SEQ << 24;
        var var10: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var10;
        this.__uid = var7 | var10;
        this.level = l;
        this.cx = 0;
        this.cy = 0;
        this.frames = 0.0;
    }

    public static function waterPropagation(level_: pr.Level, affect: Int, cx: Int, cy: Int, aoeMinS: Float, aoeMaxS: Float, aDurationS: Float, aValue: Float): Void {
        if (!tool.LevelAreaAffect.isValidPosFor(level_, affect, cx, cy)) {
            return;
        }
        var var15: tool.LevelAreaAffect;
        if (cx >= 0 && cx < level_.map.wid && cy >= 0 && cy < level_.map.hei) {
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
            var wid2: Int = level_Map2.wid;
            var var45: Int = left - 1 + cy * level_Map2.wid;
            var var23: Bool;
            if (var45 >= level_Map2.fastSpots.length) {
                var23 = false;
            } else {
                var var24: SpotFlags = level_Map2.fastSpots[var45];
                if (var24 != null) {
                    var var53: Int;
                    if (31 < 5) {
                        var53 = var24.high;
                    } else {
                        var53 = var24.low;
                    }
                    var23 = var53 & 1 << 5 != 0;
                } else {
                    var23 = false;
                }
            }
            var var72: Bool;
            if (var23) {
                var level_Map: LevelMap = level_.map;
                var72 = !(left - 1 < 0 || left - 1 >= level_Map.wid || cy < 0 || cy >= level_Map.hei || level_Map.collisions[left - 1 + cy * level_Map.wid] & 1 != 0);
            } else {
                var72 = false;
            }
            if (!var72) {
                break;
            }
            left--;
        }
        while (true) {
            var level_Map3: LevelMap = level_.map;
            var wid3: Int = level_Map3.wid;
            var var80: Int = left + 1 + cy * level_Map3.wid;
            var var83: Bool;
            if (var80 >= level_Map3.fastSpots.length) {
                var83 = false;
            } else {
                var var86: SpotFlags = level_Map3.fastSpots[var80];
                if (var86 != null) {
                    var var90: Int;
                    if (31 < 5) {
                        var90 = var86.high;
                    } else {
                        var90 = var86.low;
                    }
                    var83 = var90 & 1 << 5 != 0;
                } else {
                    var83 = false;
                }
            }
            var var115: Bool;
            if (var83) {
                var level_Map4: LevelMap = level_.map;
                var115 = !(right + 1 < 0 || right + 1 >= level_Map4.wid || cy < 0 || cy >= level_Map4.hei || level_Map4.collisions[right + 1 + cy * level_Map4.wid] & 1 != 0);
            } else {
                var115 = false;
            }
            if (!var115) {
                break;
            }
            right++;
        }
        var var118: Int = right + 1;
        for (ax in left...var118) {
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

    public static var __clid: Int = hxbit.Serializer.registerClass(tool.LevelAreaAffect);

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
        levelCd._setCd(var83, 0.1 * this.level.cd.baseFps, null);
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
        var level2: pr.Level = this.level;
        var var39: Int = this.cx + 1;
        var cy2: Int = this.cy;
        var var13: tool.LevelAreaAffect;
        if (var39 >= 0 && var39 < level2.map.wid && cy2 >= 0 && cy2 < level2.map.hei) {
            var13 = level2.fastAoeAccess[var39 + cy2 * level2.map.wid];
        } else {
            var13 = null;
        }
        if (var13 != null && var13.a == 137) {
            var level3: pr.Level = this.level;
            var var50: Int = this.cx + 1;
            var cy3: Int = this.cy;
            var var21: tool.LevelAreaAffect;
            if (var50 >= 0 && var50 < level3.map.wid && cy3 >= 0 && cy3 < level3.map.hei) {
                var21 = level3.fastAoeAccess[var50 + cy3 * level3.map.wid];
            } else {
                var21 = null;
            }
            var21.applyAnotherAffect(aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, affixes);
        }
        var level5: pr.Level = this.level;
        var var66: Int = this.cx - 1;
        var cy4: Int = this.cy;
        var var79: tool.LevelAreaAffect;
        if (var66 >= 0 && var66 < level5.map.wid && cy4 >= 0 && cy4 < level5.map.hei) {
            var79 = level5.fastAoeAccess[var66 + cy4 * level5.map.wid];
        } else {
            var79 = null;
        }
        if (var79 != null && var79.a == 137) {
            var level4: pr.Level = this.level;
            var var86: Int = this.cx - 1;
            var cy5: Int = this.cy;
            var var29: tool.LevelAreaAffect;
            if (var86 >= 0 && var86 < level4.map.wid && cy5 >= 0 && cy5 < level4.map.hei) {
                var29 = level4.fastAoeAccess[var86 + cy5 * level4.map.wid];
            } else {
                var29 = null;
            }
            var29.applyAnotherAffect(aoeMinS + Math.random() * (aoeMaxS - aoeMinS), affect, aDurationS, aValue, affixes);
        }
        var levelMap: LevelMap = this.level.map;
        var var113: Int = this.cx + 1 + (this.cy + 1) * levelMap.wid;
        var var33: Bool;
        if (var113 >= levelMap.fastSpots.length) {
            var33 = false;
        } else {
            var var34: SpotFlags = levelMap.fastSpots[var113];
            if (var34 != null) {
                var var121: Int;
                if (31 < 5) {
                    var121 = var34.high;
                } else {
                    var121 = var34.low;
                }
                var33 = var121 & 1 << 5 != 0;
            } else {
                var33 = false;
            }
        }
        if (var33) {
            tool.LevelAreaAffect.waterPropagation(this.level, affect, this.cx + 1, this.cy + 1, aoeMinS, aoeMaxS, aDurationS, aValue);
        }
        var levelMap2: LevelMap = this.level.map;
        var var143: Int = this.cx - 1 + (this.cy + 1) * levelMap2.wid;
        var var36: Bool;
        if (var143 >= levelMap2.fastSpots.length) {
            var36 = false;
        } else {
            var var148: SpotFlags = levelMap2.fastSpots[var143];
            if (var148 != null) {
                var var152: Int;
                if (31 < 5) {
                    var152 = var148.high;
                } else {
                    var152 = var148.low;
                }
                var36 = var152 & 1 << 5 != 0;
            } else {
                var36 = false;
            }
        }
        if (var36) {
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
                    if (var19 != null) {
                        var var53: Int;
                        if (31 < 5) {
                            var53 = var19.high;
                        } else {
                            var53 = var19.low;
                        }
                        var18 = var53 & 1 << 5 != 0;
                    } else {
                        var18 = false;
                    }
                }
                if (var18) {
                    var tick: Float;
                    tick = 0.15;
                    if (!e.cd._hasSetF(350224384, tick * e.cd.baseFps, false)) {
                        var atk: tool.atk.AttackData;
                        if (e._team == this.level.teamMob) {
                            atk = tool.atk.AttackUtils.createFromHero(null, this.aValue * tick * 2.0, null);
                        } else {
                            atk = tool.atk.AttackUtils.createFromMob(null, this.aValue * tick * 2.0, null);
                        }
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

    public function getCLID(): Int {
        return tool.LevelAreaAffect.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.level);
        var cx2: Int = this.cx;
        if (cx2 >= 0 && cx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cx2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cx2);
            @:privateAccess out4.pos += 4;
        }
        var cy2: Int = this.cy;
        if (cy2 >= 0 && cy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = cy2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), cy2);
            @:privateAccess out7.pos += 4;
        }
        var frames2: Float = this.frames;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), frames2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, frames2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var initDurationF2: Float = this.initDurationF;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), initDurationF2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, initDurationF2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        if (this.prevAffect == null) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = 1;
            var prevAffect2: Int = cast(this.prevAffect, Int);
            if (prevAffect2 >= 0 && prevAffect2 < 128) {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out12.b);
                var pos8: Int;
                pos8 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos8 + 1;
                b8[pos8] = prevAffect2;
            } else {
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                var b9: hl.Bytes;
                b9 = (@:privateAccess out13.b);
                var pos9: Int;
                pos9 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos9 + 1;
                b9[pos9] = 128;
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), prevAffect2);
                @:privateAccess out14.pos += 4;
            }
        }
        var a2: Int = this.a;
        if (a2 >= 0 && a2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out15.b);
            var pos10: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos10 + 1;
            b10[pos10] = a2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out16.b);
            var pos11: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos11 + 1;
            b11[pos11] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), a2);
            @:privateAccess out17.pos += 4;
        }
        var aDurationS2: Float = this.aDurationS;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), aDurationS2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, aDurationS2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        var aValue2: Float = this.aValue;
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), aValue2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, aValue2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var affixes2: Array<String> = cast this.affixes;
        if (affixes2 == null) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out20.b);
            var pos12: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos12 + 1;
            b12[pos12] = 0;
        } else {
            var var275: Int = affixes2.length + 1;
            if (var275 >= 0 && var275 < 128) {
                var out21: haxe.io.BytesBuffer;
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out21.b);
                var pos13: Int;
                pos13 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos13 + 1;
                b13[pos13] = var275;
            } else {
                var out22: haxe.io.BytesBuffer;
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                var b14: hl.Bytes;
                b14 = (@:privateAccess out22.b);
                var pos14: Int;
                pos14 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos14 + 1;
                b14[pos14] = 128;
                var out23: haxe.io.BytesBuffer;
                out23 = __ctx.out;
                if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), var275);
                @:privateAccess out23.pos += 4;
            }
            for (var17 in affixes2) {
                if (var17 == null) {
                    var out24: haxe.io.BytesBuffer;
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    var b15: hl.Bytes;
                    b15 = (@:privateAccess out24.b);
                    var pos15: Int;
                    pos15 = (@:privateAccess out24.pos);
                    @:privateAccess out24.pos = pos15 + 1;
                    b15[pos15] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var17, null);
                    var var320: Int;
                    var320 = ofString2.length + 1;
                    if (var320 >= 0 && var320 < 128) {
                        var out25: haxe.io.BytesBuffer;
                        out25 = __ctx.out;
                        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                            (@:privateAccess out25.__expand(0));
                        }
                        var b16: hl.Bytes;
                        b16 = (@:privateAccess out25.b);
                        var pos16: Int;
                        pos16 = (@:privateAccess out25.pos);
                        @:privateAccess out25.pos = pos16 + 1;
                        b16[pos16] = var320;
                    } else {
                        var out26: haxe.io.BytesBuffer;
                        out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        var b17: hl.Bytes;
                        b17 = (@:privateAccess out26.b);
                        var pos17: Int;
                        pos17 = (@:privateAccess out26.pos);
                        @:privateAccess out26.pos = pos17 + 1;
                        b17[pos17] = 128;
                        var out27: haxe.io.BytesBuffer;
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                            (@:privateAccess out27.__expand(0));
                        }
                        (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), var320);
                        @:privateAccess out27.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("level");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.fieldsNames.push("cx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("frames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("initDurationF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("prevAffect");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("a");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("aDurationS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("aValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("affixes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.LevelAreaAffect.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var e0: String;
        this.level = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
                var var31: Int = __ctx.input.get(__ctx.inPos++);
        if (var31 == 128) {
            var31 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cx = var31;
                var var42: Int = __ctx.input.get(__ctx.inPos++);
        if (var42 == 128) {
            var42 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cy = var42;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frames = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.initDurationF = float2;
                var get2: Int = __ctx.input.get(__ctx.inPos++);
        var v0: Int;
        if (get2 == 0) {
            this.prevAffect = null;
        } else {
                        v0 = __ctx.input.get(__ctx.inPos++);
            if (v0 == 128) {
                v0 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.prevAffect = v0;
        }
                v0 = __ctx.input.get(__ctx.inPos++);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.a = v0;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.aDurationS = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.aValue = float4;
                var var101: Int = __ctx.input.get(__ctx.inPos++);
        if (var101 == 128) {
            var101 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var19: Array<String>;
        if (var101 == 0) {
            var19 = null;
        } else {
            var19 = ([] : Array<String>);
            var var113: Int = var101 - 1;
            for (var22 in 0...var113) {
                                var var116: Int;
                                var116 = __ctx.input.get(__ctx.inPos++);
                if (var116 == 128) {
                    var116 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var116 == 0) {
                    e0 = null;
                } else {
                    e0 = __ctx.input.getString(__ctx.inPos, var116 - 1, null);
                    __ctx.inPos += var116 - 1;
                }
                var19[var22] = e0;
            }
        }
        this.affixes = var19;
    }
}
