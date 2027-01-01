// This file has been completely decompiled.
package tool;

import level.LevelMap;

class TargetHelper {
    public var owner: Entity;
    public var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }>;

    public function new(all: Array<Entity>) {
        var allLength: Int = all.length;
        var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
        if (allLength > 0) {
            currents[allLength - 1] = cast null;
        }
        this.currents = currents;
        var i: Int = 0;
        for (e in all) {
            this.currents[i] = { out: false, score: cast 0, e: e };
            i++;
        }
    }

    public function init(e: Entity): tool.TargetHelper {
        this.owner = e;
        for (c in this.currents) {
            c.score = 0.0;
            c.out = c.e == e;
        }
        return this;
    }

    public function add(e: Entity): Void {
        var old: Array<{ var e: Entity; var out: Bool; var score: Float; }> = cast this.currents;
        var nextOldCount: Int = old.length + 1;
        var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
        if (nextOldCount > 0) {
            currents[nextOldCount - 1] = cast null;
        }
        this.currents = currents;
        (cast this.currents : hl.types.ArrayBase).blit(0, cast old, 0, old.length);
        var prevCurrentCount: Int = this.currents.length - 1;
        this.currents[prevCurrentCount] = { e: e, out: false, score: cast 0 };
    }

    public function remove(e: Entity): Void {
        var idx: Int = -1;
        var currentsLength: Int = this.currents.length;
        for (i in 0...currentsLength) {
            if (this.currents[i].e == e) {
                idx = i;
                break;
            }
        }
        if (idx != -1) {
            var old: Array<{ var e: Entity; var out: Bool; var score: Float; }> = cast this.currents;
            var prevOldCount: Int = old.length - 1;
            var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
            if (prevOldCount > 0) {
                currents[prevOldCount - 1] = cast null;
            }
            this.currents = currents;
            if (idx > 0) {
                (cast this.currents : hl.types.ArrayBase).blit(0, cast old, 0, idx);
            }
            (cast this.currents : hl.types.ArrayBase).blit(idx, cast old, idx + 1, old.length - idx - 1);
        }
    }

    public function filterByArea(a: tool.Area): Void {
        for (t in this.currents) {
            var flag: Bool;
            if (!t.out) {
                var tE: Entity = t.e;
                var flag2: Bool;
                if (tE.life > 0 && !tE.destroyed) {
                    if (tE.useRectHitbox) {
                        if (a.isCircle) {
                            var value: Float;
                            if (a.relativeTo == null) {
                                value = a.x;
                            } else {
                                var aRelativeTo: Entity = a.relativeTo;
                                value = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag3: Bool;
                            if (value >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (a.relativeTo == null) {
                                    value2 = a.x;
                                } else {
                                    var aRelativeTo2: Entity = a.relativeTo;
                                    value2 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag3 = value2 < (tE.cx + tE.xr) * 24.0 + tE.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            var flag4: Bool;
                            if (flag3) {
                                var value3: Float;
                                if (a.relativeTo == null) {
                                    value3 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo3: Entity = a.relativeTo;
                                        value3 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity = a.relativeTo;
                                        value3 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                flag4 = value3 >= (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - tE.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                var value4: Float;
                                if (a.relativeTo == null) {
                                    value4 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo5: Entity = a.relativeTo;
                                        value4 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity = a.relativeTo;
                                        value4 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                flag2 = value4 < (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 + tE.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                        } else {
                            var value5: Float;
                            if (a.relativeTo == null) {
                                value5 = a.x;
                            } else {
                                var aRelativeTo7: Entity = a.relativeTo;
                                value5 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag5: Bool;
                            if (value5 >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx * 0.5) {
                                var value6: Float;
                                if (a.relativeTo == null) {
                                    value6 = a.x;
                                } else {
                                    var aRelativeTo8: Entity = a.relativeTo;
                                    value6 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag5 = value6 < (tE.cx + tE.xr) * 24.0 + tE.radius + a.widPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var value7: Float;
                                if (a.relativeTo == null) {
                                    value7 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo9: Entity = a.relativeTo;
                                        value7 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity = a.relativeTo;
                                        value7 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                flag6 = value7 >= (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - tE.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                flag6 = false;
                            }
                            if (flag6) {
                                var value8: Float;
                                if (a.relativeTo == null) {
                                    value8 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo11: Entity = a.relativeTo;
                                        value8 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity = a.relativeTo;
                                        value8 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                flag2 = value8 < (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 + tE.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var value9: Float;
                            if (a.relativeTo == null) {
                                value9 = a.x;
                            } else {
                                var aRelativeTo13: Entity = a.relativeTo;
                                value9 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var value10: Float;
                            if (a.relativeTo == null) {
                                value10 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity = a.relativeTo;
                                    value10 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity = a.relativeTo;
                                    value10 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var tEX: Float = (tE.cx + tE.xr) * 24.0;
                            var tECenterY: Float = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5;
                            flag2 = (value9 - tEX) * (value9 - tEX) + (value10 - tECenterY) * (value10 - tECenterY) <= (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius);
                        } else {
                            var value13: Float;
                            if (a.relativeTo == null) {
                                value13 = a.x;
                            } else {
                                var aRelativeTo16: Entity = a.relativeTo;
                                value13 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((tE.cx + tE.xr) * 24.0 >= value13 - a.widPx * 0.5 - tE.radius * 0.75) {
                                var value14: Float;
                                if (a.relativeTo == null) {
                                    value14 = a.x;
                                } else {
                                    var aRelativeTo17: Entity = a.relativeTo;
                                    value14 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag7 = (tE.cx + tE.xr) * 24.0 < value14 + a.widPx * 0.5 + tE.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value15: Float;
                                if (a.relativeTo == null) {
                                    value15 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity = a.relativeTo;
                                        value15 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity = a.relativeTo;
                                        value15 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                flag8 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 >= value15 - a.heiPx * 0.5 - tE.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value16: Float;
                                if (a.relativeTo == null) {
                                    value16 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo20: Entity = a.relativeTo;
                                        value16 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity = a.relativeTo;
                                        value16 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                    }
                                }
                                flag2 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 < value16 + a.heiPx * 0.5 + tE.radius * 0.75;
                            } else {
                                flag2 = false;
                            }
                        }
                    }
                } else {
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                t.out = true;
            }
        }
    }

    public function filterByDistance(maxDistCase: Float, pow: Null<Float> = 1.0, origin: Entity): Void {
        var d: Float;
        for (t in this.currents) {
            if (!t.out) {
                var origin2: Entity = (origin != null ? origin : this.owner);
                var tE: Entity = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var dx: Float = origin2.cx + origin2.xr - (tE.cx + tE.xr);
                    var originCenterY: Float = origin2.cy + origin2.yr - 0.020833333333333332 * origin2.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = dx * dx + originCenterY * originCenterY;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var value3: Float = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow, Float) * (1.0 - (value3 > 1.0 ? 1.0 : value3));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function filterByGrenadeDistance(maxDistCase: Float, pow: Null<Float> = 1.0): Void {
        var d: Float;
        var max: Float;
        for (t in this.currents) {
            if (!t.out) {
                var owner: Entity;
                owner = this.owner;
                var tE: Entity = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var dx: Float = owner.cx + owner.xr - (tE.cx + tE.xr);
                    var ownerCenterY: Float = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = dx * dx + ownerCenterY * ownerCenterY;
                }
                max = maxDistCase + t.e.radius / 24.0;
                if (max * max >= d) {
                    var value3: Float = d / (max * max);
                    t.score += cast(pow, Float) * (1.0 - (value3 > 1.0 ? 1.0 : value3));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function scoreDistance(maxDistCase: Float, multiplier: Float = 1.0): Void {
        var d: Float;
        for (t in this.currents) {
            if (!t.out) {
                var owner: Entity;
                owner = this.owner;
                var tE: Entity = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var dx: Float = owner.cx + owner.xr - (tE.cx + tE.xr);
                    var ownerCenterY: Float = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = dx * dx + ownerCenterY * ownerCenterY;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var value3: Float = d / (maxDistCase * maxDistCase);
                    t.score += multiplier * (1.0 - (value3 > 1.0 ? 1.0 : value3));
                }
            }
        }
    }

    public function scoreOne(e: Entity, s: Float): Void {
        for (t in this.currents) {
            if (!t.out && t.e == e) {
                t.score += s;
                break;
            }
        }
    }

    public function flyingMob(pow: Float): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.Mob)) {
                var tE: en.Mob = (cast t.e : en.Mob);
                if (tE.infos.genTags.has(Data.Mob_genTags.Flying)) {
                    t.score += pow;
                }
            }
        }
    }

    public function importantMob(pow: Float): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.Mob)) {
                var flag: Bool;
                if (!(cast t.e : en.Mob).elite) {
                    var tE: en.Mob = (cast t.e : en.Mob);
                    flag = tE.infos.genTags.has(Data.Mob_genTags.WorldBoss);
                } else {
                    flag = true;
                }
                if (flag) {
                    t.score += pow;
                }
            }
        }
    }

    public function closestTo(e: Entity, maxDistCase: Float, pow: Null<Float> = 1.0): Void {
        var d: Float;
        for (t in this.currents) {
            if (!t.out) {
                var tE: Entity = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var dx: Float = e.cx + e.xr - (tE.cx + tE.xr);
                    var eCenterY: Float = e.cy + e.yr - 0.020833333333333332 * e.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = dx * dx + eCenterY * eCenterY;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var value3: Float = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow, Float) * (1.0 - (value3 > 1.0 ? 1.0 : value3));
                } else {
                    t.score = 0.0;
                }
            }
        }
    }

    public function filterByClass(c: Class<Dynamic>): Void {
        for (t in this.currents) {
            if (!t.out && !Std.is(t.e, c)) {
                t.out = true;
            }
        }
    }

    public function removeBreakables(): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.inter.BreakableProp)) {
                t.out = true;
            }
        }
    }

    public function is(c: Class<Dynamic>, pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, c)) {
                t.score += cast(pow, Float);
            }
        }
    }

    public function weaks(pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var tScore: Float = t.score;
                var pow: Null<Float> = (t.e.maxLife <= 50 ? pow : cast 0);
                t.score = tScore + cast(pow, Float);
            }
        }
    }

    public function wounded(pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var lifeRatio: Float = t.e.life / t.e.maxLife;
                t.score += cast(pow, Float) * (1.0 - (lifeRatio < 0.0 ? 0.0 : (lifeRatio > 1.0 ? 1.0 : lifeRatio)));
            }
        }
    }

    public function same(e: Entity, pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var tScore: Float = t.score;
                var pow: Null<Float> = (e == t.e ? pow : cast 0);
                t.score = tScore + cast(pow, Float);
            }
        }
    }

    public function canBeElite(pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            var tE: en.Mob;
            var canBeElite2: Bool;
            if (!t.out && Std.is(t.e, en.Mob)) {
                tE = (cast t.e : en.Mob);
                canBeElite2 = tE.infos.canBeElite;
            } else {
                canBeElite2 = false;
            }
            if (canBeElite2) {
                t.score += cast(pow, Float);
            }
        }
    }

    public function keepIf(f: ((Entity) -> Bool)): Void {
        for (t in this.currents) {
            if (!t.out && !f(t.e)) {
                t.out = true;
            }
        }
    }

    public function removeIf(f: ((Entity) -> Bool)): Void {
        for (t in this.currents) {
            if (!t.out && f(t.e)) {
                t.out = true;
            }
        }
    }

    public function filterOutIf(f: ((Entity) -> Bool)): Void {
        for (t in this.currents) {
            if (!t.out && f(t.e)) {
                t.out = true;
            }
        }
    }

    public function filterByDeltaCells(cells: haxe.ds.IntMap<en.Active.DeltaCell>): Void {
        for (t in this.currents) {
            if (t.out || cells.exists(Const.coordId((t.e.cx : Int) - this.owner.cx, (t.e.cy : Int) - this.owner.cy))) {
                continue;
            }
            t.out = true;
        }
    }

    public function filterBySight(otherSource: Entity, ignoreOneWay: Bool = false, ignoreSpotType: Null<Int>): Void {
        var owner2: Entity = this.owner;
        var lMap:LevelMap = owner2.getLevelMap();
        for (t in this.currents) {
            if (t.out) {
                continue;
            }
            var tE: Entity = t.e;
            var eCx: Int = tE.cx;
            var tE4: Entity = t.e;
            var eCy: Int = tE4.cy;
            if (lMap.hasColl(eCx, eCy)) {
                if (Std.is(t.e, en.inter.BreakableWall)) {
                    var source = otherSource == null ? this.owner : otherSource;
                    var tE2: Entity = t.e;
                    var wall: en.inter.BreakableWall = (cast tE2 : en.inter.BreakableWall);
                    var wallCwid: Int = wall.cwid;
                    var halfWid: Int = Std.int(wallCwid * 0.5);
                    var wallChei: Int = wall.chei;
                    var halfHei: Int = Std.int(wallChei * 0.5);
                    t.out = !source.sightCheckCase(t.e.cx - halfWid - 1, t.e.cy - halfHei, ignoreOneWay, ignoreSpotType) && !source.sightCheckCase(t.e.cx + halfWid + 1, t.e.cy - halfHei, ignoreOneWay, ignoreSpotType);
                    continue;
                }
                if (Std.is(t.e, en.inter.Door) || Std.is(t.e, en.inter.HiddenBlock)) {
                    var source = otherSource == null ? this.owner : otherSource;
                    t.out = !source.sightCheckCase(t.e.cx - 1, t.e.cy, ignoreOneWay, ignoreSpotType) && !source.sightCheckCase(t.e.cx + 1, t.e.cy, ignoreOneWay, ignoreSpotType);
                    continue;
                }
            }
            var flag: Bool;
            if (otherSource != null) {
                var tE14: Entity = t.e;
                var tr0_var361_2: Bool;
                tr0_var361_2 = otherSource.sightCheck(tE14, ignoreOneWay, ignoreSpotType);
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (flag) {
                var owner3: Entity = this.owner;
                var tE15: Entity = t.e;
                var tr0_var361_3: Bool;
                tr0_var361_3 = owner3.sightCheck(tE15, ignoreOneWay, ignoreSpotType);
                flag2 = !tr0_var361_3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                t.out = true;
            }
        }
    }

    public function filterInCollisions(): Void {
        var owner: Entity = this.owner;
        var lMap: LevelMap = owner.getLevelMap();
        for (t in this.currents) {
            var hasColl: Bool;
            if (!t.out) {
                var eCx: Int = t.e.cx;
                var eCy: Int = t.e.cy;
                hasColl = lMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                t.out = true;
            }
        }
    }

    public function filterUntargetables(): Void {
        for (t in this.currents) {
            var flag: Bool;
            if (!t.out) {
                if (t.e.affects[84].length <= 0) {
                    var flag2: Bool;
                    if (t.e.life > 0) {
                        if (Std.is(t.e, en.Mob)) {
                            var tE: en.Mob = (cast t.e : en.Mob);
                            flag2 = tE.cd != null && tE.cd.has("tempDeath");
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    flag = flag2 || !t.e.canBeHitBy(this.owner);
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                t.out = true;
            }
        }
    }

    public function filterGlobalShieldeds(): Void {
        for (t in this.currents) {
            if (!t.out) {
                if (t.e.affects[28].length > 0) {
                    t.out = true;
                }
            }
        }
    }

    public function filterAng(ang: Float, idealMaxAngDist: Float, maxAngDist: Float, pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            var owner: Entity = this.owner;
            var tE: Entity = t.e;
            var ang3: Float = (tE == null ? 0.0 : Math.atan2((tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - ((owner.cy + owner.yr) * 24.0 - owner.hei * 0.5), (tE.cx + tE.xr) * 24.0 - (owner.cx + owner.xr) * 24.0));
            var ang4: Float = ang3;
            while (ang4 < -3.141592653589793) {
                ang4 += 6.283185307179586;
            }
            while (ang4 > 3.141592653589793) {
                ang4 -= 6.283185307179586;
            }
            var ang2: Float = ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value3: Float = ang4 - ang2;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var d: Float = (value3 < 0.0 ? -value3 : value3);
            if (maxAngDist < d) {
                t.out = true;
            } else {
                if (idealMaxAngDist >= d) {
                    t.score += cast(pow, Float) * (1.0 - d / idealMaxAngDist);
                }
            }
        }
    }

    public function filterOnlyInFront(): Void {
        for (t in this.currents) {
            if (!t.out) {
                var flag: Bool;
                if (this.owner.dir == -1) {
                    var tE: Entity = t.e;
                    var owner2: Entity = this.owner;
                    flag = (tE.cx + tE.xr) * 24.0 > (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (!flag) {
                    if (this.owner.dir == 1) {
                        var tE2: Entity = t.e;
                        var owner3: Entity = this.owner;
                        flag2 = (tE2.cx + tE2.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 - 24.0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    t.out = true;
                }
            }
        }
    }

    public function front(pow: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var flag: Bool;
                if (this.owner.dir == -1) {
                    var tE: Entity = t.e;
                    var owner2: Entity = this.owner;
                    flag = (tE.cx + tE.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (!flag) {
                    if (this.owner.dir == 1) {
                        var tE2: Entity = t.e;
                        var owner3: Entity = this.owner;
                        flag2 = (tE2.cx + tE2.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 - 24.0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    t.score += cast(pow, Float);
                }
            }
        }
    }

    public function breakables(pow: Float): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.inter.BreakableProp)) {
                t.score += pow;
            }
        }
    }

    public function getBest(): Entity {
        var best: { var e: Entity; var out: Bool; var score: Float; } = null;
        for (t in this.currents) {
            if (!t.out && (best == null || t.score > best.score)) {
                best = t;
            }
        }
        if (best == null) {
            return null;
        }
        return best.e;
    }

    public function hasRemaining(): Bool {
        for (e in this.currents) {
            if (!e.out) {
                return true;
            }
        }
        return false;
    }
}
