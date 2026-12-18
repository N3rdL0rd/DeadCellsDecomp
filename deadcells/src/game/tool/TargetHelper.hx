// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class TargetHelper {
    public var owner: Entity;
    public var currents: Array<{ var e: Entity; var out: Bool; var score: Float; }>;

    public function new(all: Array<Entity>) {
        var allLength: Int = all.length;
        var var3: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
        if (allLength > 0) {
            var3[allLength - 1] = null;
        }
        this.currents = var3;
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
        var var17: Int = old.length + 1;
        var var5: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
        if (var17 > 0) {
            var5[var17 - 1] = null;
        }
        this.currents = var5;
        (cast this.currents : hl.types.ArrayBase).blit(0, cast old, 0, old.length);
        var currents2: Array<{ var e: Entity; var out: Bool; var score: Float; }> = cast this.currents;
        var var28: Int = this.currents.length - 1;
        currents2[var28] = { e: e, out: false, score: cast 0 };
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
            var var21: Int = old.length - 1;
            var var14: Array<{ var e: Entity; var out: Bool; var score: Float; }> = ([] : Array<{ var e: Entity; var out: Bool; var score: Float; }>);
            if (var21 > 0) {
                var14[var21 - 1] = null;
            }
            this.currents = var14;
            if (idx > 0) {
                (cast this.currents : hl.types.ArrayBase).blit(0, cast old, 0, idx);
            }
            (cast this.currents : hl.types.ArrayBase).blit(idx, cast old, idx + 1, old.length - idx - 1);
        }
    }

    public function filterByArea(a: tool.Area): Void {
        var tE: Entity;
        var var16: Float;
        var aRelativeTo: Entity;
        var var59: Float;
        var aRelativeTo2: Entity;
        var var21: Bool;
        var var90: Float;
        var aRelativeTo3: Entity;
        var aRelativeTo4: Entity;
        var var23: Bool;
        var var149: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var var29: Bool;
        var var211: Float;
        var aRelativeTo7: Entity;
        var var237: Float;
        var aRelativeTo8: Entity;
        var var262: Bool;
        var var264: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var var317: Bool;
        var var319: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var var15: Float;
        var aRelativeTo13: Entity;
        var var392: Float;
        var aRelativeTo14: Entity;
        var aRelativeTo15: Entity;
        var var434: Float;
        var var444: Float;
        var var472: Float;
        var aRelativeTo16: Entity;
        var var502: Float;
        var aRelativeTo17: Entity;
        var var530: Bool;
        var var533: Float;
        var aRelativeTo18: Entity;
        var aRelativeTo19: Entity;
        var var588: Bool;
        var var591: Float;
        var aRelativeTo20: Entity;
        var aRelativeTo21: Entity;
        var var649: Bool;
        for (t in this.currents) {
            if (!t.out) {
                tE = t.e;
                if (tE.life > 0 && !tE.destroyed) {
                    if (tE.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var16 = a.x;
                            } else {
                                aRelativeTo = a.relativeTo;
                                var16 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (var16 >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var59 = a.x;
                                } else {
                                    aRelativeTo2 = a.relativeTo;
                                    var59 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var21 = var59 < (tE.cx + tE.xr) * 24.0 + tE.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                if (a.relativeTo == null) {
                                    var90 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo3 = a.relativeTo;
                                        var90 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo4 = a.relativeTo;
                                        var90 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                var23 = var90 >= (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - tE.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (a.relativeTo == null) {
                                    var149 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo5 = a.relativeTo;
                                        var149 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo6 = a.relativeTo;
                                        var149 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                var29 = var149 < (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 + tE.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var211 = a.x;
                            } else {
                                aRelativeTo7 = a.relativeTo;
                                var211 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (var211 >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var237 = a.x;
                                } else {
                                    aRelativeTo8 = a.relativeTo;
                                    var237 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var262 = var237 < (tE.cx + tE.xr) * 24.0 + tE.radius + a.widPx * 0.5;
                            } else {
                                var262 = false;
                            }
                            if (var262) {
                                if (a.relativeTo == null) {
                                    var264 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo9 = a.relativeTo;
                                        var264 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo10 = a.relativeTo;
                                        var264 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                var317 = var264 >= (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - tE.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                var317 = false;
                            }
                            if (var317) {
                                if (a.relativeTo == null) {
                                    var319 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo11 = a.relativeTo;
                                        var319 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo12 = a.relativeTo;
                                        var319 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                var29 = var319 < (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 + tE.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var15 = a.x;
                            } else {
                                aRelativeTo13 = a.relativeTo;
                                var15 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var392 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo14 = a.relativeTo;
                                    var392 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo15 = a.relativeTo;
                                    var392 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var434 = (tE.cx + tE.xr) * 24.0;
                            var444 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5;
                            var29 = (var15 - var434) * (var15 - var434) + (var392 - var444) * (var392 - var444) <= (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var472 = a.x;
                            } else {
                                aRelativeTo16 = a.relativeTo;
                                var472 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if ((tE.cx + tE.xr) * 24.0 >= var472 - a.widPx * 0.5 - tE.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var502 = a.x;
                                } else {
                                    aRelativeTo17 = a.relativeTo;
                                    var502 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var530 = (tE.cx + tE.xr) * 24.0 < var502 + a.widPx * 0.5 + tE.radius * 0.75;
                            } else {
                                var530 = false;
                            }
                            if (var530) {
                                if (a.relativeTo == null) {
                                    var533 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo18 = a.relativeTo;
                                        var533 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo19 = a.relativeTo;
                                        var533 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                var588 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 >= var533 - a.heiPx * 0.5 - tE.radius * 0.75;
                            } else {
                                var588 = false;
                            }
                            if (var588) {
                                if (a.relativeTo == null) {
                                    var591 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo20 = a.relativeTo;
                                        var591 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo21 = a.relativeTo;
                                        var591 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                    }
                                }
                                var29 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 < var591 + a.heiPx * 0.5 + tE.radius * 0.75;
                            } else {
                                var29 = false;
                            }
                        }
                    }
                } else {
                    var29 = false;
                }
                var649 = !var29;
            } else {
                var649 = false;
            }
            if (var649) {
                t.out = true;
            }
        }
    }

    public function filterByDistance(maxDistCase: Float, pow_: Null<Float> = 1.0, origin: Entity): Void {
        var var14: Entity;
        var tE: Entity;
        var var28: Float;
        var var41: Float;
        var var47: Float;
        var d: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                var14 = (origin != null ? origin : this.owner);
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var28 = var14.cx + var14.xr - (tE.cx + tE.xr);
                    var41 = var14.cy + var14.yr - 0.020833333333333332 * var14.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var28 * var28 + var41 * var41;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var47 = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow_, Float) * (1.0 - (var47 > 1.0 ? 1.0 : var47));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function filterByGrenadeDistance(maxDistCase: Float, pow_: Null<Float> = 1.0): Void {
        var owner2: Entity;
        var tE: Entity;
        var var29: Float;
        var var42: Float;
        var var52: Float;
        var d: Float = 0.0;
        var max: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                owner2 = this.owner;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var29 = owner2.cx + owner2.xr - (tE.cx + tE.xr);
                    var42 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var29 * var29 + var42 * var42;
                }
                max = maxDistCase + t.e.radius / 24.0;
                if (max * max >= d) {
                    var52 = d / (max * max);
                    t.score += cast(pow_, Float) * (1.0 - (var52 > 1.0 ? 1.0 : var52));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function scoreDistance(maxDistCase: Float, multiplier: Float = 1.0): Void {
        var owner2: Entity;
        var tE: Entity;
        var var28: Float;
        var var41: Float;
        var var47: Float;
        var d: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                owner2 = this.owner;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var28 = owner2.cx + owner2.xr - (tE.cx + tE.xr);
                    var41 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var28 * var28 + var41 * var41;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var47 = d / (maxDistCase * maxDistCase);
                    t.score += multiplier * (1.0 - (var47 > 1.0 ? 1.0 : var47));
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
        var tE: en.Mob;
        var var19: Bool;
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.Mob)) {
                if (!(cast t.e : en.Mob).elite) {
                    tE = (cast t.e : en.Mob);
                    if (tE._infos == null) {
                        tE._infos = Data.mob.byId.get(tE.type);
                    }
                    var19 = tE._infos.genTags & 1 << 2 != 0;
                } else {
                    var19 = true;
                }
                if (var19) {
                    t.score += pow_;
                }
            }
        }
    }

    public function closestTo(e: Entity, maxDistCase: Float, pow_: Null<Float> = 1.0): Void {
        var tE: Entity;
        var var27: Float;
        var var40: Float;
        var var46: Float;
        var d: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var27 = e.cx + e.xr - (tE.cx + tE.xr);
                    var40 = e.cy + e.yr - 0.020833333333333332 * e.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var27 * var27 + var40 * var40;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var46 = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow_, Float) * (1.0 - (var46 > 1.0 ? 1.0 : var46));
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
        var tScore: Float;
        var var12: Null<Float>;
        for (t in this.currents) {
            if (!t.out) {
                tScore = t.score;
                if (t.e.maxLife <= 50) {
                    var12 = pow_;
                } else {
                    var12 = cast 0;
                }
                t.score = tScore + cast(var12, Float);
            }
        }
    }

    public function wounded(pow_: Null<Float> = 1.0): Void {
        var var22: Float;
        for (t in this.currents) {
            if (!t.out) {
                var22 = t.e.life / t.e.maxLife;
                t.score += cast(pow_, Float) * (1.0 - (var22 < 0.0 ? 0.0 : (var22 > 1.0 ? 1.0 : var22)));
            }
        }
    }

    public function same(e: Entity, pow_: Null<Float> = 1.0): Void {
        var tScore: Float;
        var var13: Null<Float>;
        for (t in this.currents) {
            if (!t.out) {
                tScore = t.score;
                if (e == t.e) {
                    var13 = pow_;
                } else {
                    var13 = cast 0;
                }
                t.score = tScore + cast(var13, Float);
            }
        }
    }

    public function canBeElite(pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            var tE: en.Mob;
            var var19: Bool;
            if (!t.out && Std.is(t.e, en.Mob)) {
                tE = (cast t.e : en.Mob);
                if (tE._infos == null) {
                    tE._infos = Data.mob.byId.get(tE.type);
                }
                var19 = tE._infos.canBeElite;
            } else {
                var19 = false;
            }
            if (var19) {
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
        var lMap: LevelMap;
        var var18: Bool;
        var tE: Entity;
        var eCx: Int;
        var tE4: Entity;
        var eCy: Int;
        var lMapWid: Int;
        var tE5: Entity;
        var source: Entity;
        var tE2: Entity;
        var wall: en.inter.BreakableWall;
        var wallCwid: Int;
        var halfWid: Int;
        var wallChei: Int;
        var halfHei: Int;
        var tE3: Entity;
        var eCx2: Int;
        var tE6: Entity;
        var tE7: Entity;
        var eCx3: Int;
        var tE8: Entity;
        var tE9: Entity;
        var var36: Bool;
        var tE10: Entity;
        var eCx4: Int;
        var tE11: Entity;
        var tE12: Entity;
        var eCx5: Int;
        var tE13: Entity;
        var tE14: Entity;
        var is2: Bool;
        var var43: Bool;
        var var21: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var wid2: Int;
        var cx3: Int;
        var var155: Int;
        var cy3: Int;
        var var164: Bool;
        var otherSourceCx: Int;
        var otherSourceCx2: Float;
        var otherSourceXr: Float;
        var var173: Int;
        var otherSourceCy: Int;
        var otherSourceCy2: Float;
        var otherSourceYr: Float;
        var var179: Float;
        var otherSourceHei: Float;
        var var185: Int;
        var cx4: Int;
        var cx5: Float;
        var xr2: Float;
        var var194: Int;
        var cy4: Int;
        var cy5: Float;
        var yr2: Float;
        var var199: Float;
        var hei2: Float;
        var var205: Int;
        var var206: Int;
        var var50: Int;
        var var51: Int;
        var var52: Int;
        var var208: LevelMap;
        var wid3: Int;
        var var227: Bool;
        var wid5: Int;
        var var44: LevelMap;
        var var246: Array<Int>;
        var var247: Int;
        var var249: Int;
        var var251: Int;
        var var58: Bool;
        var var294: LevelMap;
        var var296: Int;
        var wid6: Int;
        var var299: Int;
        var var60: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var61: SpotFlags;
        var var306: Int;
        var var312: LevelMap;
        var wid7: Int;
        var var334: Bool;
        var wid8: Int;
        var var56: LevelMap;
        var var353: Array<Int>;
        var var354: Int;
        var var356: Int;
        var var358: Int;
        var var62: Bool;
        var var403: LevelMap;
        var var405: Int;
        var wid9: Int;
        var var408: Int;
        var var63: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var413: SpotFlags;
        var var417: Int;
        var var422: Bool;
        var var425: Int;
        var var426: Int;
        var var428: Int;
        var var430: Int;
        var var431: Bool;
        var var432: Int;
        var var433: Int;
        var var434: Int;
        var var435: Int;
        var var437: Int;
        var var441: Int;
        var var67: Int;
        var var68: Int;
        var var442: Bool;
        var var70: Int;
        var var445: LevelMap;
        var wid4: Int;
        var var464: Bool;
        var wid10: Int;
        var var478: LevelMap;
        var var484: Array<Int>;
        var var485: Int;
        var var487: Int;
        var var489: Int;
        var var76: Bool;
        var var532: LevelMap;
        var var534: Int;
        var wid11: Int;
        var var537: Int;
        var var78: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var542: SpotFlags;
        var var546: Int;
        var var552: Int;
        var var558: Int;
        var var561: LevelMap;
        var wid12: Int;
        var var583: Bool;
        var wid13: Int;
        var var597: LevelMap;
        var var603: Array<Int>;
        var var604: Int;
        var var606: Int;
        var var608: Int;
        var var652: Bool;
        var var654: LevelMap;
        var var656: Int;
        var wid14: Int;
        var var659: Int;
        var var662: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var665: SpotFlags;
        var var669: Int;
        var var675: Int;
        var var679: Int;
        var var680: Int;
        var var681: Int;
        var var682: Int;
        var var79: ((Int, Int) -> Bool);
        var var686: Int;
        var var687: Int;
        var var689: Int;
        var var691: Int;
        var var692: Bool;
        var var693: Int;
        var var694: Int;
        var var695: Int;
        var var696: Int;
        var var700: Int;
        var var704: Int;
        var var705: Int;
        var var706: Int;
        var var707: Bool;
        var var710: Int;
        var var712: Bool;
        var var714: Int;
        var var720: Int;
        var var722: Bool;
        var var724: Int;
        var var729: Bool;
        var owner3: Entity;
        var tE15: Entity;
        var is3: Bool;
        var var761: Bool;
        var var741: LevelMap;
        var cx6: Int;
        var cy6: Int;
        var wid15: Int;
        var cx7: Int;
        var var764: Int;
        var cy7: Int;
        var var775: Bool;
        var cx8: Int;
        var cx9: Float;
        var xr3: Float;
        var var784: Int;
        var cy8: Int;
        var cy9: Float;
        var yr3: Float;
        var var790: Float;
        var hei3: Float;
        var var797: Int;
        var cx10: Int;
        var cx11: Float;
        var xr4: Float;
        var var806: Int;
        var cy10: Int;
        var cy11: Float;
        var yr4: Float;
        var var812: Float;
        var hei4: Float;
        var var819: Int;
        var var820: Int;
        var var821: Int;
        var var822: Int;
        var var823: Int;
        var var825: LevelMap;
        var wid16: Int;
        var var847: Bool;
        var wid17: Int;
        var var861: LevelMap;
        var var867: Array<Int>;
        var var868: Int;
        var var870: Int;
        var var872: Int;
        var var916: Bool;
        var var918: LevelMap;
        var var920: Int;
        var wid18: Int;
        var var923: Int;
        var var926: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var929: SpotFlags;
        var var933: Int;
        var var939: LevelMap;
        var wid19: Int;
        var var961: Bool;
        var wid20: Int;
        var var975: LevelMap;
        var var981: Array<Int>;
        var var982: Int;
        var var984: Int;
        var var986: Int;
        var var1030: Bool;
        var var1032: LevelMap;
        var var1034: Int;
        var wid21: Int;
        var var1037: Int;
        var var1040: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var1043: SpotFlags;
        var var1047: Int;
        var var1053: Bool;
        var var1056: Int;
        var var1057: Int;
        var var1059: Int;
        var var1061: Int;
        var var1062: Bool;
        var var1063: Int;
        var var1064: Int;
        var var1065: Int;
        var var1066: Int;
        var var1070: Int;
        var var1074: Int;
        var var1075: Int;
        var var1076: Int;
        var var1077: Bool;
        var var1080: Int;
        var var1083: LevelMap;
        var wid22: Int;
        var var1105: Bool;
        var wid23: Int;
        var var1119: LevelMap;
        var var1125: Array<Int>;
        var var1126: Int;
        var var1128: Int;
        var var1130: Int;
        var var1174: Bool;
        var var1176: LevelMap;
        var var1178: Int;
        var wid24: Int;
        var var1181: Int;
        var var80: Bool;
        var fastSpots8: Array<SpotFlags>;
        var var1186: SpotFlags;
        var var1190: Int;
        var var1196: Int;
        var var1202: Int;
        var var1205: LevelMap;
        var wid25: Int;
        var var1227: Bool;
        var wid26: Int;
        var var1241: LevelMap;
        var var1247: Array<Int>;
        var var1248: Int;
        var var1250: Int;
        var var1252: Int;
        var var1296: Bool;
        var var1298: LevelMap;
        var var1300: Int;
        var wid27: Int;
        var var1303: Int;
        var var1306: Bool;
        var fastSpots9: Array<SpotFlags>;
        var var1309: SpotFlags;
        var var1313: Int;
        var var1319: Int;
        var var1323: Int;
        var var1324: Int;
        var var1325: Int;
        var var1326: Int;
        var var1327: ((Int, Int) -> Bool);
        var var1331: Int;
        var var1332: Int;
        var var1334: Int;
        var var1336: Int;
        var var1337: Bool;
        var var1338: Int;
        var var1339: Int;
        var var1340: Int;
        var var1341: Int;
        var var1345: Int;
        var var1349: Int;
        var var1350: Int;
        var var1351: Int;
        var var1352: Bool;
        var var1355: Int;
        var var1357: Bool;
        var var1359: Int;
        var var1365: Int;
        var var1367: Bool;
        var var1369: Int;
        var var1374: Bool;
        var owner2: Entity = this.owner;
        if (owner2._level == null) {
            lMap = null;
        } else {
            lMap = owner2._level.map;
        }
        for (t in this.currents) {
            var18 = t.out;
            if (var18) {
                continue;
            }
            tE = t.e;
            eCx = t.e.cx;
            tE4 = t.e;
            eCy = t.e.cy;
            if (eCx >= 0 && eCx < lMap.wid && eCy >= 0 && eCy < lMap.hei) {
                lMapWid = lMap.wid;
                var18 = lMap.collisions[eCx + eCy * lMap.wid] & 1 != 0;
            } else {
                var18 = true;
            }
            if (var18) {
                tE5 = t.e;
                var18 = Std.is(t.e, en.inter.BreakableWall);
                if (var18) {
                    if (otherSource == null) {
                        source = this.owner;
                    } else {
                        source = otherSource;
                    }
                    tE2 = t.e;
                    wall = (cast t.e : en.inter.BreakableWall);
                    wallCwid = wall.cwid;
                    halfWid = Std.int(wall.cwid * 0.5);
                    wallChei = wall.chei;
                    halfHei = Std.int(wall.chei * 0.5);
                    tE3 = t.e;
                    eCx2 = t.e.cx;
                    tE6 = t.e;
                    var18 = source.sightCheckCase(eCx2 - halfWid - 1, (t.e.cy : Int) - halfHei, ignoreOneWay, ignoreSpotType);
                    if (!var18) {
                        tE7 = t.e;
                        eCx3 = t.e.cx;
                        tE8 = t.e;
                        var18 = !source.sightCheckCase(eCx3 + halfWid + 1, (t.e.cy : Int) - halfHei, ignoreOneWay, ignoreSpotType);
                    } else {
                        var18 = false;
                    }
                    t.out = var18;
                    continue;
                }
                tE9 = t.e;
                var36 = Std.is(t.e, en.inter.Door);
                if (var36 || Std.is(t.e, en.inter.HiddenBlock)) {
                    if (otherSource == null) {
                        source = this.owner;
                    } else {
                        source = otherSource;
                    }
                    tE10 = t.e;
                    eCx4 = t.e.cx;
                    tE11 = t.e;
                    var36 = source.sightCheckCase(eCx4 - 1, t.e.cy, ignoreOneWay, ignoreSpotType);
                    if (!var36) {
                        tE12 = t.e;
                        eCx5 = t.e.cx;
                        tE13 = t.e;
                        var36 = !source.sightCheckCase(eCx5 + 1, t.e.cy, ignoreOneWay, ignoreSpotType);
                    } else {
                        var36 = false;
                    }
                    t.out = var36;
                    continue;
                }
            }
            if (otherSource != null) {
                tE14 = t.e;
                is2 = Std.is(tE14, en.inter.Door);
                if (!is2 && !Std.is(tE14, en.active.EtheralDoorSocle)) {
                    var43 = false;
                } else {
                    if (otherSource._level == null) {
                        var21 = null;
                    } else {
                        var21 = otherSource._level.map;
                    }
                    cx2 = tE14.cx;
                    cy2 = tE14.cy;
                    if (cx2 >= 0 && cx2 < var21.wid && cy2 >= 0 && cy2 < var21.hei) {
                        wid2 = var21.wid;
                        var43 = var21.collisions[cx2 + cy2 * var21.wid] & 1 != 0;
                    } else {
                        var43 = true;
                    }
                }
                if (var43) {
                    cx3 = tE14.cx;
                    var155 = tE14.cx - 1;
                    cy3 = tE14.cy;
                    var164 = otherSource.sightCheckCase(var155, tE14.cy, false, null) || otherSource.sightCheckCase(tE14.cx + 1, tE14.cy, false, null);
                } else {
                    otherSourceCx = otherSource.cx;
                    otherSourceCx2 = otherSource.cx;
                    otherSourceXr = otherSource.xr;
                    var173 = Std.int((otherSourceCx2 + otherSource.xr) * 24.0 / 24.0);
                    otherSourceCy = otherSource.cy;
                    otherSourceCy2 = otherSource.cy;
                    otherSourceYr = otherSource.yr;
                    var179 = (otherSourceCy2 + otherSource.yr) * 24.0;
                    otherSourceHei = otherSource.hei;
                    var185 = Std.int((var179 - otherSource.hei * 0.5) / 24.0);
                    cx4 = tE14.cx;
                    cx5 = tE14.cx;
                    xr2 = tE14.xr;
                    var194 = Std.int((cx5 + tE14.xr) * 24.0 / 24.0);
                    cy4 = tE14.cy;
                    cy5 = tE14.cy;
                    yr2 = tE14.yr;
                    var199 = (cy5 + tE14.yr) * 24.0;
                    hei2 = tE14.hei;
                    var205 = Std.int((var199 - tE14.hei * 0.5) / 24.0);
                    if (ignoreSpotType != null) {
                        var206 = var173;
                        var50 = var185;
                        var51 = var194;
                        var52 = var205;
                        if (otherSource._level == null) {
                            var208 = null;
                        } else {
                            var208 = otherSource._level.map;
                        }
                        if (var173 >= 0 && var173 < var208.wid && var185 >= 0 && var185 < var208.hei) {
                            if (var173 >= 0 && var173 < var208.wid && var185 >= 0 && var185 < var208.hei) {
                                wid3 = var208.wid;
                                var227 = var208.collisions[var173 + var185 * var208.wid] & 1 != 0;
                            } else {
                                var227 = true;
                            }
                            if (var227) {
                                wid5 = var208.wid;
                                if (var208.collisions[var173 + var185 * var208.wid] & 4 == 0) {
                                    if (ignoreOneWay) {
                                        if (otherSource._level == null) {
                                            var44 = null;
                                        } else {
                                            var44 = otherSource._level.map;
                                        }
                                        if (var173 >= 0 && var173 < var44.wid && var185 >= 0 && var185 < var44.hei) {
                                            var246 = var44.collisions;
                                            var247 = var44.wid;
                                            var249 = var173 + var185 * var247;
                                            var251 = var246[var249];
                                            if (var251 & 8 != 0) {
                                                if (var173 < 0 || var173 >= var44.wid || var185 + 1 < 0 || var185 + 1 >= var44.hei || var44.collisions[var173 + (var185 + 1) * var44.wid] & 1 != 0) {
                                                    var58 = var173 >= 0 && var173 < var44.wid && var185 - 1 >= 0 && var185 - 1 < var44.hei && var44.collisions[var173 + (var185 - 1) * var44.wid] & 512 != 0;
                                                } else {
                                                    var58 = true;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = true;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            if (ignoreOneWay) {
                                if (otherSource._level == null) {
                                    var44 = null;
                                } else {
                                    var44 = otherSource._level.map;
                                }
                                if (var173 >= 0 && var173 < var44.wid && var185 >= 0 && var185 < var44.hei) {
                                    var246 = var44.collisions;
                                    var247 = var44.wid;
                                    var249 = var173 + var185 * var247;
                                    var251 = var246[var249];
                                    if (var251 & 8 != 0) {
                                        if (var173 < 0 || var173 >= var44.wid || var185 + 1 < 0 || var185 + 1 >= var44.hei || var44.collisions[var173 + (var185 + 1) * var44.wid] & 1 != 0) {
                                            var58 = var173 >= 0 && var173 < var44.wid && var185 - 1 >= 0 && var185 - 1 < var44.hei && var44.collisions[var173 + (var185 - 1) * var44.wid] & 512 != 0;
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        }
                        if (!var58) {
                            if (otherSource._level == null) {
                                var294 = null;
                            } else {
                                var294 = otherSource._level.map;
                            }
                            var296 = cast(ignoreSpotType, Int);
                            wid6 = var294.wid;
                            var299 = var173 + var185 * var294.wid;
                            if (var299 >= var294.fastSpots.length) {
                                var60 = false;
                            } else {
                                fastSpots2 = cast var294.fastSpots;
                                var61 = var294.fastSpots[var299];
                                if (var61 != null) {
                                    if (var296 > 31) {
                                        var306 = var61.high;
                                    } else {
                                        var306 = var61.low;
                                    }
                                    var60 = var306 & 1 << var296 != 0;
                                } else {
                                    var60 = false;
                                }
                            }
                        } else {
                            var60 = true;
                        }
                        if (var60) {
                            if (otherSource._level == null) {
                                var312 = null;
                            } else {
                                var312 = otherSource._level.map;
                            }
                            if (var194 >= 0 && var194 < var312.wid && var205 >= 0 && var205 < var312.hei) {
                                if (var194 >= 0 && var194 < var312.wid && var205 >= 0 && var205 < var312.hei) {
                                    wid7 = var312.wid;
                                    var334 = var312.collisions[var194 + var205 * var312.wid] & 1 != 0;
                                } else {
                                    var334 = true;
                                }
                                if (var334) {
                                    wid8 = var312.wid;
                                    if (var312.collisions[var194 + var205 * var312.wid] & 4 == 0) {
                                        if (ignoreOneWay) {
                                            if (otherSource._level == null) {
                                                var56 = null;
                                            } else {
                                                var56 = otherSource._level.map;
                                            }
                                            if (var194 >= 0 && var194 < var56.wid && var205 >= 0 && var205 < var56.hei) {
                                                var353 = var56.collisions;
                                                var354 = var56.wid;
                                                var356 = var194 + var205 * var354;
                                                var358 = var353[var356];
                                                if (var358 & 8 != 0) {
                                                    if (var194 < 0 || var194 >= var56.wid || var205 + 1 < 0 || var205 + 1 >= var56.hei || var56.collisions[var194 + (var205 + 1) * var56.wid] & 1 != 0) {
                                                        var62 = var194 >= 0 && var194 < var56.wid && var205 - 1 >= 0 && var205 - 1 < var56.hei && var56.collisions[var194 + (var205 - 1) * var56.wid] & 512 != 0;
                                                    } else {
                                                        var62 = true;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    var62 = true;
                                }
                            } else {
                                if (ignoreOneWay) {
                                    if (otherSource._level == null) {
                                        var56 = null;
                                    } else {
                                        var56 = otherSource._level.map;
                                    }
                                    if (var194 >= 0 && var194 < var56.wid && var205 >= 0 && var205 < var56.hei) {
                                        var353 = var56.collisions;
                                        var354 = var56.wid;
                                        var356 = var194 + var205 * var354;
                                        var358 = var353[var356];
                                        if (var358 & 8 != 0) {
                                            if (var194 < 0 || var194 >= var56.wid || var205 + 1 < 0 || var205 + 1 >= var56.hei || var56.collisions[var194 + (var205 + 1) * var56.wid] & 1 != 0) {
                                                var62 = var194 >= 0 && var194 < var56.wid && var205 - 1 >= 0 && var205 - 1 < var56.hei && var56.collisions[var194 + (var205 - 1) * var56.wid] & 512 != 0;
                                            } else {
                                                var62 = true;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                } else {
                                    var62 = false;
                                }
                            }
                            if (!var62) {
                                if (otherSource._level == null) {
                                    var403 = null;
                                } else {
                                    var403 = otherSource._level.map;
                                }
                                var405 = cast(ignoreSpotType, Int);
                                wid9 = var403.wid;
                                var408 = var194 + var205 * var403.wid;
                                if (var408 >= var403.fastSpots.length) {
                                    var63 = false;
                                } else {
                                    fastSpots3 = cast var403.fastSpots;
                                    var413 = var403.fastSpots[var408];
                                    if (var413 != null) {
                                        if (var405 > 31) {
                                            var417 = var413.high;
                                        } else {
                                            var417 = var413.low;
                                        }
                                        var63 = var417 & 1 << var405 != 0;
                                    } else {
                                        var63 = false;
                                    }
                                }
                            } else {
                                var63 = true;
                            }
                            var422 = !var63;
                        } else {
                            var422 = true;
                        }
                        if (var422) {
                            var164 = false;
                        } else {
                            var425 = var205 - var185;
                            var426 = var194 - var173;
                            var428 = (var425 < 0 ? -var425 : var425);
                            var430 = (var426 < 0 ? -var426 : var426);
                            var431 = var428 > var430;
                            if (var428 > var430) {
                                var206 = var185;
                                var50 = var173;
                                var51 = var205;
                                var52 = var194;
                            }
                            if (var51 < var206) {
                                var432 = var206;
                                var206 = var51;
                                var51 = var432;
                                var433 = var50;
                                var50 = var52;
                                var52 = var433;
                            }
                            var434 = var51 - var206;
                            var435 = var52 - var50;
                            var437 = Math.floor((var52 - var50 < 0 ? -var435 : var435));
                            var441 = Math.floor(var434 / 2.0);
                            var67 = var50;
                            var68 = (var50 < var52 ? 1 : -1);
                            var442 = true;
                            if (var431) {
                                var70 = var51 + 1;
                                for (var443 in var206...var70) {
                                    if (otherSource._level == null) {
                                        var445 = null;
                                    } else {
                                        var445 = otherSource._level.map;
                                    }
                                    if (var67 >= 0 && var67 < var445.wid && var443 >= 0 && var443 < var445.hei) {
                                        if (var67 >= 0 && var67 < var445.wid && var443 >= 0 && var443 < var445.hei) {
                                            wid4 = var445.wid;
                                            var464 = var445.collisions[var67 + var443 * var445.wid] & 1 != 0;
                                        } else {
                                            var464 = true;
                                        }
                                        if (var464) {
                                            wid10 = var445.wid;
                                            if (var445.collisions[var67 + var443 * var445.wid] & 4 == 0) {
                                                if (ignoreOneWay) {
                                                    if (otherSource._level == null) {
                                                        var478 = null;
                                                    } else {
                                                        var478 = otherSource._level.map;
                                                    }
                                                    if (var67 >= 0 && var67 < var478.wid && var443 >= 0 && var443 < var478.hei) {
                                                        var484 = var478.collisions;
                                                        var485 = var478.wid;
                                                        var487 = var67 + var443 * var485;
                                                        var489 = var484[var487];
                                                        if (var489 & 8 != 0) {
                                                            if (var67 < 0 || var67 >= var478.wid || var443 + 1 < 0 || var443 + 1 >= var478.hei || var478.collisions[var67 + (var443 + 1) * var478.wid] & 1 != 0) {
                                                                var76 = var67 >= 0 && var67 < var478.wid && var443 - 1 >= 0 && var443 - 1 < var478.hei && var478.collisions[var67 + (var443 - 1) * var478.wid] & 512 != 0;
                                                            } else {
                                                                var76 = true;
                                                            }
                                                        } else {
                                                            var76 = false;
                                                        }
                                                    } else {
                                                        var76 = false;
                                                    }
                                                } else {
                                                    var76 = false;
                                                }
                                            } else {
                                                var76 = true;
                                            }
                                        } else {
                                            var76 = true;
                                        }
                                    } else {
                                        if (ignoreOneWay) {
                                            if (otherSource._level == null) {
                                                var478 = null;
                                            } else {
                                                var478 = otherSource._level.map;
                                            }
                                            if (var67 >= 0 && var67 < var478.wid && var443 >= 0 && var443 < var478.hei) {
                                                var484 = var478.collisions;
                                                var485 = var478.wid;
                                                var487 = var67 + var443 * var485;
                                                var489 = var484[var487];
                                                if (var489 & 8 != 0) {
                                                    if (var67 < 0 || var67 >= var478.wid || var443 + 1 < 0 || var443 + 1 >= var478.hei || var478.collisions[var67 + (var443 + 1) * var478.wid] & 1 != 0) {
                                                        var76 = var67 >= 0 && var67 < var478.wid && var443 - 1 >= 0 && var443 - 1 < var478.hei && var478.collisions[var67 + (var443 - 1) * var478.wid] & 512 != 0;
                                                    } else {
                                                        var76 = true;
                                                    }
                                                } else {
                                                    var76 = false;
                                                }
                                            } else {
                                                var76 = false;
                                            }
                                        } else {
                                            var76 = false;
                                        }
                                    }
                                    if (!var76) {
                                        if (otherSource._level == null) {
                                            var532 = null;
                                        } else {
                                            var532 = otherSource._level.map;
                                        }
                                        var534 = cast(ignoreSpotType, Int);
                                        wid11 = var532.wid;
                                        var537 = var67 + var443 * var532.wid;
                                        if (var537 >= var532.fastSpots.length) {
                                            var78 = false;
                                        } else {
                                            fastSpots4 = cast var532.fastSpots;
                                            var542 = var532.fastSpots[var537];
                                            if (var542 != null) {
                                                if (var534 > 31) {
                                                    var546 = var542.high;
                                                } else {
                                                    var546 = var542.low;
                                                }
                                                var78 = var546 & 1 << var534 != 0;
                                            } else {
                                                var78 = false;
                                            }
                                        }
                                    } else {
                                        var78 = true;
                                    }
                                    if (!var78) {
                                        var442 = false;
                                        break;
                                    }
                                    var552 = var441 - var437;
                                    var441 = var552;
                                    if (var552 < 0) {
                                        var67 += var68;
                                        var441 += var434;
                                    }
                                }
                            } else {
                                var558 = var51 + 1;
                                for (var559 in var206...var558) {
                                    if (otherSource._level == null) {
                                        var561 = null;
                                    } else {
                                        var561 = otherSource._level.map;
                                    }
                                    if (var559 >= 0 && var559 < var561.wid && var67 >= 0 && var67 < var561.hei) {
                                        if (var559 >= 0 && var559 < var561.wid && var67 >= 0 && var67 < var561.hei) {
                                            wid12 = var561.wid;
                                            var583 = var561.collisions[var559 + var67 * var561.wid] & 1 != 0;
                                        } else {
                                            var583 = true;
                                        }
                                        if (var583) {
                                            wid13 = var561.wid;
                                            if (var561.collisions[var559 + var67 * var561.wid] & 4 == 0) {
                                                if (ignoreOneWay) {
                                                    if (otherSource._level == null) {
                                                        var597 = null;
                                                    } else {
                                                        var597 = otherSource._level.map;
                                                    }
                                                    if (var559 >= 0 && var559 < var597.wid && var67 >= 0 && var67 < var597.hei) {
                                                        var603 = var597.collisions;
                                                        var604 = var597.wid;
                                                        var606 = var559 + var67 * var604;
                                                        var608 = var603[var606];
                                                        if (var608 & 8 != 0) {
                                                            if (var559 < 0 || var559 >= var597.wid || var67 + 1 < 0 || var67 + 1 >= var597.hei || var597.collisions[var559 + (var67 + 1) * var597.wid] & 1 != 0) {
                                                                var652 = var559 >= 0 && var559 < var597.wid && var67 - 1 >= 0 && var67 - 1 < var597.hei && var597.collisions[var559 + (var67 - 1) * var597.wid] & 512 != 0;
                                                            } else {
                                                                var652 = true;
                                                            }
                                                        } else {
                                                            var652 = false;
                                                        }
                                                    } else {
                                                        var652 = false;
                                                    }
                                                } else {
                                                    var652 = false;
                                                }
                                            } else {
                                                var652 = true;
                                            }
                                        } else {
                                            var652 = true;
                                        }
                                    } else {
                                        if (ignoreOneWay) {
                                            if (otherSource._level == null) {
                                                var597 = null;
                                            } else {
                                                var597 = otherSource._level.map;
                                            }
                                            if (var559 >= 0 && var559 < var597.wid && var67 >= 0 && var67 < var597.hei) {
                                                var603 = var597.collisions;
                                                var604 = var597.wid;
                                                var606 = var559 + var67 * var604;
                                                var608 = var603[var606];
                                                if (var608 & 8 != 0) {
                                                    if (var559 < 0 || var559 >= var597.wid || var67 + 1 < 0 || var67 + 1 >= var597.hei || var597.collisions[var559 + (var67 + 1) * var597.wid] & 1 != 0) {
                                                        var652 = var559 >= 0 && var559 < var597.wid && var67 - 1 >= 0 && var67 - 1 < var597.hei && var597.collisions[var559 + (var67 - 1) * var597.wid] & 512 != 0;
                                                    } else {
                                                        var652 = true;
                                                    }
                                                } else {
                                                    var652 = false;
                                                }
                                            } else {
                                                var652 = false;
                                            }
                                        } else {
                                            var652 = false;
                                        }
                                    }
                                    if (!var652) {
                                        if (otherSource._level == null) {
                                            var654 = null;
                                        } else {
                                            var654 = otherSource._level.map;
                                        }
                                        var656 = cast(ignoreSpotType, Int);
                                        wid14 = var654.wid;
                                        var659 = var559 + var67 * var654.wid;
                                        if (var659 >= var654.fastSpots.length) {
                                            var662 = false;
                                        } else {
                                            fastSpots5 = cast var654.fastSpots;
                                            var665 = var654.fastSpots[var659];
                                            if (var665 != null) {
                                                if (var656 > 31) {
                                                    var669 = var665.high;
                                                } else {
                                                    var669 = var665.low;
                                                }
                                                var662 = var669 & 1 << var656 != 0;
                                            } else {
                                                var662 = false;
                                            }
                                        }
                                    } else {
                                        var662 = true;
                                    }
                                    if (!var662) {
                                        var442 = false;
                                        break;
                                    }
                                    var675 = var441 - var437;
                                    var441 = var675;
                                    if (var675 < 0) {
                                        var67 += var68;
                                        var441 += var434;
                                    }
                                }
                            }
                            var164 = var442;
                        }
                    } else {
                        var679 = var173;
                        var680 = var185;
                        var681 = var194;
                        var682 = var205;
                        if (ignoreOneWay) {
                            var79 = otherSource.isPositionEmptyWithoutOneWay;
                        } else {
                            var79 = otherSource.isPositionEmpty;
                        }
                        if (var79(var173, var185) && var79(var194, var205)) {
                            var686 = var205 - var185;
                            var687 = var194 - var173;
                            var689 = (var686 < 0 ? -var686 : var686);
                            var691 = (var687 < 0 ? -var687 : var687);
                            var692 = var689 > var691;
                            if (var689 > var691) {
                                var679 = var185;
                                var680 = var173;
                                var681 = var205;
                                var682 = var194;
                            }
                            if (var681 < var679) {
                                var693 = var679;
                                var679 = var681;
                                var681 = var693;
                                var694 = var680;
                                var680 = var682;
                                var682 = var694;
                            }
                            var695 = var681 - var679;
                            var696 = var682 - var680;
                            var700 = Math.floor((var682 - var680 < 0 ? -var696 : var696));
                            var704 = Math.floor(var695 / 2.0);
                            var705 = var680;
                            var706 = (var680 < var682 ? 1 : -1);
                            var707 = true;
                            if (var692) {
                                var710 = var681 + 1;
                                for (var711 in var679...var710) {
                                    var712 = var79(var705, var711);
                                    if (!var712) {
                                        var707 = false;
                                        break;
                                    }
                                    var714 = var704 - var700;
                                    var704 = var714;
                                    if (var714 < 0) {
                                        var705 += var706;
                                        var704 += var695;
                                    }
                                }
                            } else {
                                var720 = var681 + 1;
                                for (var721 in var679...var720) {
                                    var722 = var79(var721, var705);
                                    if (!var722) {
                                        var707 = false;
                                        break;
                                    }
                                    var724 = var704 - var700;
                                    var704 = var724;
                                    if (var724 < 0) {
                                        var705 += var706;
                                        var704 += var695;
                                    }
                                }
                            }
                            var164 = var707;
                        } else {
                            var164 = false;
                        }
                    }
                }
                var729 = !var164;
            } else {
                var729 = true;
            }
            if (var729) {
                owner3 = this.owner;
                tE15 = t.e;
                is3 = Std.is(tE15, en.inter.Door);
                if (!is3 && !Std.is(tE15, en.active.EtheralDoorSocle)) {
                    var761 = false;
                } else {
                    if (owner3._level == null) {
                        var741 = null;
                    } else {
                        var741 = owner3._level.map;
                    }
                    cx6 = tE15.cx;
                    cy6 = tE15.cy;
                    if (cx6 >= 0 && cx6 < var741.wid && cy6 >= 0 && cy6 < var741.hei) {
                        wid15 = var741.wid;
                        var761 = var741.collisions[cx6 + cy6 * var741.wid] & 1 != 0;
                    } else {
                        var761 = true;
                    }
                }
                if (var761) {
                    cx7 = tE15.cx;
                    var764 = tE15.cx - 1;
                    cy7 = tE15.cy;
                    var775 = owner3.sightCheckCase(var764, tE15.cy, false, null) || owner3.sightCheckCase(tE15.cx + 1, tE15.cy, false, null);
                } else {
                    cx8 = owner3.cx;
                    cx9 = owner3.cx;
                    xr3 = owner3.xr;
                    var784 = Std.int((cx9 + owner3.xr) * 24.0 / 24.0);
                    cy8 = owner3.cy;
                    cy9 = owner3.cy;
                    yr3 = owner3.yr;
                    var790 = (cy9 + owner3.yr) * 24.0;
                    hei3 = owner3.hei;
                    var797 = Std.int((var790 - owner3.hei * 0.5) / 24.0);
                    cx10 = tE15.cx;
                    cx11 = tE15.cx;
                    xr4 = tE15.xr;
                    var806 = Std.int((cx11 + tE15.xr) * 24.0 / 24.0);
                    cy10 = tE15.cy;
                    cy11 = tE15.cy;
                    yr4 = tE15.yr;
                    var812 = (cy11 + tE15.yr) * 24.0;
                    hei4 = tE15.hei;
                    var819 = Std.int((var812 - tE15.hei * 0.5) / 24.0);
                    if (ignoreSpotType != null) {
                        var820 = var784;
                        var821 = var797;
                        var822 = var806;
                        var823 = var819;
                        if (owner3._level == null) {
                            var825 = null;
                        } else {
                            var825 = owner3._level.map;
                        }
                        if (var784 >= 0 && var784 < var825.wid && var797 >= 0 && var797 < var825.hei) {
                            if (var784 >= 0 && var784 < var825.wid && var797 >= 0 && var797 < var825.hei) {
                                wid16 = var825.wid;
                                var847 = var825.collisions[var784 + var797 * var825.wid] & 1 != 0;
                            } else {
                                var847 = true;
                            }
                            if (var847) {
                                wid17 = var825.wid;
                                if (var825.collisions[var784 + var797 * var825.wid] & 4 == 0) {
                                    if (ignoreOneWay) {
                                        if (owner3._level == null) {
                                            var861 = null;
                                        } else {
                                            var861 = owner3._level.map;
                                        }
                                        if (var784 >= 0 && var784 < var861.wid && var797 >= 0 && var797 < var861.hei) {
                                            var867 = var861.collisions;
                                            var868 = var861.wid;
                                            var870 = var784 + var797 * var868;
                                            var872 = var867[var870];
                                            if (var872 & 8 != 0) {
                                                if (var784 < 0 || var784 >= var861.wid || var797 + 1 < 0 || var797 + 1 >= var861.hei || var861.collisions[var784 + (var797 + 1) * var861.wid] & 1 != 0) {
                                                    var916 = var784 >= 0 && var784 < var861.wid && var797 - 1 >= 0 && var797 - 1 < var861.hei && var861.collisions[var784 + (var797 - 1) * var861.wid] & 512 != 0;
                                                } else {
                                                    var916 = true;
                                                }
                                            } else {
                                                var916 = false;
                                            }
                                        } else {
                                            var916 = false;
                                        }
                                    } else {
                                        var916 = false;
                                    }
                                } else {
                                    var916 = true;
                                }
                            } else {
                                var916 = true;
                            }
                        } else {
                            if (ignoreOneWay) {
                                if (owner3._level == null) {
                                    var861 = null;
                                } else {
                                    var861 = owner3._level.map;
                                }
                                if (var784 >= 0 && var784 < var861.wid && var797 >= 0 && var797 < var861.hei) {
                                    var867 = var861.collisions;
                                    var868 = var861.wid;
                                    var870 = var784 + var797 * var868;
                                    var872 = var867[var870];
                                    if (var872 & 8 != 0) {
                                        if (var784 < 0 || var784 >= var861.wid || var797 + 1 < 0 || var797 + 1 >= var861.hei || var861.collisions[var784 + (var797 + 1) * var861.wid] & 1 != 0) {
                                            var916 = var784 >= 0 && var784 < var861.wid && var797 - 1 >= 0 && var797 - 1 < var861.hei && var861.collisions[var784 + (var797 - 1) * var861.wid] & 512 != 0;
                                        } else {
                                            var916 = true;
                                        }
                                    } else {
                                        var916 = false;
                                    }
                                } else {
                                    var916 = false;
                                }
                            } else {
                                var916 = false;
                            }
                        }
                        if (!var916) {
                            if (owner3._level == null) {
                                var918 = null;
                            } else {
                                var918 = owner3._level.map;
                            }
                            var920 = cast(ignoreSpotType, Int);
                            wid18 = var918.wid;
                            var923 = var784 + var797 * var918.wid;
                            if (var923 >= var918.fastSpots.length) {
                                var926 = false;
                            } else {
                                fastSpots6 = cast var918.fastSpots;
                                var929 = var918.fastSpots[var923];
                                if (var929 != null) {
                                    if (var920 > 31) {
                                        var933 = var929.high;
                                    } else {
                                        var933 = var929.low;
                                    }
                                    var926 = var933 & 1 << var920 != 0;
                                } else {
                                    var926 = false;
                                }
                            }
                        } else {
                            var926 = true;
                        }
                        if (var926) {
                            if (owner3._level == null) {
                                var939 = null;
                            } else {
                                var939 = owner3._level.map;
                            }
                            if (var806 >= 0 && var806 < var939.wid && var819 >= 0 && var819 < var939.hei) {
                                if (var806 >= 0 && var806 < var939.wid && var819 >= 0 && var819 < var939.hei) {
                                    wid19 = var939.wid;
                                    var961 = var939.collisions[var806 + var819 * var939.wid] & 1 != 0;
                                } else {
                                    var961 = true;
                                }
                                if (var961) {
                                    wid20 = var939.wid;
                                    if (var939.collisions[var806 + var819 * var939.wid] & 4 == 0) {
                                        if (ignoreOneWay) {
                                            if (owner3._level == null) {
                                                var975 = null;
                                            } else {
                                                var975 = owner3._level.map;
                                            }
                                            if (var806 >= 0 && var806 < var975.wid && var819 >= 0 && var819 < var975.hei) {
                                                var981 = var975.collisions;
                                                var982 = var975.wid;
                                                var984 = var806 + var819 * var982;
                                                var986 = var981[var984];
                                                if (var986 & 8 != 0) {
                                                    if (var806 < 0 || var806 >= var975.wid || var819 + 1 < 0 || var819 + 1 >= var975.hei || var975.collisions[var806 + (var819 + 1) * var975.wid] & 1 != 0) {
                                                        var1030 = var806 >= 0 && var806 < var975.wid && var819 - 1 >= 0 && var819 - 1 < var975.hei && var975.collisions[var806 + (var819 - 1) * var975.wid] & 512 != 0;
                                                    } else {
                                                        var1030 = true;
                                                    }
                                                } else {
                                                    var1030 = false;
                                                }
                                            } else {
                                                var1030 = false;
                                            }
                                        } else {
                                            var1030 = false;
                                        }
                                    } else {
                                        var1030 = true;
                                    }
                                } else {
                                    var1030 = true;
                                }
                            } else {
                                if (ignoreOneWay) {
                                    if (owner3._level == null) {
                                        var975 = null;
                                    } else {
                                        var975 = owner3._level.map;
                                    }
                                    if (var806 >= 0 && var806 < var975.wid && var819 >= 0 && var819 < var975.hei) {
                                        var981 = var975.collisions;
                                        var982 = var975.wid;
                                        var984 = var806 + var819 * var982;
                                        var986 = var981[var984];
                                        if (var986 & 8 != 0) {
                                            if (var806 < 0 || var806 >= var975.wid || var819 + 1 < 0 || var819 + 1 >= var975.hei || var975.collisions[var806 + (var819 + 1) * var975.wid] & 1 != 0) {
                                                var1030 = var806 >= 0 && var806 < var975.wid && var819 - 1 >= 0 && var819 - 1 < var975.hei && var975.collisions[var806 + (var819 - 1) * var975.wid] & 512 != 0;
                                            } else {
                                                var1030 = true;
                                            }
                                        } else {
                                            var1030 = false;
                                        }
                                    } else {
                                        var1030 = false;
                                    }
                                } else {
                                    var1030 = false;
                                }
                            }
                            if (!var1030) {
                                if (owner3._level == null) {
                                    var1032 = null;
                                } else {
                                    var1032 = owner3._level.map;
                                }
                                var1034 = cast(ignoreSpotType, Int);
                                wid21 = var1032.wid;
                                var1037 = var806 + var819 * var1032.wid;
                                if (var1037 >= var1032.fastSpots.length) {
                                    var1040 = false;
                                } else {
                                    fastSpots7 = cast var1032.fastSpots;
                                    var1043 = var1032.fastSpots[var1037];
                                    if (var1043 != null) {
                                        if (var1034 > 31) {
                                            var1047 = var1043.high;
                                        } else {
                                            var1047 = var1043.low;
                                        }
                                        var1040 = var1047 & 1 << var1034 != 0;
                                    } else {
                                        var1040 = false;
                                    }
                                }
                            } else {
                                var1040 = true;
                            }
                            var1053 = !var1040;
                        } else {
                            var1053 = true;
                        }
                        if (var1053) {
                            var775 = false;
                        } else {
                            var1056 = var819 - var797;
                            var1057 = var806 - var784;
                            var1059 = (var1056 < 0 ? -var1056 : var1056);
                            var1061 = (var1057 < 0 ? -var1057 : var1057);
                            var1062 = var1059 > var1061;
                            if (var1059 > var1061) {
                                var820 = var797;
                                var821 = var784;
                                var822 = var819;
                                var823 = var806;
                            }
                            if (var822 < var820) {
                                var1063 = var820;
                                var820 = var822;
                                var822 = var1063;
                                var1064 = var821;
                                var821 = var823;
                                var823 = var1064;
                            }
                            var1065 = var822 - var820;
                            var1066 = var823 - var821;
                            var1070 = Math.floor((var823 - var821 < 0 ? -var1066 : var1066));
                            var1074 = Math.floor(var1065 / 2.0);
                            var1075 = var821;
                            var1076 = (var821 < var823 ? 1 : -1);
                            var1077 = true;
                            if (var1062) {
                                var1080 = var822 + 1;
                                for (var1081 in var820...var1080) {
                                    if (owner3._level == null) {
                                        var1083 = null;
                                    } else {
                                        var1083 = owner3._level.map;
                                    }
                                    if (var1075 >= 0 && var1075 < var1083.wid && var1081 >= 0 && var1081 < var1083.hei) {
                                        if (var1075 >= 0 && var1075 < var1083.wid && var1081 >= 0 && var1081 < var1083.hei) {
                                            wid22 = var1083.wid;
                                            var1105 = var1083.collisions[var1075 + var1081 * var1083.wid] & 1 != 0;
                                        } else {
                                            var1105 = true;
                                        }
                                        if (var1105) {
                                            wid23 = var1083.wid;
                                            if (var1083.collisions[var1075 + var1081 * var1083.wid] & 4 == 0) {
                                                if (ignoreOneWay) {
                                                    if (owner3._level == null) {
                                                        var1119 = null;
                                                    } else {
                                                        var1119 = owner3._level.map;
                                                    }
                                                    if (var1075 >= 0 && var1075 < var1119.wid && var1081 >= 0 && var1081 < var1119.hei) {
                                                        var1125 = var1119.collisions;
                                                        var1126 = var1119.wid;
                                                        var1128 = var1075 + var1081 * var1126;
                                                        var1130 = var1125[var1128];
                                                        if (var1130 & 8 != 0) {
                                                            if (var1075 < 0 || var1075 >= var1119.wid || var1081 + 1 < 0 || var1081 + 1 >= var1119.hei || var1119.collisions[var1075 + (var1081 + 1) * var1119.wid] & 1 != 0) {
                                                                var1174 = var1075 >= 0 && var1075 < var1119.wid && var1081 - 1 >= 0 && var1081 - 1 < var1119.hei && var1119.collisions[var1075 + (var1081 - 1) * var1119.wid] & 512 != 0;
                                                            } else {
                                                                var1174 = true;
                                                            }
                                                        } else {
                                                            var1174 = false;
                                                        }
                                                    } else {
                                                        var1174 = false;
                                                    }
                                                } else {
                                                    var1174 = false;
                                                }
                                            } else {
                                                var1174 = true;
                                            }
                                        } else {
                                            var1174 = true;
                                        }
                                    } else {
                                        if (ignoreOneWay) {
                                            if (owner3._level == null) {
                                                var1119 = null;
                                            } else {
                                                var1119 = owner3._level.map;
                                            }
                                            if (var1075 >= 0 && var1075 < var1119.wid && var1081 >= 0 && var1081 < var1119.hei) {
                                                var1125 = var1119.collisions;
                                                var1126 = var1119.wid;
                                                var1128 = var1075 + var1081 * var1126;
                                                var1130 = var1125[var1128];
                                                if (var1130 & 8 != 0) {
                                                    if (var1075 < 0 || var1075 >= var1119.wid || var1081 + 1 < 0 || var1081 + 1 >= var1119.hei || var1119.collisions[var1075 + (var1081 + 1) * var1119.wid] & 1 != 0) {
                                                        var1174 = var1075 >= 0 && var1075 < var1119.wid && var1081 - 1 >= 0 && var1081 - 1 < var1119.hei && var1119.collisions[var1075 + (var1081 - 1) * var1119.wid] & 512 != 0;
                                                    } else {
                                                        var1174 = true;
                                                    }
                                                } else {
                                                    var1174 = false;
                                                }
                                            } else {
                                                var1174 = false;
                                            }
                                        } else {
                                            var1174 = false;
                                        }
                                    }
                                    if (!var1174) {
                                        if (owner3._level == null) {
                                            var1176 = null;
                                        } else {
                                            var1176 = owner3._level.map;
                                        }
                                        var1178 = cast(ignoreSpotType, Int);
                                        wid24 = var1176.wid;
                                        var1181 = var1075 + var1081 * var1176.wid;
                                        if (var1181 >= var1176.fastSpots.length) {
                                            var80 = false;
                                        } else {
                                            fastSpots8 = cast var1176.fastSpots;
                                            var1186 = var1176.fastSpots[var1181];
                                            if (var1186 != null) {
                                                if (var1178 > 31) {
                                                    var1190 = var1186.high;
                                                } else {
                                                    var1190 = var1186.low;
                                                }
                                                var80 = var1190 & 1 << var1178 != 0;
                                            } else {
                                                var80 = false;
                                            }
                                        }
                                    } else {
                                        var80 = true;
                                    }
                                    if (!var80) {
                                        var1077 = false;
                                        break;
                                    }
                                    var1196 = var1074 - var1070;
                                    var1074 = var1196;
                                    if (var1196 < 0) {
                                        var1075 += var1076;
                                        var1074 += var1065;
                                    }
                                }
                            } else {
                                var1202 = var822 + 1;
                                for (var1203 in var820...var1202) {
                                    if (owner3._level == null) {
                                        var1205 = null;
                                    } else {
                                        var1205 = owner3._level.map;
                                    }
                                    if (var1203 >= 0 && var1203 < var1205.wid && var1075 >= 0 && var1075 < var1205.hei) {
                                        if (var1203 >= 0 && var1203 < var1205.wid && var1075 >= 0 && var1075 < var1205.hei) {
                                            wid25 = var1205.wid;
                                            var1227 = var1205.collisions[var1203 + var1075 * var1205.wid] & 1 != 0;
                                        } else {
                                            var1227 = true;
                                        }
                                        if (var1227) {
                                            wid26 = var1205.wid;
                                            if (var1205.collisions[var1203 + var1075 * var1205.wid] & 4 == 0) {
                                                if (ignoreOneWay) {
                                                    if (owner3._level == null) {
                                                        var1241 = null;
                                                    } else {
                                                        var1241 = owner3._level.map;
                                                    }
                                                    if (var1203 >= 0 && var1203 < var1241.wid && var1075 >= 0 && var1075 < var1241.hei) {
                                                        var1247 = var1241.collisions;
                                                        var1248 = var1241.wid;
                                                        var1250 = var1203 + var1075 * var1248;
                                                        var1252 = var1247[var1250];
                                                        if (var1252 & 8 != 0) {
                                                            if (var1203 < 0 || var1203 >= var1241.wid || var1075 + 1 < 0 || var1075 + 1 >= var1241.hei || var1241.collisions[var1203 + (var1075 + 1) * var1241.wid] & 1 != 0) {
                                                                var1296 = var1203 >= 0 && var1203 < var1241.wid && var1075 - 1 >= 0 && var1075 - 1 < var1241.hei && var1241.collisions[var1203 + (var1075 - 1) * var1241.wid] & 512 != 0;
                                                            } else {
                                                                var1296 = true;
                                                            }
                                                        } else {
                                                            var1296 = false;
                                                        }
                                                    } else {
                                                        var1296 = false;
                                                    }
                                                } else {
                                                    var1296 = false;
                                                }
                                            } else {
                                                var1296 = true;
                                            }
                                        } else {
                                            var1296 = true;
                                        }
                                    } else {
                                        if (ignoreOneWay) {
                                            if (owner3._level == null) {
                                                var1241 = null;
                                            } else {
                                                var1241 = owner3._level.map;
                                            }
                                            if (var1203 >= 0 && var1203 < var1241.wid && var1075 >= 0 && var1075 < var1241.hei) {
                                                var1247 = var1241.collisions;
                                                var1248 = var1241.wid;
                                                var1250 = var1203 + var1075 * var1248;
                                                var1252 = var1247[var1250];
                                                if (var1252 & 8 != 0) {
                                                    if (var1203 < 0 || var1203 >= var1241.wid || var1075 + 1 < 0 || var1075 + 1 >= var1241.hei || var1241.collisions[var1203 + (var1075 + 1) * var1241.wid] & 1 != 0) {
                                                        var1296 = var1203 >= 0 && var1203 < var1241.wid && var1075 - 1 >= 0 && var1075 - 1 < var1241.hei && var1241.collisions[var1203 + (var1075 - 1) * var1241.wid] & 512 != 0;
                                                    } else {
                                                        var1296 = true;
                                                    }
                                                } else {
                                                    var1296 = false;
                                                }
                                            } else {
                                                var1296 = false;
                                            }
                                        } else {
                                            var1296 = false;
                                        }
                                    }
                                    if (!var1296) {
                                        if (owner3._level == null) {
                                            var1298 = null;
                                        } else {
                                            var1298 = owner3._level.map;
                                        }
                                        var1300 = cast(ignoreSpotType, Int);
                                        wid27 = var1298.wid;
                                        var1303 = var1203 + var1075 * var1298.wid;
                                        if (var1303 >= var1298.fastSpots.length) {
                                            var1306 = false;
                                        } else {
                                            fastSpots9 = cast var1298.fastSpots;
                                            var1309 = var1298.fastSpots[var1303];
                                            if (var1309 != null) {
                                                if (var1300 > 31) {
                                                    var1313 = var1309.high;
                                                } else {
                                                    var1313 = var1309.low;
                                                }
                                                var1306 = var1313 & 1 << var1300 != 0;
                                            } else {
                                                var1306 = false;
                                            }
                                        }
                                    } else {
                                        var1306 = true;
                                    }
                                    if (!var1306) {
                                        var1077 = false;
                                        break;
                                    }
                                    var1319 = var1074 - var1070;
                                    var1074 = var1319;
                                    if (var1319 < 0) {
                                        var1075 += var1076;
                                        var1074 += var1065;
                                    }
                                }
                            }
                            var775 = var1077;
                        }
                    } else {
                        var1323 = var784;
                        var1324 = var797;
                        var1325 = var806;
                        var1326 = var819;
                        if (ignoreOneWay) {
                            var1327 = owner3.isPositionEmptyWithoutOneWay;
                        } else {
                            var1327 = owner3.isPositionEmpty;
                        }
                        if (var1327(var784, var797) && var1327(var806, var819)) {
                            var1331 = var819 - var797;
                            var1332 = var806 - var784;
                            var1334 = (var1331 < 0 ? -var1331 : var1331);
                            var1336 = (var1332 < 0 ? -var1332 : var1332);
                            var1337 = var1334 > var1336;
                            if (var1334 > var1336) {
                                var1323 = var797;
                                var1324 = var784;
                                var1325 = var819;
                                var1326 = var806;
                            }
                            if (var1325 < var1323) {
                                var1338 = var1323;
                                var1323 = var1325;
                                var1325 = var1338;
                                var1339 = var1324;
                                var1324 = var1326;
                                var1326 = var1339;
                            }
                            var1340 = var1325 - var1323;
                            var1341 = var1326 - var1324;
                            var1345 = Math.floor((var1326 - var1324 < 0 ? -var1341 : var1341));
                            var1349 = Math.floor(var1340 / 2.0);
                            var1350 = var1324;
                            var1351 = (var1324 < var1326 ? 1 : -1);
                            var1352 = true;
                            if (var1337) {
                                var1355 = var1325 + 1;
                                for (var1356 in var1323...var1355) {
                                    var1357 = var1327(var1350, var1356);
                                    if (!var1357) {
                                        var1352 = false;
                                        break;
                                    }
                                    var1359 = var1349 - var1345;
                                    var1349 = var1359;
                                    if (var1359 < 0) {
                                        var1350 += var1351;
                                        var1349 += var1340;
                                    }
                                }
                            } else {
                                var1365 = var1325 + 1;
                                for (var1366 in var1323...var1365) {
                                    var1367 = var1327(var1366, var1350);
                                    if (!var1367) {
                                        var1352 = false;
                                        break;
                                    }
                                    var1369 = var1349 - var1345;
                                    var1349 = var1369;
                                    if (var1369 < 0) {
                                        var1350 += var1351;
                                        var1349 += var1340;
                                    }
                                }
                            }
                            var775 = var1352;
                        } else {
                            var775 = false;
                        }
                    }
                }
                var1374 = !var775;
            } else {
                var1374 = false;
            }
            if (var1374) {
                t.out = true;
            }
        }
    }

    public function filterInCollisions(): Void {
        var lMap: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var14: Bool;
        var owner2: Entity = this.owner;
        if (owner2._level == null) {
            lMap = null;
        } else {
            lMap = owner2._level.map;
        }
        for (t in this.currents) {
            if (!t.out) {
                eCx = t.e.cx;
                eCy = t.e.cy;
                var14 = eCx < 0 || eCx >= lMap.wid || eCy < 0 || eCy >= lMap.hei || lMap.collisions[eCx + eCy * lMap.wid] & 1 != 0;
            } else {
                var14 = false;
            }
            if (var14) {
                t.out = true;
            }
        }
    }

    public function filterUntargetables(): Void {
        var tE: en.Mob;
        var var34: Bool;
        var var37: Bool;
        for (t in this.currents) {
            if (!t.out) {
                if (t.e.affects[84].length <= 0) {
                    if (t.e.life > 0) {
                        if (Std.is(t.e, en.Mob)) {
                            tE = (cast t.e : en.Mob);
                            var34 = tE.cd != null && tE.cd.fastCheck.exists(46137344);
                        } else {
                            var34 = false;
                        }
                    } else {
                        var34 = true;
                    }
                    var37 = var34 || !t.e.canBeHitBy(this.owner);
                } else {
                    var37 = false;
                }
            } else {
                var37 = false;
            }
            if (var37) {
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
        var owner2: Entity;
        var tE: Entity;
        var var28: Float;
        var var60: Float;
        var var67: Float;
        var var73: Float;
        var d: Float;
        for (t in this.currents) {
            owner2 = this.owner;
            tE = t.e;
            if (tE == null) {
                var28 = 0.0;
            } else {
                var28 = Math.atan2((tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - ((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5), (tE.cx + tE.xr) * 24.0 - (owner2.cx + owner2.xr) * 24.0);
            }
            var60 = var28;
            while (var60 < -3.141592653589793) {
                var60 += 6.283185307179586;
            }
            while (var60 > 3.141592653589793) {
                var60 -= 6.283185307179586;
            }
            var67 = ang;
            while (var67 < -3.141592653589793) {
                var67 += 6.283185307179586;
            }
            while (var67 > 3.141592653589793) {
                var67 -= 6.283185307179586;
            }
            var73 = var60 - var67;
            while (var73 < -3.141592653589793) {
                var73 += 6.283185307179586;
            }
            while (var73 > 3.141592653589793) {
                var73 -= 6.283185307179586;
            }
            d = (var73 < 0.0 ? -var73 : var73);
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
        var tE: Entity;
        var owner2: Entity;
        var var12: Bool;
        var tE2: Entity;
        var owner3: Entity;
        var var16: Bool;
        for (t in this.currents) {
            if (!t.out) {
                if (this.owner.dir == -1) {
                    tE = t.e;
                    owner2 = this.owner;
                    var12 = (tE.cx + tE.xr) * 24.0 > (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    var12 = false;
                }
                if (!var12) {
                    if (this.owner.dir == 1) {
                        tE2 = t.e;
                        owner3 = this.owner;
                        var16 = (tE2.cx + tE2.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 - 24.0;
                    } else {
                        var16 = false;
                    }
                } else {
                    var16 = true;
                }
                if (var16) {
                    t.out = true;
                }
            }
        }
    }

    public function front(pow_: Null<Float> = 1.0): Void {
        var tE: Entity;
        var owner2: Entity;
        var var14: Bool;
        var tE2: Entity;
        var owner3: Entity;
        var var17: Bool;
        for (t in this.currents) {
            if (!t.out) {
                if (this.owner.dir == -1) {
                    tE = t.e;
                    owner2 = this.owner;
                    var14 = (tE.cx + tE.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    var14 = false;
                }
                if (!var14) {
                    if (this.owner.dir == 1) {
                        tE2 = t.e;
                        owner3 = this.owner;
                        var17 = (tE2.cx + tE2.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 - 24.0;
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = true;
                }
                if (var17) {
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
