// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;

class Decoy extends en.Mob {
    public static function create(owner: Entity, g: en.Grenade, i: tool.InventItem): en.mob.Decoy {
        var e: en.mob.Decoy = new en.mob.Decoy(owner, g, i);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [7928, 32068, 38538];

    @:s public var da: Float = 0.0;
    @:s public var talkId: Int;
    @:s public var item: tool.InventItem;

    public function new(owner: Entity, g: en.Grenade, i: tool.InventItem) {
        var probeFlag: Bool = false;
        var omitted: Null<Int> = null;
        var e: tool.Team.TeamIterator;
        var flag: Bool;
        var levelMap: LevelMap;
        var flag2: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag4: Bool;
        var levelMap4: LevelMap;
        var flag5: Bool;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag7: Bool;
        var levelMap7: LevelMap;
        var flag8: Bool;
        var flag9: Bool;
        var levelMap8: LevelMap;
        var levelMap9: LevelMap;
        var flag11: Bool;
        var levelMap10: LevelMap;
        var flag12: Bool;
        var levelMap11: LevelMap;
        var levelMap12: LevelMap;
        var flag14: Bool;
        var levelMap13: LevelMap;
        var flag15: Bool;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var dir: Int;
        var tier: Int = owner.getRelevantTierFor(i);
        super(owner._level, g.cx, g.cy, "Decoy", tier, tier);
        this.parent = owner;
        this.item = i;
        this.xr = g.xr;
        this.yr = g.yr;
        var dir2: Int = (g.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        super.set_team(owner._team);
        this.talkId = 0;
        this.hei = 52.800000000000004;
        this.radius = 14.399999999999999;
        this.bumpResistance = 0.85;
        var cd2: tool.Cooldown = this.cd;
        var checkedCooldown = this.cd;
        cd2.setF("talk", (0.5 + Math.random() * 0.5) * checkedCooldown.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        var item2: tool.InventItem = this.item;
        cd3.setF("alive", cast(item2.getItemData().props.duration, Float) * cd4.baseFps, false);
        this.isAlwaysUpdated = true;
        var value2: Null<Float> = 0.2;
        var value: Null<Float> = 0.3;
        if (value == null) {
            value = 0.1;
        }
        if (value2 == null) {
            value2 = 0.35;
        }
        this._level.fx.customMask(10204360, cast(value2, Float), 0.04, cast(value, Float), cast(value, Float) * 1.5, null);
        this._level.fx.smokeBomb((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 72.0, 10204360, null, null);
        var item3: tool.InventItem = this.item;
        owner.setAffectS(48, cast(item3.getItemData().props.duration, Float));
        this._level.lAudio.playEvent(hxd.Res.sfx.active.active_dummy_pop, null, null, null);
        for (e in (cast this._level.entitiesByClass.get(7928) : Array<en.mob.Decoy>)) {
            if (e != this) {
                e.destroy();
            }
        }
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (!Std.is(e, en.Mob)) {
                continue;
            }
            var e2: en.Mob = (cast e : en.Mob);
            if (e2.aTarget != owner) {
                if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                    flag = false;
                } else {
                    if (e2._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = e2._level.map;
                    }
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                        flag = levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1 != 0;
                    } else {
                        flag = true;
                    }
                }
                if (flag) {
                    var leftCx: Int = this.cx - 1;
                    flag2 = e2.sightCheckCase(leftCx, this.cy, (null : Null<Int>)) || e2.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
                } else {
                    var e3Cx2: Float = e2.cx;
                    var n13: Int = Std.int((e3Cx2 + e2.xr) * 24.0 / 24.0);
                    var e3Cy2: Float = e2.cy;
                    var value3: Float = (e3Cy2 + e2.yr) * 24.0;
                    var y: Int = Std.int((value3 - e2.hei * 0.5) / 24.0);
                    var cx5: Float = this.cx;
                    var n15: Int = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy5: Float = this.cy;
                    var value4: Float = (cy5 + this.yr) * 24.0;
                    var y2: Int = Std.int((value4 - this.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var n17: Int = n13;
                        var n6: Int = y;
                        var n18: Int = n15;
                        var n7: Int = y2;
                        if (e2._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = e2._level.map;
                        }
                        if (!(n13 >= 0 && n13 < levelMap2.wid && y >= 0 && y < levelMap2.hei) || (n13 >= 0 && n13 < levelMap2.wid && y >= 0 && y < levelMap2.hei ? levelMap2.collisions[n13 + y * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n13 + y * levelMap2.wid] & 4 == 0) {
                            if (probeFlag) {
                                if (e2._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = e2._level.map;
                                }
                                if (n13 >= 0 && n13 < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                                    if (levelMap3.collisions[n13 + y * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n13, y + 1)) {
                                            var rtIndex = y - 1;
                                            flag4 = n13 >= 0 && n13 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n13 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag4 = true;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                        if (!flag4) {
                            if (e2._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = e2._level.map;
                            }
                            var omitted2: Int = cast(omitted, Int);
                            var cellIdx: Int = n13 + y * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (omitted2 > 31 ? fastSpot.high : fastSpot.low) & 1 << omitted2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            if (e2._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = e2._level.map;
                            }
                            if (!(n15 >= 0 && n15 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) || (n15 >= 0 && n15 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei ? levelMap5.collisions[n15 + y2 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n15 + y2 * levelMap5.wid] & 4 == 0) {
                                if (probeFlag) {
                                    if (e2._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = e2._level.map;
                                    }
                                    if (n15 >= 0 && n15 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                        if (levelMap6.collisions[n15 + y2 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n15, y2 + 1)) {
                                                var rtIndex = y2 - 1;
                                                flag7 = n15 >= 0 && n15 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n15 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag7 = true;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = true;
                            }
                            if (!flag7) {
                                if (e2._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = e2._level.map;
                                }
                                var omitted3: Int = cast(omitted, Int);
                                var cellIdx: Int = n15 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (omitted3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << omitted3 != 0) { flag8 = true; } else { flag8 = false; }
                                }
                            } else {
                                flag8 = true;
                            }
                            flag9 = !flag8;
                        } else {
                            flag9 = true;
                        }
                        if (flag9) {
                            flag2 = false;
                        } else {
                            var dy: Int = y2 - y;
                            var diff: Int = n15 - n13;
                            var absDy: Int = (dy < 0 ? -dy : dy);
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var flag16: Bool = absDy > absDiff;
                            if (flag16) {
                                n17 = y;
                                n6 = n13;
                                n18 = y2;
                                n7 = n15;
                            }
                            if (n18 < n17) {
                                var n25: Int = n17;
                                n17 = n18;
                                n18 = n25;
                                var n26: Int = n6;
                                n6 = n7;
                                n7 = n26;
                            }
                            var diff2: Int = n18 - n17;
                            var diff3: Int = n7 - n6;
                            var absDiff2: Int = Math.floor(cast((diff3 < 0 ? -diff3 : diff3), Int));
                            var n30: Int = Math.floor(diff2 / 2.0);
                            var n11: Int = n6;
                            var n31: Int = (n6 < n7 ? 1 : -1);
                            var flag17: Bool = true;
                            if (flag16) {
                                for (i2 in n17...(n18 + 1)) {
                                    if (e2._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = e2._level.map;
                                    }
                                    if (!(n11 >= 0 && n11 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei) || (n11 >= 0 && n11 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei ? levelMap8.collisions[n11 + i2 * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n11 + i2 * levelMap8.wid] & 4 == 0) {
                                        if (probeFlag) {
                                            if (e2._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = e2._level.map;
                                            }
                                            if (n11 >= 0 && n11 < levelMap9.wid && i2 >= 0 && i2 < levelMap9.hei) {
                                                if (levelMap9.collisions[n11 + i2 * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n11, i2 + 1)) {
                                                        var rtIndex = i2 - 1;
                                                        flag11 = n11 >= 0 && n11 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n11 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag11 = true;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        if (e2._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = e2._level.map;
                                        }
                                        var omitted4: Int = cast(omitted, Int);
                                        var cellIdx: Int = n11 + i2 * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (omitted4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << omitted4 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int = n30 - absDiff2;
                                    n30 = diff;
                                    if (diff < 0) {
                                        n11 += n31;
                                        n30 += diff2;
                                    }
                                }
                            } else {
                                for (i3 in n17...(n18 + 1)) {
                                    if (e2._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = e2._level.map;
                                    }
                                    if (!(i3 >= 0 && i3 < levelMap11.wid && n11 >= 0 && n11 < levelMap11.hei) || (i3 >= 0 && i3 < levelMap11.wid && n11 >= 0 && n11 < levelMap11.hei ? levelMap11.collisions[i3 + n11 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i3 + n11 * levelMap11.wid] & 4 == 0) {
                                        if (probeFlag) {
                                            if (e2._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = e2._level.map;
                                            }
                                            if (i3 >= 0 && i3 < levelMap12.wid && n11 >= 0 && n11 < levelMap12.hei) {
                                                if (levelMap12.collisions[i3 + n11 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i3, n11 + 1)) {
                                                        var rtIndex = n11 - 1;
                                                        flag14 = i3 >= 0 && i3 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i3 + (rtIndex) * levelMap12.wid] & 512 != 0;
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
                                    if (!flag14) {
                                        if (e2._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = e2._level.map;
                                        }
                                        var omitted5: Int = cast(omitted, Int);
                                        var cellIdx: Int = i3 + n11 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (omitted5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << omitted5 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int = n30 - absDiff2;
                                    n30 = diff;
                                    if (diff < 0) {
                                        n11 += n31;
                                        n30 += diff2;
                                    }
                                }
                            }
                            flag2 = flag17;
                        }
                    } else {
                        var n36: Int = n13;
                        var n37: Int = y;
                        var n38: Int = n15;
                        var n39: Int = y2;
                        if (probeFlag) {
                            isPositionEmptyWithoutOneWay = e2.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = e2.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(n13, y) && isPositionEmptyWithoutOneWay(n15, y2))) {
                            flag2 = false;
                        } else {
                            var dy: Int = y2 - y;
                            var diff: Int = n15 - n13;
                            var absDy: Int = (dy < 0 ? -dy : dy);
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var flag18: Bool = absDy > absDiff;
                            if (flag18) {
                                n36 = y;
                                n37 = n13;
                                n38 = y2;
                                n39 = n15;
                            }
                            if (n38 < n36) {
                                var n44: Int = n36;
                                n36 = n38;
                                n38 = n44;
                                var n45: Int = n37;
                                n37 = n39;
                                n39 = n45;
                            }
                            var diff2: Int = n38 - n36;
                            var diff3: Int = n39 - n37;
                            var absDiff2: Int = Math.floor(cast((diff3 < 0 ? -diff3 : diff3), Int));
                            var n49: Int = Math.floor(diff2 / 2.0);
                            var n50: Int = n37;
                            var n51: Int = (n37 < n39 ? 1 : -1);
                            var flag19: Bool = true;
                            if (flag18) {
                                for (i4 in n36...(n38 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n50, i4)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int = n49 - absDiff2;
                                    n49 = diff;
                                    if (diff < 0) {
                                        n50 += n51;
                                        n49 += diff2;
                                    }
                                }
                            } else {
                                for (i5 in n36...(n38 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i5, n50)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int = n49 - absDiff2;
                                    n49 = diff;
                                    if (diff < 0) {
                                        n50 += n51;
                                        n49 += diff2;
                                    }
                                }
                            }
                            flag2 = flag19;
                        }
                    }
                }
            } else {
                flag2 = true;
            }
            if (flag2) {
                e2.removeAllThreatFor(owner);
                e2.addThreat(owner, 1.0);
                e2.addThreat(this, 50.0);
                if (owner == null) {
                    dir = e2.dir;
                } else {
                    var e3Cx4: Float = e2.cx;
                    var value5: Float = (e3Cx4 + e2.xr) * 24.0;
                    var ownerCx: Float = owner.cx;
                    if ((ownerCx + owner.xr) * 24.0 < value5) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                e2.bump(dir * 0.3, 0.0, null);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "decoy", 0.5, 0.95, null, true, null, null);
        super.setDepth(Const.DP_ROOM_FRONT);
        super.enableBar(13608596, false);
    }

    public override function behaviourAi(): Void {
    }

    public override function setDirDelayed(d: Int): Bool {
        return false;
    }

    public override function onTouch(e: Entity): Void {
        var dist: Float;
        var distSq: Float;
        var inRange: Bool;
        var flag2: Bool;
        var flag3: Bool;
        super.onTouch(e);
        if (Std.is(e, en.Mob) && super.isOpponent(e)) {
            if (e == null) {
                dist = 99999.0;
            } else {
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    distSq = (this.cx + this.xr - (e.cx + e.xr)) * (this.cx + this.xr - (e.cx + e.xr)) + (this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei)) * (this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei));
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 1.0;
        } else {
            inRange = false;
        }
        if (inRange) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = -1874853888 | (e.__uid & 2097151);
            var frames: Float = 0.6 * this.cd.baseFps;
            if (cd2.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                cd2._setF(n, frames, false);
                flag2 = false;
            }
            flag3 = !flag2;
        } else {
            flag3 = false;
        }
        if (flag3) {
            e.bump((e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * 0.1, 0.0, null);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var carrier: Entity;
        var carrier2: Entity;
        super.onDamage(a);
        if (a.carrier != null) {
            carrier = a.carrier;
        } else {
            carrier = a.source;
        }
        if (carrier != null) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var value: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            var spr: HSprite = this.spr;
            if (a.carrier != null) {
                carrier2 = a.carrier;
            } else {
                carrier2 = a.source;
            }
            spr.rotation += -((this.cx + this.xr) * 24.0 < (carrier2.cx + carrier2.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
        }
        if (a.source != null && a.isSuccess() && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource: Entity = a.source;
            aSource.dx *= 0.3;
            var aSource2: Entity = a.source;
            aSource2.dy *= 0.3;
            var aSource3: Entity = a.source;
            aSource3.bdx *= 0.3;
            var aSource4: Entity = a.source;
            aSource4.bdy *= 0.3;
            a.source.setAffectS(8, 0.5 * a.source.getDiminishingFactor(55, 1, 5, null));
        }
        this._level.lAudio.playEventAt(hxd.Res.sfx.weapon.weapon_shield_block, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX *= -1.0;
        this.da += (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var da: Float = this.da;
        if ((da < 0.0 ? -da : da) >= 0.5) {
            var da2: Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3: HSprite = this.spr;
        var value: Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.rotation = (value < -1.57 ? -1.57 : (value > 1.57 ? 1.57 : value));
        this.da *= Math.pow(0.9, super.get_tmod());
    }

    public override function onDie(): Void {
        super.onDie();
        this.detonate();
    }

    public function detonate(): Void {
        var kindId: String;
        var downcast: en.Hero;
        var e: tool.Team.TeamIterator;
        var dist: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var value2: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var value3: Float;
        var hei2: Float;
        var value4: Float;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var value5: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var value6: Float;
        var e2Hei: Float;
        var value7: Float;
        var flag: Bool;
        var flag2: Bool;
        var levelMap: LevelMap;
        var e2Cx3: Int;
        var e2Cy3: Int;
        var wid2: Int;
        var e2Cx4: Int;
        var n2: Int;
        var e2Cy4: Int;
        var tr0_var361_2: Bool;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var n3: Int;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var value8: Float;
        var hei3: Float;
        var n4: Int;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr2: Float;
        var n5: Int;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr2: Float;
        var value9: Float;
        var e2Hei2: Float;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var levelMap2: LevelMap;
        var wid3: Int;
        var flag3: Bool;
        var wid5: Int;
        var levelMap3: LevelMap;
        var list: Array<Int>;
        var n11: Int;
        var n12: Int;
        var n13: Int;
        var flag4: Bool;
        var levelMap4: LevelMap;
        var n14: Int;
        var wid6: Int;
        var n15: Int;
        var flag5: Bool;
        var fastSpots2: Array<SpotFlags>;
        var spotFlags: SpotFlags;
        var n16: Int;
        var levelMap5: LevelMap;
        var wid7: Int;
        var flag6: Bool;
        var wid8: Int;
        var levelMap6: LevelMap;
        var list2: Array<Int>;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var flag7: Bool;
        var levelMap7: LevelMap;
        var n20: Int;
        var wid9: Int;
        var n21: Int;
        var flag8: Bool;
        var fastSpots3: Array<SpotFlags>;
        var spotFlags2: SpotFlags;
        var n22: Int;
        var flag9: Bool;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var flag10: Bool;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var n34: Int;
        var flag11: Bool;
        var n35: Int;
        var levelMap8: LevelMap;
        var wid4: Int;
        var flag12: Bool;
        var wid10: Int;
        var levelMap9: LevelMap;
        var list3: Array<Int>;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var flag13: Bool;
        var levelMap10: LevelMap;
        var n39: Int;
        var wid11: Int;
        var n40: Int;
        var flag14: Bool;
        var fastSpots4: Array<SpotFlags>;
        var spotFlags3: SpotFlags;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var levelMap11: LevelMap;
        var wid12: Int;
        var flag15: Bool;
        var wid13: Int;
        var levelMap12: LevelMap;
        var list4: Array<Int>;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var flag16: Bool;
        var levelMap13: LevelMap;
        var n47: Int;
        var wid14: Int;
        var n48: Int;
        var flag17: Bool;
        var fastSpots5: Array<SpotFlags>;
        var spotFlags4: SpotFlags;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var fn: ((Int, Int) -> Bool);
        var n55: Int;
        var n56: Int;
        var n57: Int;
        var n58: Int;
        var flag18: Bool;
        var n59: Int;
        var n60: Int;
        var n61: Int;
        var n62: Int;
        var n63: Int;
        var n64: Int;
        var n65: Int;
        var n66: Int;
        var flag19: Bool;
        var n67: Int;
        var flag20: Bool;
        var n68: Int;
        var n69: Int;
        var flag21: Bool;
        var n70: Int;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var itemData: Rows.ItemRow2;
        var props4: Rows.ItemRowProps;
        var debuff: Null<Float>;
        var flag22: Bool;
        var dist2: Float;
        var distSq: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var value12: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var value13: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var value14: Float;
        var hei4: Float;
        var value15: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var value16: Float;
        var entityHei: Float;
        var value17: Float;
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var itemData2: Rows.ItemRow2;
        var props5: Rows.ItemRowProps;
        var distance: Null<Float>;
        var level2: pr.Level;
        var gameHero: en.Hero;
        var item12: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var itemData3: Rows.ItemRow2;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            item3._itemData = dataItem.byId.get(kindId);
        }
        var r: Float = 24.0 * cast(item3._itemData.props.distance, Float);
        this._level.fx.decoyExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r);
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_grenade_explo, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        this._level.viewport.shakeS(0.7, 1.5, 2.0);
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            item4._itemData = dataItem2.byId.get(kindId);
        }
        var throwPow: Null<Float> = item4._itemData.props.bump;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item5.kind;
            switch (kind4) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            item5._itemData = dataItem3.byId.get(kindId);
        }
        var n: Null<Int> = item5._itemData.props.count;
        var n71: Int = 0;
        while (true) {
            if (n71 >= cast(n, Int)) {
                break;
            }
            var i: Int = n71;
            n71++;
            var parent: Entity = this.parent;
            downcast = Std.downcast(parent, en.Hero);
            var item6: tool.InventItem = this.item;
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item7.kind;
                switch (kind5) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                item7._itemData = dataItem4.byId.get(kindId);
            }
            var itemData4: Rows.ItemRow2 = (cast item7._itemData);
            var props2: Rows.ItemRowProps = item7._itemData.props;
            var castTime2: Null<Float> = props2.castTime;
            var castTime3: Float = cast(props2.castTime, Float);
            var value18: Float = 0.8 * i / cast(n, Int);
            var e: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(downcast, item6, castTime3 * (0.2 + value18));
            e.init();
            var cx2: Int = this.cx;
            var cx3: Float = this.cx;
            var xr2: Float = this.xr;
            var value19: Float = cx3 + this.xr;
            var cy2: Int = this.cy;
            var cy3: Float = this.cy;
            var yr2: Float = this.yr;
            e.setPosPixel(value19 * 24.0, (cy3 + this.yr) * 24.0 - 1.0);
            e.throwFree(-cast(throwPow, Float) * 0.5 + cast(throwPow, Float) * i / (cast(n, Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
        }
        var hasHitSomething: Bool = false;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                if (e == null) {
                    dist = 99999.0;
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    value2 = (cx5 + this.xr) * 24.0;
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    value3 = (cy5 + this.yr) * 24.0;
                    hei2 = this.hei;
                    value4 = value3 - this.hei * 0.5;
                    e2Cx = e.cx;
                    e2Cx2 = e.cx;
                    e2Xr = e.xr;
                    value5 = (e2Cx2 + e.xr) * 24.0;
                    e2Cy = e.cy;
                    e2Cy2 = e.cy;
                    e2Yr = e.yr;
                    value6 = (e2Cy2 + e.yr) * 24.0;
                    e2Hei = e.hei;
                    value7 = e.hei * 0.5;
                    dist = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - (value6 - value7)) * (value4 - (value6 - value7)));
                }
                flag = dist <= r;
            } else {
                flag = false;
            }
            if (flag) {
                var levelMap: level.LevelMap;
                var levelMap2: level.LevelMap;
                var levelMap3: level.LevelMap;
                var levelMap4: level.LevelMap;
                var fastSpot: level.LevelTypes.SpotFlags;
                var levelMap5: level.LevelMap;
                var levelMap6: level.LevelMap;
                var levelMap7: level.LevelMap;
                var fastSpot2: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var levelMap8: level.LevelMap;
                var levelMap9: level.LevelMap;
                var levelMap10: level.LevelMap;
                var fastSpot3: level.LevelTypes.SpotFlags;
                var levelMap11: level.LevelMap;
                var levelMap12: level.LevelMap;
                var levelMap13: level.LevelMap;
                var fastSpot4: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr0_eCx: Int = e.cx;
                    var tr0_eCy: Int = e.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = cx;
                        var tr0_var29: Int = centerCy;
                        var tr0_var30: Int = eCx;
                        var tr0_var31: Int = eCenterCy;
                        if ((this : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (this : Entity)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var tr0_rtIndex = centerCy - 1;
                                            tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if ((this : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((this : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (this : Entity)._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var tr0_rtIndex = eCenterCy - 1;
                                                tr0_var44 = eCx >= 0 && eCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if ((this : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - centerCy;
                            var diff2: Int = eCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = centerCy;
                                tr0_var29 = cx;
                                tr0_var30 = eCenterCy;
                                tr0_var31 = eCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = cx;
                        var tr0_var599: Int = centerCy;
                        var tr0_var600: Int = eCx;
                        var tr0_var601: Int = eCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(cx, centerCy) && tr0_var61(eCx, eCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - centerCy;
                            var diff2: Int = eCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = centerCy;
                                tr0_var599 = cx;
                                tr0_var600 = eCenterCy;
                                tr0_var601 = eCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var item9: tool.InventItem = this.item;
                var item10: tool.InventItem = this.item;
                if (item10._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item10.kind;
                    switch (kind6) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    byId3 = dataItem5.byId;
                    item10._itemData = dataItem5.byId.get(kindId);
                }
                var itemData5: Rows.ItemRow2 = (cast item10._itemData);
                var props3: Rows.ItemRowProps = item10._itemData.props;
                var power: Dynamic = props3.power2;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item9, props3.power2);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = item8.kind;
                        switch (kind7) {
                            case Weapon(id):
                                kindId = id;
                            case Active(id):
                                kindId = id;
                            case Talisman(id):
                                kindId = id;
                            case BagItem(id):
                                kindId = id;
                            case __D_Passive:
                                kindId = null;
                            case Consumable(id):
                                kindId = id;
                            case PreciousLoot(id):
                                kindId = id;
                            case Meta(id):
                                kindId = id;
                            case Perk(id):
                                kindId = id;
                            case Skin(id):
                                kindId = id;
                            case Head(id):
                                kindId = id;
                            case Aspect(id):
                                kindId = id;
                            case BossRushStatueUnlock(id):
                                kindId = id;
                        }
                        byId4 = dataItem6.byId;
                        item8._itemData = dataItem6.byId.get(kindId);
                    }
                    itemData = (cast item8._itemData);
                    props4 = item8._itemData.props;
                    debuff = props4.debuff;
                    e.setAffectS(8, cast(props4.debuff, Float));
                    hasHitSomething = true;
                }
            }
        }
        if (this._level != null) {
            var n72: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                flag22 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag22 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n72 != null) {
                        flag22 = infosFlagsProps.gameplayFlags & 1 << cast(n72, Int) != 0;
                    } else {
                        if (null != null) {
                            flag22 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag22 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag22 = false;
        }
        if (flag22) {
            for (entity in this._level.listCurrentQuadElements) {
                if (entity == null) {
                    dist2 = 99999.0;
                } else {
                    if (entity == null) {
                        distSq = 99999.0;
                    } else {
                        cx8 = this.cx;
                        cx9 = this.cx;
                        xr5 = this.xr;
                        value12 = cx9 + this.xr;
                        entityCx = entity.cx;
                        entityCx2 = entity.cx;
                        entityXr = entity.xr;
                        value13 = value12 - (entityCx2 + entity.xr);
                        cy8 = this.cy;
                        cy9 = this.cy;
                        yr5 = this.yr;
                        value14 = cy9 + this.yr;
                        hei4 = this.hei;
                        value15 = value14 - 0.020833333333333332 * this.hei;
                        entityCy = entity.cy;
                        entityCy2 = entity.cy;
                        entityYr = entity.yr;
                        value16 = entityCy2 + entity.yr;
                        entityHei = entity.hei;
                        value17 = value16 - 0.020833333333333332 * entity.hei;
                        distSq = value13 * value13 + (value15 - value17) * (value15 - value17);
                    }
                    dist2 = Math.sqrt(distSq);
                }
                item11 = this.item;
                if (item11._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item11.kind;
                    switch (kind8) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    byId5 = dataItem7.byId;
                    item11._itemData = dataItem7.byId.get(kindId);
                }
                itemData2 = (cast item11._itemData);
                props5 = item11._itemData.props;
                distance = props5.distance;
                if (dist2 < cast(props5.distance, Float)) {
                    level2 = this._level;
                    gameHero = this._level.game.hero;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        dataItem8 = Data.item;
                        kind9 = item12.kind;
                        switch (kind9) {
                            case Weapon(id):
                                kindId = id;
                            case Active(id):
                                kindId = id;
                            case Talisman(id):
                                kindId = id;
                            case BagItem(id):
                                kindId = id;
                            case __D_Passive:
                                kindId = null;
                            case Consumable(id):
                                kindId = id;
                            case PreciousLoot(id):
                                kindId = id;
                            case Meta(id):
                                kindId = id;
                            case Perk(id):
                                kindId = id;
                            case Skin(id):
                                kindId = id;
                            case Head(id):
                                kindId = id;
                            case Aspect(id):
                                kindId = id;
                            case BossRushStatueUnlock(id):
                                kindId = id;
                        }
                        byId6 = dataItem8.byId;
                        item12._itemData = dataItem8.byId.get(kindId);
                    }
                    itemData3 = (cast item12._itemData);
                    tool.atk.AttackUtils.createFromHeroAndHit(gameHero, item12._itemData.props.power2, null, entity);
                }
            }
        }
        var hero: en.Hero = (cast this.parent : en.Hero);
        if (this.item.hasAffix("Foolproof") && !hasHitSomething) {
            hero.resetCooldownForItem(this.item);
        } else {
            var item13: tool.InventItem = this.item;
            var item14: tool.InventItem = this.item;
            if (item14._itemData == null) {
                dataItem9 = Data.item;
                kind10 = item14.kind;
                switch (kind10) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item14._itemData = dataItem9.byId.get(kindId);
            }
            hero.startCooldownForItem(item13, item14._itemData.props.cooldown);
        }
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.updateDeployedBuffs();
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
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
        if (flag && !this.cd.hasSetS("talk", (3.0 + Math.random() * 2.0), false)) {
            var talkId: Int = this.talkId;
            var str: String = switch (talkId) {
                case 0: Lang.t.get("Tapez moi !",null);
                case 1: Lang.t.get("Je suis sans défense !",null);
                case 2: Lang.t.get("Hey bande de nazes !",null);
                default: Lang.t.get("Je suis là !",null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(str, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            this.talkId++;
            if (this.talkId > 3) {
                this.talkId = 0;
            }
            var spr: HSprite = this.spr;
            var rotation: Float = spr.rotation + (0.25 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
            spr.rotation = rotation;
        }
        if (!this.cd.has("alive")) {
            this.detonate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Decoy.__eclids;
    }
}
