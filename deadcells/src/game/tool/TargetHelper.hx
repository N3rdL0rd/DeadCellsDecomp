// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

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
        var n: Int = old.length + 1;
        var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
        if (n > 0) {
            currents[n - 1] = cast null;
        }
        this.currents = currents;
        (cast this.currents : hl.types.ArrayBase).blit(0, cast old, 0, old.length);
        var n2: Int = this.currents.length - 1;
        this.currents[n2] = { e: e, out: false, score: cast 0 };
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
            var n: Int = old.length - 1;
            var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
            if (n > 0) {
                currents[n - 1] = cast null;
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
                var tE: Entity;
                tE = t.e;
                var flag2: Bool;
                if (tE.life > 0 && !tE.destroyed) {
                    if (tE.useRectHitbox) {
                        if (a.isCircle) {
                            var value: Float;
                            if (a.relativeTo == null) {
                                value = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                value = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag3: Bool;
                            if (value >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (a.relativeTo == null) {
                                    value2 = a.x;
                                } else {
                                    var aRelativeTo2: Entity;
                                    aRelativeTo2 = a.relativeTo;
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
                                        var aRelativeTo3: Entity;
                                        aRelativeTo3 = a.relativeTo;
                                        value3 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity;
                                        aRelativeTo4 = a.relativeTo;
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
                                        var aRelativeTo5: Entity;
                                        aRelativeTo5 = a.relativeTo;
                                        value4 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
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
                                var aRelativeTo7: Entity;
                                aRelativeTo7 = a.relativeTo;
                                value5 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag5: Bool;
                            if (value5 >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx * 0.5) {
                                var value6: Float;
                                if (a.relativeTo == null) {
                                    value6 = a.x;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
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
                                        var aRelativeTo9: Entity;
                                        aRelativeTo9 = a.relativeTo;
                                        value7 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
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
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        value8 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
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
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                value9 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var value10: Float;
                            if (a.relativeTo == null) {
                                value10 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity;
                                    aRelativeTo14 = a.relativeTo;
                                    value10 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    value10 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var value11: Float;
                            value11 = (tE.cx + tE.xr) * 24.0;
                            var value12: Float;
                            value12 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5;
                            flag2 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius);
                        } else {
                            var value13: Float;
                            if (a.relativeTo == null) {
                                value13 = a.x;
                            } else {
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                value13 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((tE.cx + tE.xr) * 24.0 >= value13 - a.widPx * 0.5 - tE.radius * 0.75) {
                                var value14: Float;
                                if (a.relativeTo == null) {
                                    value14 = a.x;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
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
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        value15 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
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
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        value16 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity;
                                        aRelativeTo21 = a.relativeTo;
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

    public function filterByDistance(maxDistCase: Float, pow_: Null<Float> = 1.0, origin: Entity): Void {
        var d: Float;
        for (t in this.currents) {
            if (!t.out) {
                var origin2: Entity;
                origin2 = (origin != null ? origin : this.owner);
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var value: Float;
                    value = origin2.cx + origin2.xr - (tE.cx + tE.xr);
                    var value2: Float;
                    value2 = origin2.cy + origin2.yr - 0.020833333333333332 * origin2.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = value * value + value2 * value2;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var value3: Float;
                    value3 = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow_, Float) * (1.0 - (value3 > 1.0 ? 1.0 : value3));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function filterByGrenadeDistance(maxDistCase: Float, pow_: Null<Float> = 1.0): Void {
        var d: Float;
        var max: Float;
        for (t in this.currents) {
            if (!t.out) {
                var owner: Entity;
                owner = this.owner;
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var value: Float;
                    value = owner.cx + owner.xr - (tE.cx + tE.xr);
                    var value2: Float;
                    value2 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = value * value + value2 * value2;
                }
                max = maxDistCase + t.e.radius / 24.0;
                if (max * max >= d) {
                    var value3: Float;
                    value3 = d / (max * max);
                    t.score += cast(pow_, Float) * (1.0 - (value3 > 1.0 ? 1.0 : value3));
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
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var value: Float;
                    value = owner.cx + owner.xr - (tE.cx + tE.xr);
                    var value2: Float;
                    value2 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = value * value + value2 * value2;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var value3: Float;
                    value3 = d / (maxDistCase * maxDistCase);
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

    public function flyingMob(pow_: Float): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.Mob)) {
                var tE: en.Mob = (cast t.e : en.Mob);
                if (tE._infos == null) {
                    tE._infos = Data.mob.byId.get(tE.type);
                }
                if (tE._infos.genTags & (cast 1 : Int) << 1 != 0) {
                    t.score += pow_;
                }
            }
        }
    }

    public function importantMob(pow_: Float): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.Mob)) {
                var flag: Bool;
                if (!(cast t.e : en.Mob).elite) {
                    var tE: en.Mob;
                    tE = (cast t.e : en.Mob);
                    if (tE._infos == null) {
                        tE._infos = Data.mob.byId.get(tE.type);
                    }
                    flag = tE._infos.genTags & 1 << 2 != 0;
                } else {
                    flag = true;
                }
                if (flag) {
                    t.score += pow_;
                }
            }
        }
    }

    public function closestTo(e: Entity, maxDistCase: Float, pow_: Null<Float> = 1.0): Void {
        var d: Float;
        for (t in this.currents) {
            if (!t.out) {
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var value: Float;
                    value = e.cx + e.xr - (tE.cx + tE.xr);
                    var value2: Float;
                    value2 = e.cy + e.yr - 0.020833333333333332 * e.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = value * value + value2 * value2;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var value3: Float;
                    value3 = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow_, Float) * (1.0 - (value3 > 1.0 ? 1.0 : value3));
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

    public function is(c: Class<Dynamic>, pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, c)) {
                t.score += cast(pow_, Float);
            }
        }
    }

    public function weaks(pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var tScore: Float;
                tScore = t.score;
                var value: Null<Float> = (t.e.maxLife <= 50 ? pow_ : cast 0);
                t.score = tScore + cast(value, Float);
            }
        }
    }

    public function wounded(pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var value: Float;
                value = t.e.life / t.e.maxLife;
                t.score += cast(pow_, Float) * (1.0 - (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)));
            }
        }
    }

    public function same(e: Entity, pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var tScore: Float;
                tScore = t.score;
                var value: Null<Float> = (e == t.e ? pow_ : cast 0);
                t.score = tScore + cast(value, Float);
            }
        }
    }

    public function canBeElite(pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            var tE: en.Mob;
            var canBeElite2: Bool;
            if (!t.out && Std.is(t.e, en.Mob)) {
                tE = (cast t.e : en.Mob);
                if (tE._infos == null) {
                    tE._infos = Data.mob.byId.get(tE.type);
                }
                canBeElite2 = tE._infos.canBeElite;
            } else {
                canBeElite2 = false;
            }
            if (canBeElite2) {
                t.score += cast(pow_, Float);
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
        var lMap:LevelMap = owner2._level == null ? null : owner2._level.map;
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
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = ignoreOneWay;
                var tr0_rtLimit0:Null<Int> = ignoreSpotType;
                var tr0_rtOwner0:Entity = otherSource;
                var tr0_var13: Bool;
                if (Std.is(tE14, en.inter.Door) || Std.is(tE14, en.active.EtheralDoorSocle)) {
                    if (otherSource._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = otherSource._level.map;
                    }
                    var tr0_eCx: Int = tE14.cx;
                    var tr0_eCy: Int = tE14.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = otherSource.sightCheckCase(tE14.cx - 1, tE14.cy, (null : Null<Int>)) || otherSource.sightCheckCase(tE14.cx + 1, tE14.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((otherSource.cx + otherSource.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((otherSource.cy + otherSource.yr) * 24.0 - otherSource.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((tE14.cx + tE14.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((tE14.cy + tE14.yr) * 24.0 - tE14.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((otherSource : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (otherSource : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((otherSource : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (otherSource : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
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
                            if ((otherSource : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (otherSource : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((otherSource : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (otherSource : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((otherSource : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (otherSource : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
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
                                if ((otherSource : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (otherSource : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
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
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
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
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? otherSource.isPositionEmptyWithoutOneWay : otherSource.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (flag) {
                var owner3: Entity = this.owner;
                var tE15: Entity = t.e;
                var tr0_var361_3: Bool;
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = ignoreOneWay;
                var tr0_rtLimit0:Null<Int> = ignoreSpotType;
                var tr0_rtOwner0:Entity = owner3;
                var tr0_var13: Bool;
                if (Std.is(tE15, en.inter.Door) || Std.is(tE15, en.active.EtheralDoorSocle)) {
                    if (owner3._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = owner3._level.map;
                    }
                    var tr0_eCx: Int = tE15.cx;
                    var tr0_eCy: Int = tE15.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_3 = owner3.sightCheckCase(tE15.cx - 1, tE15.cy, (null : Null<Int>)) || owner3.sightCheckCase(tE15.cx + 1, tE15.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((tE15.cx + tE15.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((tE15.cy + tE15.yr) * 24.0 - tE15.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((owner3 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (owner3 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((owner3 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (owner3 : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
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
                            if ((owner3 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (owner3 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((owner3 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (owner3 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner3 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (owner3 : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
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
                                if ((owner3 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (owner3 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_3 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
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
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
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
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_3 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_3 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_3 = tr0_var626;
                        }
                    }
                }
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
        var lMap: LevelMap = (owner._level == null ? null : owner._level.map);
        for (t in this.currents) {
            var hasColl: Bool;
            if (!t.out) {
                var eCx: Int;
                eCx = t.e.cx;
                var eCy: Int;
                eCy = t.e.cy;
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
                            var tE: en.Mob;
                            tE = (cast t.e : en.Mob);
                            flag2 = tE.cd != null && tE.cd.fastCheck.exists(46137344);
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

    public function filterAng(ang: Float, idealMaxAngDist: Float, maxAngDist: Float, pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            var owner: Entity = this.owner;
            var tE: Entity = t.e;
            var value: Float = (tE == null ? 0.0 : Math.atan2((tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - ((owner.cy + owner.yr) * 24.0 - owner.hei * 0.5), (tE.cx + tE.xr) * 24.0 - (owner.cx + owner.xr) * 24.0));
            var value2: Float;
            value2 = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var ang2: Float;
            ang2 = ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value3: Float;
            value3 = value2 - ang2;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var d: Float;
            d = (value3 < 0.0 ? -value3 : value3);
            if (maxAngDist < d) {
                t.out = true;
            } else {
                if (idealMaxAngDist >= d) {
                    t.score += cast(pow_, Float) * (1.0 - d / idealMaxAngDist);
                }
            }
        }
    }

    public function filterOnlyInFront(): Void {
        for (t in this.currents) {
            if (!t.out) {
                var flag: Bool;
                if (this.owner.dir == -1) {
                    var tE: Entity;
                    tE = t.e;
                    var owner2: Entity;
                    owner2 = this.owner;
                    flag = (tE.cx + tE.xr) * 24.0 > (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (!flag) {
                    if (this.owner.dir == 1) {
                        var tE2: Entity;
                        tE2 = t.e;
                        var owner3: Entity;
                        owner3 = this.owner;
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

    public function front(pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var flag: Bool;
                if (this.owner.dir == -1) {
                    var tE: Entity;
                    tE = t.e;
                    var owner2: Entity;
                    owner2 = this.owner;
                    flag = (tE.cx + tE.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (!flag) {
                    if (this.owner.dir == 1) {
                        var tE2: Entity;
                        tE2 = t.e;
                        var owner3: Entity;
                        owner3 = this.owner;
                        flag2 = (tE2.cx + tE2.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 - 24.0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    t.score += cast(pow_, Float);
                }
            }
        }
    }

    public function breakables(pow_: Float): Void {
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.inter.BreakableProp)) {
                t.score += pow_;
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
