// This file has been completely decompiled.
package tool.weap.dual;

import level.LevelMap;
import level.Platform;
class TickScytheRight extends tool.weap.dual.TickScythe {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 3);
        this.owner._level.viewport.shakeS(0.7, 0.9, 0.4);
        var min: Int = 0;
        var max: Int = 0;
        if (super.get_cycle() == 0) {
            min = -3;
            max = 1;
        } else {
            if (super.get_cycle() == 1) {
                min = 2;
                max = 5;
            }
        }
        var var72: Int = max + 1;
        for (x in min...var72) {
            var owner2: en.Hero;
            owner2 = this.owner;
            var var28: Bool;
            if (owner2._level != null) {
                var var17: LevelMap;
                if (owner2._level == null) {
                    var17 = null;
                } else {
                    var17 = owner2._level.map;
                }
                if (var17 != null) {
                    var var78: LevelMap;
                    if (owner2._level == null) {
                        var78 = null;
                    } else {
                        var78 = owner2._level.map;
                    }
                    var cx2: Int;
                    cx2 = owner2.cx;
                    var var80: Int;
                    var80 = owner2.cy + 1;
                    var var106: LevelMap;
                    var var108: Int;
                    var var109: Int;
                    if (cx2 < 0 || cx2 >= var78.wid || var80 < 0 || var80 >= var78.hei || var78.collisions[cx2 + var80 * var78.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var21: LevelMap;
                        if (owner2._level == null) {
                            var21 = null;
                        } else {
                            var21 = owner2._level.map;
                        }
                        var var10: Float;
                        var10 = owner2.xr;
                        var10 = var21.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                        if (yr2 >= var10 && owner2.dy == 0.0) {
                            var28 = true;
                        } else {
                            if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var106 = null;
                                } else {
                                    var106 = owner2._level.map;
                                }
                                var108 = owner2.cx;
                                var109 = owner2.cy;
                                var28 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            if (owner2._level == null) {
                                var106 = null;
                            } else {
                                var106 = owner2._level.map;
                            }
                            var108 = owner2.cx;
                            var109 = owner2.cy;
                            var28 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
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
            if (var28 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, false, null)) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner4: en.Hero;
                owner4 = this.owner;
                this.owner._level.fx.groundStones((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * x, (owner4.cy + owner4.yr) * 24.0, null, 0.5);
            }
        }
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var var157: tool.Team = owner5._team;
            e = var157.opponentsIterator.reset(var157);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!super.canHit(e1, null) && !super.canHitBis(e1)) {
                continue;
            }
            anyHit = true;
            if (Std.is(e1, en.Mob)) {
                var ownerCd: tool.Cooldown = this.owner.cd;
                ownerCd._setF(1298137088, cast(this.itemInf.props.duration2, Float) * this.owner.cd.baseFps, false);
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.setTag(2, this.owner.cd.fastCheck.exists(1300234240));
            tool.atk.AttackUtils.hit(atk, e1);
            if (atk.isSuccess()) {
                var var201: Float = 0.3 * this.owner.dir;
                if (e1.life > 0 && !e1.destroyed) {
                    var var206: Int;
                    var206 = (var201 > 0.0 ? 1 : -1);
                    var var214: Float;
                    var214 = 0.5 + (e1.dx + e1.bdx + (var201 < 0.0 ? -var201 : var201)) * 5.0;
                    var var216: Float;
                    if (e1.get_pf() == null) {
                        var216 = 0.0;
                    } else {
                        var var220: Float;
                        var220 = e1.cx + e1.xr;
                        var var223: Int;
                        if (var206 == -1) {
                            var223 = e1.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = e1.get_pf();
                            var223 = pf.left + pf.wid - 1 + 1;
                        }
                        var var231: Float;
                        var231 = var220 - var223;
                        var216 = (var231 < 0.0 ? -var231 : var231);
                    }
                    if (var214 < var216) {
                        e1.bump(var201, 0.0, true);
                    }
                }
                if (Std.is(e1, en.Mob) && e1.life <= 0) {
                    super.deathWave(e1, atk.finalDmg);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2._unsetK(1300234240);
        return anyHit;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.fastCheck.exists(1300234240)) {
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
