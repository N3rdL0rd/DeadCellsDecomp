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
            var3[allLength - 1] = cast null;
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
            var5[var17 - 1] = cast null;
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
                var14[var21 - 1] = cast null;
            }
            this.currents = var14;
            if (idx > 0) {
                (cast this.currents : hl.types.ArrayBase).blit(0, cast old, 0, idx);
            }
            (cast this.currents : hl.types.ArrayBase).blit(idx, cast old, idx + 1, old.length - idx - 1);
        }
    }

    public function filterByArea(a: tool.Area): Void {
        for (t in this.currents) {
            var var649: Bool;
            if (!t.out) {
                var tE: Entity;
                tE = t.e;
                var var29: Bool;
                if (tE.life > 0 && !tE.destroyed) {
                    if (tE.useRectHitbox) {
                        if (a.isCircle) {
                            var var16: Float;
                            if (a.relativeTo == null) {
                                var16 = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                var16 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var21: Bool;
                            if (var16 >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var59: Float;
                                if (a.relativeTo == null) {
                                    var59 = a.x;
                                } else {
                                    var aRelativeTo2: Entity;
                                    aRelativeTo2 = a.relativeTo;
                                    var59 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var21 = var59 < (tE.cx + tE.xr) * 24.0 + tE.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            var var23: Bool;
                            if (var21) {
                                var var90: Float;
                                if (a.relativeTo == null) {
                                    var90 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo3: Entity;
                                        aRelativeTo3 = a.relativeTo;
                                        var90 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity;
                                        aRelativeTo4 = a.relativeTo;
                                        var90 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                var23 = var90 >= (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - tE.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                var var149: Float;
                                if (a.relativeTo == null) {
                                    var149 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo5: Entity;
                                        aRelativeTo5 = a.relativeTo;
                                        var149 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        var149 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                var29 = var149 < (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 + tE.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                        } else {
                            var var211: Float;
                            if (a.relativeTo == null) {
                                var211 = a.x;
                            } else {
                                var aRelativeTo7: Entity;
                                aRelativeTo7 = a.relativeTo;
                                var211 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var262: Bool;
                            if (var211 >= (tE.cx + tE.xr) * 24.0 - tE.radius - a.widPx * 0.5) {
                                var var237: Float;
                                if (a.relativeTo == null) {
                                    var237 = a.x;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
                                    var237 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var262 = var237 < (tE.cx + tE.xr) * 24.0 + tE.radius + a.widPx * 0.5;
                            } else {
                                var262 = false;
                            }
                            var var317: Bool;
                            if (var262) {
                                var var264: Float;
                                if (a.relativeTo == null) {
                                    var264 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo9: Entity;
                                        aRelativeTo9 = a.relativeTo;
                                        var264 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        var264 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                var317 = var264 >= (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - tE.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                var317 = false;
                            }
                            if (var317) {
                                var var319: Float;
                                if (a.relativeTo == null) {
                                    var319 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        var319 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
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
                            var var15: Float;
                            if (a.relativeTo == null) {
                                var15 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                var15 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var392: Float;
                            if (a.relativeTo == null) {
                                var392 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity;
                                    aRelativeTo14 = a.relativeTo;
                                    var392 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    var392 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var var434: Float;
                            var434 = (tE.cx + tE.xr) * 24.0;
                            var var444: Float;
                            var444 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5;
                            var29 = (var15 - var434) * (var15 - var434) + (var392 - var444) * (var392 - var444) <= (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + tE.radius);
                        } else {
                            var var472: Float;
                            if (a.relativeTo == null) {
                                var472 = a.x;
                            } else {
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                var472 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var530: Bool;
                            if ((tE.cx + tE.xr) * 24.0 >= var472 - a.widPx * 0.5 - tE.radius * 0.75) {
                                var var502: Float;
                                if (a.relativeTo == null) {
                                    var502 = a.x;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    var502 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var530 = (tE.cx + tE.xr) * 24.0 < var502 + a.widPx * 0.5 + tE.radius * 0.75;
                            } else {
                                var530 = false;
                            }
                            var var588: Bool;
                            if (var530) {
                                var var533: Float;
                                if (a.relativeTo == null) {
                                    var533 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        var533 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        var533 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                var588 = (tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 >= var533 - a.heiPx * 0.5 - tE.radius * 0.75;
                            } else {
                                var588 = false;
                            }
                            if (var588) {
                                var var591: Float;
                                if (a.relativeTo == null) {
                                    var591 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        var591 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity;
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
        var d: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                var var14: Entity;
                var14 = (origin != null ? origin : this.owner);
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var var28: Float;
                    var28 = var14.cx + var14.xr - (tE.cx + tE.xr);
                    var var41: Float;
                    var41 = var14.cy + var14.yr - 0.020833333333333332 * var14.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var28 * var28 + var41 * var41;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var var47: Float;
                    var47 = d / (maxDistCase * maxDistCase);
                    t.score += cast(pow_, Float) * (1.0 - (var47 > 1.0 ? 1.0 : var47));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function filterByGrenadeDistance(maxDistCase: Float, pow_: Null<Float> = 1.0): Void {
        var d: Float = 0.0;
        var max: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                var owner2: Entity;
                owner2 = this.owner;
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var var29: Float;
                    var29 = owner2.cx + owner2.xr - (tE.cx + tE.xr);
                    var var42: Float;
                    var42 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var29 * var29 + var42 * var42;
                }
                max = maxDistCase + t.e.radius / 24.0;
                if (max * max >= d) {
                    var var52: Float;
                    var52 = d / (max * max);
                    t.score += cast(pow_, Float) * (1.0 - (var52 > 1.0 ? 1.0 : var52));
                } else {
                    t.out = true;
                }
            }
        }
    }

    public function scoreDistance(maxDistCase: Float, multiplier: Float = 1.0): Void {
        var d: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                var owner2: Entity;
                owner2 = this.owner;
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var var28: Float;
                    var28 = owner2.cx + owner2.xr - (tE.cx + tE.xr);
                    var var41: Float;
                    var41 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var28 * var28 + var41 * var41;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var var47: Float;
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
        for (t in this.currents) {
            if (!t.out && Std.is(t.e, en.Mob)) {
                var var19: Bool;
                if (!(cast t.e : en.Mob).elite) {
                    var tE: en.Mob;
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
        var d: Float = 0.0;
        for (t in this.currents) {
            if (!t.out) {
                var tE: Entity;
                tE = t.e;
                if (tE == null) {
                    d = 99999.0;
                } else {
                    var var27: Float;
                    var27 = e.cx + e.xr - (tE.cx + tE.xr);
                    var var40: Float;
                    var40 = e.cy + e.yr - 0.020833333333333332 * e.hei - (tE.cy + tE.yr - 0.020833333333333332 * tE.hei);
                    d = var27 * var27 + var40 * var40;
                }
                if (maxDistCase * maxDistCase >= d) {
                    var var46: Float;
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
        for (t in this.currents) {
            if (!t.out) {
                var tScore: Float;
                tScore = t.score;
                var var12: Null<Float>;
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
        for (t in this.currents) {
            if (!t.out) {
                var var22: Float;
                var22 = t.e.life / t.e.maxLife;
                t.score += cast(pow_, Float) * (1.0 - (var22 < 0.0 ? 0.0 : (var22 > 1.0 ? 1.0 : var22)));
            }
        }
    }

    public function same(e: Entity, pow_: Null<Float> = 1.0): Void {
        for (t in this.currents) {
            if (!t.out) {
                var tScore: Float;
                tScore = t.score;
                var var13: Null<Float>;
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

    public function filterBySight(otherSource: Entity, ignoreOneWay: Null<Bool> = null, ignoreSpotType: Null<Int>): Void {
        var owner2: Entity = this.owner;
        var lMap: LevelMap;
        if (owner2._level == null) {
            lMap = null;
        } else {
            lMap = owner2._level.map;
        }
        for (t in this.currents) {
            var var18: Bool;
            var18 = t.out;
            if (var18) {
                continue;
            }
            var tE: Entity;
            tE = t.e;
            var eCx: Int;
            eCx = t.e.cx;
            var tE4: Entity;
            tE4 = t.e;
            var eCy: Int;
            eCy = t.e.cy;
            if (eCx >= 0 && eCx < lMap.wid && eCy >= 0 && eCy < lMap.hei) {
                var lMapWid: Int;
                lMapWid = lMap.wid;
                var18 = lMap.collisions[eCx + eCy * lMap.wid] & 1 != 0;
            } else {
                var18 = true;
            }
            if (var18) {
                var tE5: Entity;
                tE5 = t.e;
                var18 = Std.is(t.e, en.inter.BreakableWall);
                var source: Entity;
                if (var18) {
                    if (otherSource == null) {
                        source = this.owner;
                    } else {
                        source = otherSource;
                    }
                    var tE2: Entity;
                    tE2 = t.e;
                    var wall: en.inter.BreakableWall;
                    wall = (cast t.e : en.inter.BreakableWall);
                    var wallCwid: Int;
                    wallCwid = wall.cwid;
                    var halfWid: Int;
                    halfWid = Std.int(wall.cwid * 0.5);
                    var wallChei: Int;
                    wallChei = wall.chei;
                    var halfHei: Int;
                    halfHei = Std.int(wall.chei * 0.5);
                    var tE3: Entity;
                    tE3 = t.e;
                    var eCx2: Int;
                    eCx2 = t.e.cx;
                    var tE6: Entity;
                    tE6 = t.e;
                    var18 = source.sightCheckCase(eCx2 - halfWid - 1, (t.e.cy : Int) - halfHei, ignoreOneWay, ignoreSpotType);
                    if (!var18) {
                        var tE7: Entity;
                        tE7 = t.e;
                        var eCx3: Int;
                        eCx3 = t.e.cx;
                        var tE8: Entity;
                        tE8 = t.e;
                        var18 = !source.sightCheckCase(eCx3 + halfWid + 1, (t.e.cy : Int) - halfHei, ignoreOneWay, ignoreSpotType);
                    } else {
                        var18 = false;
                    }
                    t.out = var18;
                    continue;
                }
                var tE9: Entity;
                tE9 = t.e;
                var var36: Bool;
                var36 = Std.is(t.e, en.inter.Door);
                if (var36 || Std.is(t.e, en.inter.HiddenBlock)) {
                    if (otherSource == null) {
                        source = this.owner;
                    } else {
                        source = otherSource;
                    }
                    var tE10: Entity;
                    tE10 = t.e;
                    var eCx4: Int;
                    eCx4 = t.e.cx;
                    var tE11: Entity;
                    tE11 = t.e;
                    var36 = source.sightCheckCase(eCx4 - 1, t.e.cy, ignoreOneWay, ignoreSpotType);
                    if (!var36) {
                        var tE12: Entity;
                        tE12 = t.e;
                        var eCx5: Int;
                        eCx5 = t.e.cx;
                        var tE13: Entity;
                        tE13 = t.e;
                        var36 = !source.sightCheckCase(eCx5 + 1, t.e.cy, ignoreOneWay, ignoreSpotType);
                    } else {
                        var36 = false;
                    }
                    t.out = var36;
                    continue;
                }
            }
            var var729: Bool;
            if (otherSource != null) {
                var tE14: Entity;
                tE14 = t.e;
                var is2: Bool;
                is2 = Std.is(tE14, en.inter.Door);
                var var43: Bool;
                if (!is2 && !Std.is(tE14, en.active.EtheralDoorSocle)) {
                    var43 = false;
                } else {
                    var var21: LevelMap;
                    if (otherSource._level == null) {
                        var21 = null;
                    } else {
                        var21 = otherSource._level.map;
                    }
                    var cx2: Int;
                    cx2 = tE14.cx;
                    var cy2: Int;
                    cy2 = tE14.cy;
                    if (cx2 >= 0 && cx2 < var21.wid && cy2 >= 0 && cy2 < var21.hei) {
                        var wid2: Int;
                        wid2 = var21.wid;
                        var43 = var21.collisions[cx2 + cy2 * var21.wid] & 1 != 0;
                    } else {
                        var43 = true;
                    }
                }
                var var164: Bool;
                if (var43) {
                    var cx3: Int;
                    cx3 = tE14.cx;
                    var var155: Int;
                    var155 = tE14.cx - 1;
                    var cy3: Int;
                    cy3 = tE14.cy;
                    var164 = otherSource.sightCheckCase(var155, tE14.cy, false, null) || otherSource.sightCheckCase(tE14.cx + 1, tE14.cy, false, null);
                } else {
                    var otherSourceCx: Int;
                    otherSourceCx = otherSource.cx;
                    var otherSourceCx2: Float;
                    otherSourceCx2 = otherSource.cx;
                    var otherSourceXr: Float;
                    otherSourceXr = otherSource.xr;
                    var var173: Int;
                    var173 = Std.int((otherSourceCx2 + otherSource.xr) * 24.0 / 24.0);
                    var otherSourceCy: Int;
                    otherSourceCy = otherSource.cy;
                    var otherSourceCy2: Float;
                    otherSourceCy2 = otherSource.cy;
                    var otherSourceYr: Float;
                    otherSourceYr = otherSource.yr;
                    var var179: Float;
                    var179 = (otherSourceCy2 + otherSource.yr) * 24.0;
                    var otherSourceHei: Float;
                    otherSourceHei = otherSource.hei;
                    var var185: Int;
                    var185 = Std.int((var179 - otherSource.hei * 0.5) / 24.0);
                    var cx4: Int;
                    cx4 = tE14.cx;
                    var cx5: Float;
                    cx5 = tE14.cx;
                    var xr2: Float;
                    xr2 = tE14.xr;
                    var var194: Int;
                    var194 = Std.int((cx5 + tE14.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = tE14.cy;
                    var cy5: Float;
                    cy5 = tE14.cy;
                    var yr2: Float;
                    yr2 = tE14.yr;
                    var var199: Float;
                    var199 = (cy5 + tE14.yr) * 24.0;
                    var hei2: Float;
                    hei2 = tE14.hei;
                    var var205: Int;
                    var205 = Std.int((var199 - tE14.hei * 0.5) / 24.0);
                    if (ignoreSpotType != null) {
                        var var206: Int;
                        var206 = var173;
                        var var50: Int;
                        var50 = var185;
                        var var51: Int;
                        var51 = var194;
                        var var52: Int;
                        var52 = var205;
                        var var208: LevelMap;
                        if (otherSource._level == null) {
                            var208 = null;
                        } else {
                            var208 = otherSource._level.map;
                        }
                        var var44: LevelMap;
                        var var246: Array<Int>;
                        var var247: Int;
                        var var249: Int;
                        var var251: Int;
                        var var58: Bool;
                        if (var173 >= 0 && var173 < var208.wid && var185 >= 0 && var185 < var208.hei) {
                            var var227: Bool;
                            if (var173 >= 0 && var173 < var208.wid && var185 >= 0 && var185 < var208.hei) {
                                var wid3: Int;
                                wid3 = var208.wid;
                                var227 = var208.collisions[var173 + var185 * var208.wid] & 1 != 0;
                            } else {
                                var227 = true;
                            }
                            if (var227) {
                                var wid5: Int;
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
                        var var60: Bool;
                        if (!var58) {
                            var var294: LevelMap;
                            if (otherSource._level == null) {
                                var294 = null;
                            } else {
                                var294 = otherSource._level.map;
                            }
                            var var296: Int;
                            var296 = cast(ignoreSpotType, Int);
                            var wid6: Int;
                            wid6 = var294.wid;
                            var var299: Int;
                            var299 = var173 + var185 * var294.wid;
                            if (var299 >= var294.fastSpots.length) {
                                var60 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var294.fastSpots;
                                var var61: SpotFlags;
                                var61 = var294.fastSpots[var299];
                                if (var61 != null) {
                                    var var306: Int;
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
                        var var422: Bool;
                        if (var60) {
                            var var312: LevelMap;
                            if (otherSource._level == null) {
                                var312 = null;
                            } else {
                                var312 = otherSource._level.map;
                            }
                            var var56: LevelMap;
                            var var353: Array<Int>;
                            var var354: Int;
                            var var356: Int;
                            var var358: Int;
                            var var62: Bool;
                            if (var194 >= 0 && var194 < var312.wid && var205 >= 0 && var205 < var312.hei) {
                                var var334: Bool;
                                if (var194 >= 0 && var194 < var312.wid && var205 >= 0 && var205 < var312.hei) {
                                    var wid7: Int;
                                    wid7 = var312.wid;
                                    var334 = var312.collisions[var194 + var205 * var312.wid] & 1 != 0;
                                } else {
                                    var334 = true;
                                }
                                if (var334) {
                                    var wid8: Int;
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
                            var var63: Bool;
                            if (!var62) {
                                var var403: LevelMap;
                                if (otherSource._level == null) {
                                    var403 = null;
                                } else {
                                    var403 = otherSource._level.map;
                                }
                                var var405: Int;
                                var405 = cast(ignoreSpotType, Int);
                                var wid9: Int;
                                wid9 = var403.wid;
                                var var408: Int;
                                var408 = var194 + var205 * var403.wid;
                                if (var408 >= var403.fastSpots.length) {
                                    var63 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var403.fastSpots;
                                    var var413: SpotFlags;
                                    var413 = var403.fastSpots[var408];
                                    if (var413 != null) {
                                        var var417: Int;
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
                            var var425: Int;
                            var425 = var205 - var185;
                            var var426: Int;
                            var426 = var194 - var173;
                            var var428: Int;
                            var428 = (var425 < 0 ? -var425 : var425);
                            var var430: Int;
                            var430 = (var426 < 0 ? -var426 : var426);
                            var var431: Bool;
                            var431 = var428 > var430;
                            if (var428 > var430) {
                                var206 = var185;
                                var50 = var173;
                                var51 = var205;
                                var52 = var194;
                            }
                            if (var51 < var206) {
                                var var432: Int;
                                var432 = var206;
                                var206 = var51;
                                var51 = var432;
                                var var433: Int;
                                var433 = var50;
                                var50 = var52;
                                var52 = var433;
                            }
                            var var434: Int;
                            var434 = var51 - var206;
                            var var435: Int;
                            var435 = var52 - var50;
                            var var437: Int;
                            var437 = Math.floor((var52 - var50 < 0 ? -var435 : var435));
                            var var441: Int;
                            var441 = Math.floor(var434 / 2.0);
                            var var67: Int;
                            var67 = var50;
                            var var68: Int;
                            var68 = (var50 < var52 ? 1 : -1);
                            var var442: Bool;
                            var442 = true;
                            if (var431) {
                                var var70: Int;
                                var70 = var51 + 1;
                                for (var443 in var206...var70) {
                                    var var445: LevelMap;
                                    if (otherSource._level == null) {
                                        var445 = null;
                                    } else {
                                        var445 = otherSource._level.map;
                                    }
                                    var var478: LevelMap;
                                    var var484: Array<Int>;
                                    var var485: Int;
                                    var var487: Int;
                                    var var489: Int;
                                    var var76: Bool;
                                    if (var67 >= 0 && var67 < var445.wid && var443 >= 0 && var443 < var445.hei) {
                                        var var464: Bool;
                                        if (var67 >= 0 && var67 < var445.wid && var443 >= 0 && var443 < var445.hei) {
                                            var wid4: Int;
                                            wid4 = var445.wid;
                                            var464 = var445.collisions[var67 + var443 * var445.wid] & 1 != 0;
                                        } else {
                                            var464 = true;
                                        }
                                        if (var464) {
                                            var wid10: Int;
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
                                    var var78: Bool;
                                    if (!var76) {
                                        var var532: LevelMap;
                                        if (otherSource._level == null) {
                                            var532 = null;
                                        } else {
                                            var532 = otherSource._level.map;
                                        }
                                        var var534: Int;
                                        var534 = cast(ignoreSpotType, Int);
                                        var wid11: Int;
                                        wid11 = var532.wid;
                                        var var537: Int;
                                        var537 = var67 + var443 * var532.wid;
                                        if (var537 >= var532.fastSpots.length) {
                                            var78 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var532.fastSpots;
                                            var var542: SpotFlags;
                                            var542 = var532.fastSpots[var537];
                                            if (var542 != null) {
                                                var var546: Int;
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
                                    var var552: Int;
                                    var552 = var441 - var437;
                                    var441 = var552;
                                    if (var552 < 0) {
                                        var67 += var68;
                                        var441 += var434;
                                    }
                                }
                            } else {
                                var var558: Int;
                                var558 = var51 + 1;
                                for (var559 in var206...var558) {
                                    var var561: LevelMap;
                                    if (otherSource._level == null) {
                                        var561 = null;
                                    } else {
                                        var561 = otherSource._level.map;
                                    }
                                    var var597: LevelMap;
                                    var var603: Array<Int>;
                                    var var604: Int;
                                    var var606: Int;
                                    var var608: Int;
                                    var var652: Bool;
                                    if (var559 >= 0 && var559 < var561.wid && var67 >= 0 && var67 < var561.hei) {
                                        var var583: Bool;
                                        if (var559 >= 0 && var559 < var561.wid && var67 >= 0 && var67 < var561.hei) {
                                            var wid12: Int;
                                            wid12 = var561.wid;
                                            var583 = var561.collisions[var559 + var67 * var561.wid] & 1 != 0;
                                        } else {
                                            var583 = true;
                                        }
                                        if (var583) {
                                            var wid13: Int;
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
                                    var var662: Bool;
                                    if (!var652) {
                                        var var654: LevelMap;
                                        if (otherSource._level == null) {
                                            var654 = null;
                                        } else {
                                            var654 = otherSource._level.map;
                                        }
                                        var var656: Int;
                                        var656 = cast(ignoreSpotType, Int);
                                        var wid14: Int;
                                        wid14 = var654.wid;
                                        var var659: Int;
                                        var659 = var559 + var67 * var654.wid;
                                        if (var659 >= var654.fastSpots.length) {
                                            var662 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var654.fastSpots;
                                            var var665: SpotFlags;
                                            var665 = var654.fastSpots[var659];
                                            if (var665 != null) {
                                                var var669: Int;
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
                                    var var675: Int;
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
                        var var679: Int;
                        var679 = var173;
                        var var680: Int;
                        var680 = var185;
                        var var681: Int;
                        var681 = var194;
                        var var682: Int;
                        var682 = var205;
                        var var79: ((Int, Int) -> Bool);
                        if (ignoreOneWay) {
                            var79 = otherSource.isPositionEmptyWithoutOneWay;
                        } else {
                            var79 = otherSource.isPositionEmpty;
                        }
                        if (var79(var173, var185) && var79(var194, var205)) {
                            var var686: Int;
                            var686 = var205 - var185;
                            var var687: Int;
                            var687 = var194 - var173;
                            var var689: Int;
                            var689 = (var686 < 0 ? -var686 : var686);
                            var var691: Int;
                            var691 = (var687 < 0 ? -var687 : var687);
                            var var692: Bool;
                            var692 = var689 > var691;
                            if (var689 > var691) {
                                var679 = var185;
                                var680 = var173;
                                var681 = var205;
                                var682 = var194;
                            }
                            if (var681 < var679) {
                                var var693: Int;
                                var693 = var679;
                                var679 = var681;
                                var681 = var693;
                                var var694: Int;
                                var694 = var680;
                                var680 = var682;
                                var682 = var694;
                            }
                            var var695: Int;
                            var695 = var681 - var679;
                            var var696: Int;
                            var696 = var682 - var680;
                            var var700: Int;
                            var700 = Math.floor((var682 - var680 < 0 ? -var696 : var696));
                            var var704: Int;
                            var704 = Math.floor(var695 / 2.0);
                            var var705: Int;
                            var705 = var680;
                            var var706: Int;
                            var706 = (var680 < var682 ? 1 : -1);
                            var var707: Bool;
                            var707 = true;
                            if (var692) {
                                var var710: Int;
                                var710 = var681 + 1;
                                for (var711 in var679...var710) {
                                    var var712: Bool;
                                    var712 = var79(var705, var711);
                                    if (!var712) {
                                        var707 = false;
                                        break;
                                    }
                                    var var714: Int;
                                    var714 = var704 - var700;
                                    var704 = var714;
                                    if (var714 < 0) {
                                        var705 += var706;
                                        var704 += var695;
                                    }
                                }
                            } else {
                                var var720: Int;
                                var720 = var681 + 1;
                                for (var721 in var679...var720) {
                                    var var722: Bool;
                                    var722 = var79(var721, var705);
                                    if (!var722) {
                                        var707 = false;
                                        break;
                                    }
                                    var var724: Int;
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
            var var1374: Bool;
            if (var729) {
                var owner3: Entity;
                owner3 = this.owner;
                var tE15: Entity;
                tE15 = t.e;
                var is3: Bool;
                is3 = Std.is(tE15, en.inter.Door);
                var var761: Bool;
                if (!is3 && !Std.is(tE15, en.active.EtheralDoorSocle)) {
                    var761 = false;
                } else {
                    var var741: LevelMap;
                    if (owner3._level == null) {
                        var741 = null;
                    } else {
                        var741 = owner3._level.map;
                    }
                    var cx6: Int;
                    cx6 = tE15.cx;
                    var cy6: Int;
                    cy6 = tE15.cy;
                    if (cx6 >= 0 && cx6 < var741.wid && cy6 >= 0 && cy6 < var741.hei) {
                        var wid15: Int;
                        wid15 = var741.wid;
                        var761 = var741.collisions[cx6 + cy6 * var741.wid] & 1 != 0;
                    } else {
                        var761 = true;
                    }
                }
                var var775: Bool;
                if (var761) {
                    var cx7: Int;
                    cx7 = tE15.cx;
                    var var764: Int;
                    var764 = tE15.cx - 1;
                    var cy7: Int;
                    cy7 = tE15.cy;
                    var775 = owner3.sightCheckCase(var764, tE15.cy, false, null) || owner3.sightCheckCase(tE15.cx + 1, tE15.cy, false, null);
                } else {
                    var cx8: Int;
                    cx8 = owner3.cx;
                    var cx9: Float;
                    cx9 = owner3.cx;
                    var xr3: Float;
                    xr3 = owner3.xr;
                    var var784: Int;
                    var784 = Std.int((cx9 + owner3.xr) * 24.0 / 24.0);
                    var cy8: Int;
                    cy8 = owner3.cy;
                    var cy9: Float;
                    cy9 = owner3.cy;
                    var yr3: Float;
                    yr3 = owner3.yr;
                    var var790: Float;
                    var790 = (cy9 + owner3.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner3.hei;
                    var var797: Int;
                    var797 = Std.int((var790 - owner3.hei * 0.5) / 24.0);
                    var cx10: Int;
                    cx10 = tE15.cx;
                    var cx11: Float;
                    cx11 = tE15.cx;
                    var xr4: Float;
                    xr4 = tE15.xr;
                    var var806: Int;
                    var806 = Std.int((cx11 + tE15.xr) * 24.0 / 24.0);
                    var cy10: Int;
                    cy10 = tE15.cy;
                    var cy11: Float;
                    cy11 = tE15.cy;
                    var yr4: Float;
                    yr4 = tE15.yr;
                    var var812: Float;
                    var812 = (cy11 + tE15.yr) * 24.0;
                    var hei4: Float;
                    hei4 = tE15.hei;
                    var var819: Int;
                    var819 = Std.int((var812 - tE15.hei * 0.5) / 24.0);
                    if (ignoreSpotType != null) {
                        var var820: Int;
                        var820 = var784;
                        var var821: Int;
                        var821 = var797;
                        var var822: Int;
                        var822 = var806;
                        var var823: Int;
                        var823 = var819;
                        var var825: LevelMap;
                        if (owner3._level == null) {
                            var825 = null;
                        } else {
                            var825 = owner3._level.map;
                        }
                        var var861: LevelMap;
                        var var867: Array<Int>;
                        var var868: Int;
                        var var870: Int;
                        var var872: Int;
                        var var916: Bool;
                        if (var784 >= 0 && var784 < var825.wid && var797 >= 0 && var797 < var825.hei) {
                            var var847: Bool;
                            if (var784 >= 0 && var784 < var825.wid && var797 >= 0 && var797 < var825.hei) {
                                var wid16: Int;
                                wid16 = var825.wid;
                                var847 = var825.collisions[var784 + var797 * var825.wid] & 1 != 0;
                            } else {
                                var847 = true;
                            }
                            if (var847) {
                                var wid17: Int;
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
                        var var926: Bool;
                        if (!var916) {
                            var var918: LevelMap;
                            if (owner3._level == null) {
                                var918 = null;
                            } else {
                                var918 = owner3._level.map;
                            }
                            var var920: Int;
                            var920 = cast(ignoreSpotType, Int);
                            var wid18: Int;
                            wid18 = var918.wid;
                            var var923: Int;
                            var923 = var784 + var797 * var918.wid;
                            if (var923 >= var918.fastSpots.length) {
                                var926 = false;
                            } else {
                                var fastSpots6: Array<SpotFlags>;
                                fastSpots6 = cast var918.fastSpots;
                                var var929: SpotFlags;
                                var929 = var918.fastSpots[var923];
                                if (var929 != null) {
                                    var var933: Int;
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
                        var var1053: Bool;
                        if (var926) {
                            var var939: LevelMap;
                            if (owner3._level == null) {
                                var939 = null;
                            } else {
                                var939 = owner3._level.map;
                            }
                            var var975: LevelMap;
                            var var981: Array<Int>;
                            var var982: Int;
                            var var984: Int;
                            var var986: Int;
                            var var1030: Bool;
                            if (var806 >= 0 && var806 < var939.wid && var819 >= 0 && var819 < var939.hei) {
                                var var961: Bool;
                                if (var806 >= 0 && var806 < var939.wid && var819 >= 0 && var819 < var939.hei) {
                                    var wid19: Int;
                                    wid19 = var939.wid;
                                    var961 = var939.collisions[var806 + var819 * var939.wid] & 1 != 0;
                                } else {
                                    var961 = true;
                                }
                                if (var961) {
                                    var wid20: Int;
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
                            var var1040: Bool;
                            if (!var1030) {
                                var var1032: LevelMap;
                                if (owner3._level == null) {
                                    var1032 = null;
                                } else {
                                    var1032 = owner3._level.map;
                                }
                                var var1034: Int;
                                var1034 = cast(ignoreSpotType, Int);
                                var wid21: Int;
                                wid21 = var1032.wid;
                                var var1037: Int;
                                var1037 = var806 + var819 * var1032.wid;
                                if (var1037 >= var1032.fastSpots.length) {
                                    var1040 = false;
                                } else {
                                    var fastSpots7: Array<SpotFlags>;
                                    fastSpots7 = cast var1032.fastSpots;
                                    var var1043: SpotFlags;
                                    var1043 = var1032.fastSpots[var1037];
                                    if (var1043 != null) {
                                        var var1047: Int;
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
                            var var1056: Int;
                            var1056 = var819 - var797;
                            var var1057: Int;
                            var1057 = var806 - var784;
                            var var1059: Int;
                            var1059 = (var1056 < 0 ? -var1056 : var1056);
                            var var1061: Int;
                            var1061 = (var1057 < 0 ? -var1057 : var1057);
                            var var1062: Bool;
                            var1062 = var1059 > var1061;
                            if (var1059 > var1061) {
                                var820 = var797;
                                var821 = var784;
                                var822 = var819;
                                var823 = var806;
                            }
                            if (var822 < var820) {
                                var var1063: Int;
                                var1063 = var820;
                                var820 = var822;
                                var822 = var1063;
                                var var1064: Int;
                                var1064 = var821;
                                var821 = var823;
                                var823 = var1064;
                            }
                            var var1065: Int;
                            var1065 = var822 - var820;
                            var var1066: Int;
                            var1066 = var823 - var821;
                            var var1070: Int;
                            var1070 = Math.floor((var823 - var821 < 0 ? -var1066 : var1066));
                            var var1074: Int;
                            var1074 = Math.floor(var1065 / 2.0);
                            var var1075: Int;
                            var1075 = var821;
                            var var1076: Int;
                            var1076 = (var821 < var823 ? 1 : -1);
                            var var1077: Bool;
                            var1077 = true;
                            if (var1062) {
                                var var1080: Int;
                                var1080 = var822 + 1;
                                for (var1081 in var820...var1080) {
                                    var var1083: LevelMap;
                                    if (owner3._level == null) {
                                        var1083 = null;
                                    } else {
                                        var1083 = owner3._level.map;
                                    }
                                    var var1119: LevelMap;
                                    var var1125: Array<Int>;
                                    var var1126: Int;
                                    var var1128: Int;
                                    var var1130: Int;
                                    var var1174: Bool;
                                    if (var1075 >= 0 && var1075 < var1083.wid && var1081 >= 0 && var1081 < var1083.hei) {
                                        var var1105: Bool;
                                        if (var1075 >= 0 && var1075 < var1083.wid && var1081 >= 0 && var1081 < var1083.hei) {
                                            var wid22: Int;
                                            wid22 = var1083.wid;
                                            var1105 = var1083.collisions[var1075 + var1081 * var1083.wid] & 1 != 0;
                                        } else {
                                            var1105 = true;
                                        }
                                        if (var1105) {
                                            var wid23: Int;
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
                                    var var80: Bool;
                                    if (!var1174) {
                                        var var1176: LevelMap;
                                        if (owner3._level == null) {
                                            var1176 = null;
                                        } else {
                                            var1176 = owner3._level.map;
                                        }
                                        var var1178: Int;
                                        var1178 = cast(ignoreSpotType, Int);
                                        var wid24: Int;
                                        wid24 = var1176.wid;
                                        var var1181: Int;
                                        var1181 = var1075 + var1081 * var1176.wid;
                                        if (var1181 >= var1176.fastSpots.length) {
                                            var80 = false;
                                        } else {
                                            var fastSpots8: Array<SpotFlags>;
                                            fastSpots8 = cast var1176.fastSpots;
                                            var var1186: SpotFlags;
                                            var1186 = var1176.fastSpots[var1181];
                                            if (var1186 != null) {
                                                var var1190: Int;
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
                                    var var1196: Int;
                                    var1196 = var1074 - var1070;
                                    var1074 = var1196;
                                    if (var1196 < 0) {
                                        var1075 += var1076;
                                        var1074 += var1065;
                                    }
                                }
                            } else {
                                var var1202: Int;
                                var1202 = var822 + 1;
                                for (var1203 in var820...var1202) {
                                    var var1205: LevelMap;
                                    if (owner3._level == null) {
                                        var1205 = null;
                                    } else {
                                        var1205 = owner3._level.map;
                                    }
                                    var var1241: LevelMap;
                                    var var1247: Array<Int>;
                                    var var1248: Int;
                                    var var1250: Int;
                                    var var1252: Int;
                                    var var1296: Bool;
                                    if (var1203 >= 0 && var1203 < var1205.wid && var1075 >= 0 && var1075 < var1205.hei) {
                                        var var1227: Bool;
                                        if (var1203 >= 0 && var1203 < var1205.wid && var1075 >= 0 && var1075 < var1205.hei) {
                                            var wid25: Int;
                                            wid25 = var1205.wid;
                                            var1227 = var1205.collisions[var1203 + var1075 * var1205.wid] & 1 != 0;
                                        } else {
                                            var1227 = true;
                                        }
                                        if (var1227) {
                                            var wid26: Int;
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
                                    var var1306: Bool;
                                    if (!var1296) {
                                        var var1298: LevelMap;
                                        if (owner3._level == null) {
                                            var1298 = null;
                                        } else {
                                            var1298 = owner3._level.map;
                                        }
                                        var var1300: Int;
                                        var1300 = cast(ignoreSpotType, Int);
                                        var wid27: Int;
                                        wid27 = var1298.wid;
                                        var var1303: Int;
                                        var1303 = var1203 + var1075 * var1298.wid;
                                        if (var1303 >= var1298.fastSpots.length) {
                                            var1306 = false;
                                        } else {
                                            var fastSpots9: Array<SpotFlags>;
                                            fastSpots9 = cast var1298.fastSpots;
                                            var var1309: SpotFlags;
                                            var1309 = var1298.fastSpots[var1303];
                                            if (var1309 != null) {
                                                var var1313: Int;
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
                                    var var1319: Int;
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
                        var var1323: Int;
                        var1323 = var784;
                        var var1324: Int;
                        var1324 = var797;
                        var var1325: Int;
                        var1325 = var806;
                        var var1326: Int;
                        var1326 = var819;
                        var var1327: ((Int, Int) -> Bool);
                        if (ignoreOneWay) {
                            var1327 = owner3.isPositionEmptyWithoutOneWay;
                        } else {
                            var1327 = owner3.isPositionEmpty;
                        }
                        if (var1327(var784, var797) && var1327(var806, var819)) {
                            var var1331: Int;
                            var1331 = var819 - var797;
                            var var1332: Int;
                            var1332 = var806 - var784;
                            var var1334: Int;
                            var1334 = (var1331 < 0 ? -var1331 : var1331);
                            var var1336: Int;
                            var1336 = (var1332 < 0 ? -var1332 : var1332);
                            var var1337: Bool;
                            var1337 = var1334 > var1336;
                            if (var1334 > var1336) {
                                var1323 = var797;
                                var1324 = var784;
                                var1325 = var819;
                                var1326 = var806;
                            }
                            if (var1325 < var1323) {
                                var var1338: Int;
                                var1338 = var1323;
                                var1323 = var1325;
                                var1325 = var1338;
                                var var1339: Int;
                                var1339 = var1324;
                                var1324 = var1326;
                                var1326 = var1339;
                            }
                            var var1340: Int;
                            var1340 = var1325 - var1323;
                            var var1341: Int;
                            var1341 = var1326 - var1324;
                            var var1345: Int;
                            var1345 = Math.floor((var1326 - var1324 < 0 ? -var1341 : var1341));
                            var var1349: Int;
                            var1349 = Math.floor(var1340 / 2.0);
                            var var1350: Int;
                            var1350 = var1324;
                            var var1351: Int;
                            var1351 = (var1324 < var1326 ? 1 : -1);
                            var var1352: Bool;
                            var1352 = true;
                            if (var1337) {
                                var var1355: Int;
                                var1355 = var1325 + 1;
                                for (var1356 in var1323...var1355) {
                                    var var1357: Bool;
                                    var1357 = var1327(var1350, var1356);
                                    if (!var1357) {
                                        var1352 = false;
                                        break;
                                    }
                                    var var1359: Int;
                                    var1359 = var1349 - var1345;
                                    var1349 = var1359;
                                    if (var1359 < 0) {
                                        var1350 += var1351;
                                        var1349 += var1340;
                                    }
                                }
                            } else {
                                var var1365: Int;
                                var1365 = var1325 + 1;
                                for (var1366 in var1323...var1365) {
                                    var var1367: Bool;
                                    var1367 = var1327(var1366, var1350);
                                    if (!var1367) {
                                        var1352 = false;
                                        break;
                                    }
                                    var var1369: Int;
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
        var owner2: Entity = this.owner;
        var lMap: LevelMap;
        if (owner2._level == null) {
            lMap = null;
        } else {
            lMap = owner2._level.map;
        }
        for (t in this.currents) {
            var var14: Bool;
            if (!t.out) {
                var eCx: Int;
                eCx = t.e.cx;
                var eCy: Int;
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
        for (t in this.currents) {
            var var37: Bool;
            if (!t.out) {
                if (t.e.affects[84].length <= 0) {
                    var var34: Bool;
                    if (t.e.life > 0) {
                        if (Std.is(t.e, en.Mob)) {
                            var tE: en.Mob;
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
        for (t in this.currents) {
            var owner2: Entity = this.owner;
            var tE: Entity = t.e;
            var var28: Float;
            if (tE == null) {
                var28 = 0.0;
            } else {
                var28 = Math.atan2((tE.cy + tE.yr) * 24.0 - tE.hei * 0.5 - ((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5), (tE.cx + tE.xr) * 24.0 - (owner2.cx + owner2.xr) * 24.0);
            }
            var var60: Float;
            var60 = var28;
            while (var60 < -3.141592653589793) {
                var60 += 6.283185307179586;
            }
            while (var60 > 3.141592653589793) {
                var60 -= 6.283185307179586;
            }
            var var67: Float;
            var67 = ang;
            while (var67 < -3.141592653589793) {
                var67 += 6.283185307179586;
            }
            while (var67 > 3.141592653589793) {
                var67 -= 6.283185307179586;
            }
            var var73: Float;
            var73 = var60 - var67;
            while (var73 < -3.141592653589793) {
                var73 += 6.283185307179586;
            }
            while (var73 > 3.141592653589793) {
                var73 -= 6.283185307179586;
            }
            var d: Float;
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
        for (t in this.currents) {
            if (!t.out) {
                var var12: Bool;
                if (this.owner.dir == -1) {
                    var tE: Entity;
                    tE = t.e;
                    var owner2: Entity;
                    owner2 = this.owner;
                    var12 = (tE.cx + tE.xr) * 24.0 > (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    var12 = false;
                }
                var var16: Bool;
                if (!var12) {
                    if (this.owner.dir == 1) {
                        var tE2: Entity;
                        tE2 = t.e;
                        var owner3: Entity;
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
        for (t in this.currents) {
            if (!t.out) {
                var var14: Bool;
                if (this.owner.dir == -1) {
                    var tE: Entity;
                    tE = t.e;
                    var owner2: Entity;
                    owner2 = this.owner;
                    var14 = (tE.cx + tE.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 + 24.0;
                } else {
                    var14 = false;
                }
                var var17: Bool;
                if (!var14) {
                    if (this.owner.dir == 1) {
                        var tE2: Entity;
                        tE2 = t.e;
                        var owner3: Entity;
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
