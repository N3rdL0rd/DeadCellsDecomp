// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class BroadSword extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var owner2: en.Hero = this.owner;
        var var50: Float = 0.1 * this.owner.dir;
        var var10: Float;
        var var13: Float;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var55: Int = (var50 > 0.0 ? 1 : -1);
            var10 = 0.5 + (owner2.dx + owner2.bdx + (var50 < 0.0 ? -var50 : var50)) * 5.0;
            var var60: Float;
            if (owner2.get_pf() == null) {
                var60 = 0.0;
            } else {
                var13 = owner2.cx + owner2.xr;
                var var64: Int;
                if (var55 == -1) {
                    var64 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var64 = pf.left + pf.wid - 1 + 1;
                }
                var var71: Float;
                var71 = var13 - var64;
                var60 = (var71 < 0.0 ? -var71 : var71);
            }
            if (var10 < var60) {
                owner2.bump(var50, 0.0, true);
            }
        }
        if (super.get_cycle() == 1) {
            var owner3: en.Hero = this.owner;
            var var28: Bool;
            if (owner3._level != null) {
                var var21: LevelMap;
                if (owner3._level == null) {
                    var21 = null;
                } else {
                    var21 = owner3._level.map;
                }
                if (var21 != null) {
                    var var82: LevelMap;
                    if (owner3._level == null) {
                        var82 = null;
                    } else {
                        var82 = owner3._level.map;
                    }
                    var cx2: Int;
                    cx2 = owner3.cx;
                    var var87: Int;
                    var87 = owner3.cy + 1;
                    var var113: LevelMap;
                    var var115: Int;
                    var var116: Int;
                    if (cx2 < 0 || cx2 >= var82.wid || var87 < 0 || var87 >= var82.hei || var82.collisions[cx2 + var87 * var82.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = owner3.yr;
                        var var22: LevelMap;
                        if (owner3._level == null) {
                            var22 = null;
                        } else {
                            var22 = owner3._level.map;
                        }
                        var10 = var22.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                        if (yr2 >= var10 && owner3.dy == 0.0) {
                            var28 = true;
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var113 = null;
                                } else {
                                    var113 = owner3._level.map;
                                }
                                var115 = owner3.cx;
                                var116 = owner3.cy;
                                var28 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var113 = null;
                            } else {
                                var113 = owner3._level.map;
                            }
                            var115 = owner3.cx;
                            var116 = owner3.cy;
                            var28 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                        } else {
                            var28 = false;
                        }
                    }
                } else {
                    var28 = false;
                }
            } else {
                var28 = false;
            }
            if (var28 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3, this.owner.cy, false, null)) {
                var owner4: en.Hero;
                owner4 = this.owner;
                var owner5: en.Hero;
                owner5 = this.owner;
                this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 3, (owner5.cy + owner5.yr) * 24.0, null, 0.5);
            }
        }
        if (super.get_cycle() == 2) {
            var owner6: en.Hero = this.owner;
            var var228: Bool;
            if (owner6._level != null) {
                var var166: LevelMap;
                if (owner6._level == null) {
                    var166 = null;
                } else {
                    var166 = owner6._level.map;
                }
                if (var166 != null) {
                    var var169: LevelMap;
                    if (owner6._level == null) {
                        var169 = null;
                    } else {
                        var169 = owner6._level.map;
                    }
                    var cx3: Int;
                    cx3 = owner6.cx;
                    var var174: Int;
                    var174 = owner6.cy + 1;
                    var var208: LevelMap;
                    var var210: Int;
                    var var211: Int;
                    if (cx3 < 0 || cx3 >= var169.wid || var174 < 0 || var174 >= var169.hei || var169.collisions[cx3 + var174 * var169.wid] & 1 != 0) {
                        var yr3: Float;
                        yr3 = owner6.yr;
                        var var194: LevelMap;
                        if (owner6._level == null) {
                            var194 = null;
                        } else {
                            var194 = owner6._level.map;
                        }
                        var13 = var194.getGroundYr(owner6.cx, owner6.cy, owner6.xr, owner6.yr);
                        if (yr3 >= var13 && owner6.dy == 0.0) {
                            var228 = true;
                        } else {
                            if (!owner6.ignoreSlopes && Math.abs(owner6.dy) < 0.1) {
                                if (owner6._level == null) {
                                    var208 = null;
                                } else {
                                    var208 = owner6._level.map;
                                }
                                var210 = owner6.cx;
                                var211 = owner6.cy;
                                var228 = var210 >= 0 && var210 < var208.wid && var211 >= 0 && var211 < var208.hei && var208.collisions[var210 + var211 * var208.wid] & 512 != 0;
                            } else {
                                var228 = false;
                            }
                        }
                    } else {
                        if (!owner6.ignoreSlopes && Math.abs(owner6.dy) < 0.1) {
                            if (owner6._level == null) {
                                var208 = null;
                            } else {
                                var208 = owner6._level.map;
                            }
                            var210 = owner6.cx;
                            var211 = owner6.cy;
                            var228 = var210 >= 0 && var210 < var208.wid && var211 >= 0 && var211 < var208.hei && var208.collisions[var210 + var211 * var208.wid] & 512 != 0;
                        } else {
                            var228 = false;
                        }
                    }
                } else {
                    var228 = false;
                }
            } else {
                var228 = false;
            }
            if (var228 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 4, this.owner.cy, false, null)) {
                var owner7: en.Hero;
                owner7 = this.owner;
                var owner8: en.Hero;
                owner8 = this.owner;
                this.owner._level.fx.groundStones((owner7.cx + owner7.xr) * 24.0 + this.owner.dir * 24 * 4, (owner8.cy + owner8.yr) * 24.0, null, 1.33);
            }
        }
        var anyHit: Bool = false;
        var owner9: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner9._team == null) {
            e = null;
        } else {
            var var271: tool.Team = owner9._team;
            e = var271.opponentsIterator.reset(var271);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function incrementCycle(): Void {
        super.incrementCycle();
        if (this._cycle > 0) {
            super.setCritFeedback(cast 99999);
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (super.isLastCycle()) {
            var f: Float = e.getDiminishingFactor(33, 5, 20, null);
            e.bump(0.2 * this.owner.dir * f, 0.0, null);
        }
    }
}
