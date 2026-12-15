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
        var dist: Int;
        var var14: LevelMap;
        var var71: LevelMap;
        var cx2: Int;
        var var74: Int;
        var yr3: Float;
        var var18: LevelMap;
        var groundYr: Float;
        var var25: Bool;
        var var99: LevelMap;
        var var101: Int;
        var var102: Int;
        var var119: Int;
        var owner4: en.Hero;
        var owner5: en.Hero;
        var fx2: Fx;
        var cx3: Int;
        var cx4: Float;
        var var24: Float;
        var var140: Float;
        var cy2: Int;
        var yr2: Float;
        var owner6: en.Hero;
        var owner7: en.Hero;
        var var190: LevelMap;
        var var193: LevelMap;
        var cx5: Int;
        var var198: Int;
        var yr4: Float;
        var var218: LevelMap;
        var var251: Bool;
        var var231: LevelMap;
        var var233: Int;
        var var234: Int;
        var owner9: en.Hero;
        var owner10: en.Hero;
        var owner11: en.Hero;
        var owner2: en.Hero;
        var e: tool.Team.TeamIterator;
        var cdInst: tool.Cooldown.CdInst;
        var atk: tool.atk.AttackData;
        var dirBump: Int;
        var var378: Float;
        var var383: Int;
        var var391: Float;
        var var393: Float;
        var var397: Float;
        var var400: Int;
        var pf: Platform;
        var var408: Float;
        super.onExecute();
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                dist = 5;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner3: en.Hero = this.owner;
                if (owner3._level != null) {
                    if (owner3._level == null) {
                        var14 = null;
                    } else {
                        var14 = owner3._level.map;
                    }
                    if (var14 != null) {
                        if (owner3._level == null) {
                            var71 = null;
                        } else {
                            var71 = owner3._level.map;
                        }
                        cx2 = owner3.cx;
                        var74 = owner3.cy + 1;
                        if (cx2 < 0 || cx2 >= var71.wid || var74 < 0 || var74 >= var71.hei || var71.collisions[cx2 + var74 * var71.wid] & 1 != 0) {
                            yr3 = owner3.yr;
                            if (owner3._level == null) {
                                var18 = null;
                            } else {
                                var18 = owner3._level.map;
                            }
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
                    var119 = dist + 1;
                    for (x in 1...var119) {
                        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, false, null)) {
                            owner4 = this.owner;
                            owner5 = this.owner;
                            fx2 = this.owner._level.fx;
                            cx3 = owner4.cx;
                            cx4 = owner4.cx;
                            var24 = owner4.xr;
                            var140 = (cx4 + var24) * 24.0 + this.owner.dir * 24 * x;
                            cy2 = owner5.cy;
                            var24 = owner5.cy;
                            yr2 = owner5.yr;
                            var24 += owner5.yr;
                            var24 *= 24.0;
                            fx2.groundStones(var140, var24, null, 0.5);
                        }
                    }
                    if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, false, null)) {
                        owner6 = this.owner;
                        owner7 = this.owner;
                        this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * dist, (owner7.cy + owner7.yr) * 24.0, null, 1.0);
                    }
                }
            case 1:
                dist = 4;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner8: en.Hero = this.owner;
                if (owner8._level != null) {
                    if (owner8._level == null) {
                        var190 = null;
                    } else {
                        var190 = owner8._level.map;
                    }
                    if (var190 != null) {
                        if (owner8._level == null) {
                            var193 = null;
                        } else {
                            var193 = owner8._level.map;
                        }
                        cx5 = owner8.cx;
                        var198 = owner8.cy + 1;
                        if (cx5 < 0 || cx5 >= var193.wid || var198 < 0 || var198 >= var193.hei || var193.collisions[cx5 + var198 * var193.wid] & 1 != 0) {
                            yr4 = owner8.yr;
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
                    owner9 = this.owner;
                    owner10 = this.owner;
                    this.owner._level.fx.groundStones((owner9.cx + owner9.xr) * 24.0 + this.owner.dir * 24 * dist, (owner10.cy + owner10.yr) * 24.0, null, 1.33);
                    owner11 = this.owner;
                    owner2 = this.owner;
                    this.owner._level.fx.landDirt((owner11.cx + owner11.xr) * 24.0 + this.owner.dir * 24 * dist, (owner2.cy + owner2.yr) * 24.0);
                }
        }
        var anyHit: Bool = false;
        var owner12: en.Hero = this.owner;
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
                var var332: Float = Math.ffloor(cast(this.itemInf.props.duration2, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1300234240);
                if (get2 == null || !(var332 < get2.frames) || !false) {
                    if (var332 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var332;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1300234240, var332);
                            ownerCd.fastCheck.set(1300234240, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.setTag(2, this.owner.cd.fastCheck.exists(1298137088));
            tool.atk.AttackUtils.hit(atk, e1);
            if (atk.isSuccess()) {
                if (super.get_cycle() == 0) {
                    e1.bump(0.2 * this.owner.dir, -cast(this.itemInf.props.height, Float), null);
                } else {
                    if (super.get_cycle() == 1) {
                        dirBump = (this.owner.cx + 4 * this.owner.dir < e1.cx ? 1 : -1);
                        var378 = 0.1 * dirBump;
                        if (e1.life > 0 && !e1.destroyed) {
                            var383 = (var378 > 0.0 ? 1 : -1);
                            var391 = 0.5 + (e1.dx + e1.bdx + (var378 < 0.0 ? -var378 : var378)) * 5.0;
                            if (e1.get_pf() == null) {
                                var393 = 0.0;
                            } else {
                                var397 = e1.cx + e1.xr;
                                if (var383 == -1) {
                                    var400 = e1.get_pf().left;
                                } else {
                                    pf = e1.get_pf();
                                    var400 = pf.left + pf.wid - 1 + 1;
                                }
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
        var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1298137088);
        if (get3 != null) {
            ownerCd2.cdList.remove(get3);
            get3.frames = 0.0;
            ownerCd2.fastCheck.remove(get3.k);
        }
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
