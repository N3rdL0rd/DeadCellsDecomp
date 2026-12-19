// This file has been completely decompiled.
package tool.weap.dual;

import level.LevelMap;
import level.Platform;
class TickScytheLeft extends tool.weap.dual.TickScythe {
    public var areaBis: Array<tool.Area>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.areaBis = ([] : Array<tool.Area>);
        super(o, i);
        var a1: tool.Area = new tool.Area(240.0, 84.0);
        a1.setRelativePos(this.owner, 0.0, -72.0);
        var a2: tool.Area = new tool.Area(72.0, cast 48);
        a2.setRelativePos(this.owner, 132.0, 48.0);
        this.areaBis = [a1, a2];
    }

    public override function get_otherAreas(): Array<tool.Area> {
        if (super.get_cycle() == 1) {
            return this.areaBis;
        }
        return ([] : Array<tool.Area>);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var cycle: Int = super.get_cycle();
        var dist: Int;
        var var25: Bool;
        var var24: Float;
        var var251: Bool;
        switch (cycle) {
            case 0:
                dist = 5;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner3: en.Hero = this.owner;
                if (owner3._level != null) {
                    var var14: LevelMap;
                    if (owner3._level == null) {
                        var14 = null;
                    } else {
                        var14 = owner3._level.map;
                    }
                    if (var14 != null) {
                        var var71: LevelMap;
                        if (owner3._level == null) {
                            var71 = null;
                        } else {
                            var71 = owner3._level.map;
                        }
                        var cx2: Int;
                        cx2 = owner3.cx;
                        var var74: Int;
                        var74 = owner3.cy + 1;
                        var var99: LevelMap;
                        var var101: Int;
                        var var102: Int;
                        if (cx2 < 0 || cx2 >= var71.wid || var74 < 0 || var74 >= var71.hei || var71.collisions[cx2 + var74 * var71.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = owner3.yr;
                            var var18: LevelMap;
                            if (owner3._level == null) {
                                var18 = null;
                            } else {
                                var18 = owner3._level.map;
                            }
                            var groundYr: Float;
                            groundYr = var18.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                            if (yr3 >= groundYr && owner3.dy == 0.0) {
                                var25 = true;
                            } else {
                                if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                    if (owner3._level == null) {
                                        var99 = null;
                                    } else {
                                        var99 = owner3._level.map;
                                    }
                                    var101 = owner3.cx;
                                    var102 = owner3.cy;
                                    var25 = var101 >= 0 && var101 < var99.wid && var102 >= 0 && var102 < var99.hei && var99.collisions[var101 + var102 * var99.wid] & 512 != 0;
                                } else {
                                    var25 = false;
                                }
                            }
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var99 = null;
                                } else {
                                    var99 = owner3._level.map;
                                }
                                var101 = owner3.cx;
                                var102 = owner3.cy;
                                var25 = var101 >= 0 && var101 < var99.wid && var102 >= 0 && var102 < var99.hei && var99.collisions[var101 + var102 * var99.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
                if (var25) {
                    var var119: Int;
                    var119 = dist + 1;
                    for (x in 1...var119) {
                        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, false, null)) {
                            var owner4: en.Hero;
                            owner4 = this.owner;
                            var owner5: en.Hero;
                            owner5 = this.owner;
                            var fx2: Fx;
                            fx2 = this.owner._level.fx;
                            var cx3: Int;
                            cx3 = owner4.cx;
                            var cx4: Float;
                            cx4 = owner4.cx;
                            var24 = owner4.xr;
                            var var140: Float;
                            var140 = (cx4 + var24) * 24.0 + this.owner.dir * 24 * x;
                            var cy2: Int;
                            cy2 = owner5.cy;
                            var24 = owner5.cy;
                            var yr2: Float;
                            yr2 = owner5.yr;
                            var24 += owner5.yr;
                            var24 *= 24.0;
                            fx2.groundStones(var140, var24, null, 0.5);
                        }
                    }
                    if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, false, null)) {
                        var owner6: en.Hero;
                        owner6 = this.owner;
                        var owner7: en.Hero;
                        owner7 = this.owner;
                        this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * dist, (owner7.cy + owner7.yr) * 24.0, null, 1.0);
                    }
                }
            case 1:
                dist = 4;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner8: en.Hero = this.owner;
                if (owner8._level != null) {
                    var var190: LevelMap;
                    if (owner8._level == null) {
                        var190 = null;
                    } else {
                        var190 = owner8._level.map;
                    }
                    if (var190 != null) {
                        var var193: LevelMap;
                        if (owner8._level == null) {
                            var193 = null;
                        } else {
                            var193 = owner8._level.map;
                        }
                        var cx5: Int;
                        cx5 = owner8.cx;
                        var var198: Int;
                        var198 = owner8.cy + 1;
                        var var231: LevelMap;
                        var var233: Int;
                        var var234: Int;
                        if (cx5 < 0 || cx5 >= var193.wid || var198 < 0 || var198 >= var193.hei || var193.collisions[cx5 + var198 * var193.wid] & 1 != 0) {
                            var yr4: Float;
                            yr4 = owner8.yr;
                            var var218: LevelMap;
                            if (owner8._level == null) {
                                var218 = null;
                            } else {
                                var218 = owner8._level.map;
                            }
                            var24 = var218.getGroundYr(owner8.cx, owner8.cy, owner8.xr, owner8.yr);
                            if (yr4 >= var24 && owner8.dy == 0.0) {
                                var251 = true;
                            } else {
                                if (!owner8.ignoreSlopes && Math.abs(owner8.dy) < 0.1) {
                                    if (owner8._level == null) {
                                        var231 = null;
                                    } else {
                                        var231 = owner8._level.map;
                                    }
                                    var233 = owner8.cx;
                                    var234 = owner8.cy;
                                    var251 = var233 >= 0 && var233 < var231.wid && var234 >= 0 && var234 < var231.hei && var231.collisions[var233 + var234 * var231.wid] & 512 != 0;
                                } else {
                                    var251 = false;
                                }
                            }
                        } else {
                            if (!owner8.ignoreSlopes && Math.abs(owner8.dy) < 0.1) {
                                if (owner8._level == null) {
                                    var231 = null;
                                } else {
                                    var231 = owner8._level.map;
                                }
                                var233 = owner8.cx;
                                var234 = owner8.cy;
                                var251 = var233 >= 0 && var233 < var231.wid && var234 >= 0 && var234 < var231.hei && var231.collisions[var233 + var234 * var231.wid] & 512 != 0;
                            } else {
                                var251 = false;
                            }
                        }
                    } else {
                        var251 = false;
                    }
                } else {
                    var251 = false;
                }
                if (var251 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, false, null)) {
                    var owner9: en.Hero;
                    owner9 = this.owner;
                    var owner10: en.Hero;
                    owner10 = this.owner;
                    this.owner._level.fx.groundStones((owner9.cx + owner9.xr) * 24.0 + this.owner.dir * 24 * dist, (owner10.cy + owner10.yr) * 24.0, null, 1.33);
                    var owner11: en.Hero;
                    owner11 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    this.owner._level.fx.landDirt((owner11.cx + owner11.xr) * 24.0 + this.owner.dir * 24 * dist, (owner2.cy + owner2.yr) * 24.0);
                }
        }
        var anyHit: Bool = false;
        var owner12: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner12._team == null) {
            e = null;
        } else {
            var var314: tool.Team = owner12._team;
            e = var314.opponentsIterator.reset(var314);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!super.canHit(e1, null) && !super.canHitBis(e1)) {
                continue;
            }
            anyHit = true;
            if (Std.is(e1, en.Mob)) {
                var ownerCd: tool.Cooldown = this.owner.cd;
                ownerCd._setF(1300234240, cast(this.itemInf.props.duration2, Float) * this.owner.cd.baseFps, false);
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.setTag(2, this.owner.cd.fastCheck.exists(1298137088));
            tool.atk.AttackUtils.hit(atk, e1);
            if (atk.isSuccess()) {
                if (super.get_cycle() == 0) {
                    e1.bump(0.2 * this.owner.dir, -cast(this.itemInf.props.height, Float), null);
                } else {
                    if (super.get_cycle() == 1) {
                        var dirBump: Int;
                        dirBump = (this.owner.cx + 4 * this.owner.dir < e1.cx ? 1 : -1);
                        var var378: Float;
                        var378 = 0.1 * dirBump;
                        if (e1.life > 0 && !e1.destroyed) {
                            var var383: Int;
                            var383 = (var378 > 0.0 ? 1 : -1);
                            var var391: Float;
                            var391 = 0.5 + (e1.dx + e1.bdx + (var378 < 0.0 ? -var378 : var378)) * 5.0;
                            var var393: Float;
                            if (e1.get_pf() == null) {
                                var393 = 0.0;
                            } else {
                                var var397: Float;
                                var397 = e1.cx + e1.xr;
                                var var400: Int;
                                if (var383 == -1) {
                                    var400 = e1.get_pf().left;
                                } else {
                                    var pf: Platform;
                                    pf = e1.get_pf();
                                    var400 = pf.left + pf.wid - 1 + 1;
                                }
                                var var408: Float;
                                var408 = var397 - var400;
                                var393 = (var408 < 0.0 ? -var408 : var408);
                            }
                            if (var391 < var393) {
                                e1.bump(var378, 0.0, true);
                            }
                        }
                    }
                }
                if (e1.life <= 0) {
                    super.deathWave(e1, atk.finalDmg);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2._unsetK(1298137088);
        return anyHit;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.fastCheck.exists(1298137088)) {
            if (!this.critFeedback) {
                super.setCritFeedback(cast 99999);
            }
        } else {
            if (this.critFeedback) {
                super.stopCritFeedback();
            }
        }
    }
}
