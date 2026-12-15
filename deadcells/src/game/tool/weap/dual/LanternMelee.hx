// This file has been completely decompiled.
package tool.weap.dual;

import level.LevelMap;
import level.Platform;
class LanternMelee extends tool.Cooldown.Weapon {
    public var markedEnemies: Array<Entity>;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.markedEnemies = ([] : Array<Entity>);
    }

    public override function onExecute(): Bool {
        var var9: Float;
        var var62: Float;
        var var66: Float;
        var var68: Int;
        var pf: Platform;
        var var75: Float;
        var var21: LevelMap;
        var var86: LevelMap;
        var cx2: Int;
        var var91: Int;
        var yr2: Float;
        var var22: LevelMap;
        var var28: Bool;
        var var119: LevelMap;
        var var121: Int;
        var var122: Int;
        var owner4: en.Hero;
        var owner5: en.Hero;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        this.owner._level.viewport.shakeS(0.3, 0.7, 0.3);
        var owner2: en.Hero = this.owner;
        var var50: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var54: Int = (var50 > 0.0 ? 1 : -1);
            var9 = 0.5 + (owner2.dx + owner2.bdx + (var50 < 0.0 ? -var50 : var50)) * 5.0;
            if (owner2.get_pf() == null) {
                var62 = 0.0;
            } else {
                var66 = owner2.cx + owner2.xr;
                if (var54 == -1) {
                    var68 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var68 = pf.left + pf.wid - 1 + 1;
                }
                var75 = var66 - var68;
                var62 = (var75 < 0.0 ? -var75 : var75);
            }
            if (var9 < var62) {
                owner2.bump(var50, 0.0, true);
            }
        }
        if (super.get_cycle() == 2) {
            var owner3: en.Hero = this.owner;
            if (owner3._level != null) {
                if (owner3._level == null) {
                    var21 = null;
                } else {
                    var21 = owner3._level.map;
                }
                if (var21 != null) {
                    if (owner3._level == null) {
                        var86 = null;
                    } else {
                        var86 = owner3._level.map;
                    }
                    cx2 = owner3.cx;
                    var91 = owner3.cy + 1;
                    if (cx2 < 0 || cx2 >= var86.wid || var91 < 0 || var91 >= var86.hei || var86.collisions[cx2 + var91 * var86.wid] & 1 != 0) {
                        yr2 = owner3.yr;
                        if (owner3._level == null) {
                            var22 = null;
                        } else {
                            var22 = owner3._level.map;
                        }
                        var9 = var22.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                        if (yr2 >= var9 && owner3.dy == 0.0) {
                            var28 = true;
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var119 = null;
                                } else {
                                    var119 = owner3._level.map;
                                }
                                var121 = owner3.cx;
                                var122 = owner3.cy;
                                var28 = var121 >= 0 && var121 < var119.wid && var122 >= 0 && var122 < var119.hei && var119.collisions[var121 + var122 * var119.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var119 = null;
                            } else {
                                var119 = owner3._level.map;
                            }
                            var121 = owner3.cx;
                            var122 = owner3.cy;
                            var28 = var121 >= 0 && var121 < var119.wid && var122 >= 0 && var122 < var119.hei && var119.collisions[var121 + var122 * var119.wid] & 512 != 0;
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
                owner4 = this.owner;
                owner5 = this.owner;
                this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 3, (owner5.cy + owner5.yr) * 24.0, null, 0.7);
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var var174: tool.Team = owner6._team;
            e = var174.opponentsIterator.reset(var174);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                anyHit = true;
                this.hitFromWeapon(e1);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var eCd: tool.Cooldown;
        var var41: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var28: en.Mob;
        var var34: Bool;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (Std.is(e, en.Mob)) {
            if (e.life > 0 && !e.destroyed) {
                eCd = e.cd;
                var41 = Math.ffloor(cast(this.itemInf.props.duration, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(1440743424);
                if (get2 == null || !(var41 < get2.frames) || !false) {
                    if (var41 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var41;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1440743424, var41);
                            eCd.fastCheck.set(1440743424, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
                this.markedEnemies.push(e);
            } else {
                this.markedEnemies.remove(e);
                this.gainSoul(e);
            }
        }
        if (super.isLastCycle()) {
            var f: Float = e.getDiminishingFactor(33, 5, 20, null);
            e.bump(0.2 * this.owner.dir * f, 0.0, null);
            if (Std.is(e, en.Mob)) {
                var28 = (cast e : en.Mob);
                if (var28._infos == null) {
                    var28._infos = Data.mob.byId.get(var28.type);
                }
                var34 = var28._infos.genTags & 1 << 2 != 0;
            } else {
                var34 = false;
            }
            if (var34) {
                this.gainSoul(e);
            }
        }
    }

    public function gainSoul(e: Entity): Void {
        var lanternRanged: tool.Cooldown.Weapon = this.owner.weaponsManager.findInMain(tool.weap.dual.LanternRanged);
        if (lanternRanged != null) {
            (cast lanternRanged : tool.weap.dual.LanternRanged).gainSoul(e);
        }
    }

    public override function fixedUpdate(): Void {
        var e: Entity;
        super.fixedUpdate();
        var i: Int = 0;
        while (i < this.markedEnemies.length) {
            e = this.markedEnemies[i];
            if (e.life > 0 && !e.destroyed) {
                if (!e.cd.fastCheck.exists(1440743424)) {
                    this.markedEnemies.remove(e);
                } else {
                    i++;
                }
            } else {
                this.gainSoul(e);
                this.markedEnemies.remove(e);
            }
        }
    }
}
