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
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        this.owner._level.viewport.shakeS(0.3, 0.7, 0.3);
        {
            var owner2: en.Hero = this.owner;
            var value: Float = 0.1 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int = (value > 0.0 ? 1 : -1);
                var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        if (super.get_cycle() == 2) {
            var owner3: en.Hero = this.owner;
            var flag: Bool;
            if (owner3._level != null) {
                var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var cx2: Int;
                    cx2 = owner3.cx;
                    var belowOwnerCy: Int;
                    belowOwnerCy = owner3.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowOwnerCy)) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner3._level.map;
                            }
                            cx = owner3.cx;
                            cy = owner3.cy;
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
            if (flag && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3, this.owner.cy, (null : Null<Int>))) {
                var owner4: en.Hero;
                owner4 = this.owner;
                var owner5: en.Hero;
                owner5 = this.owner;
                this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 3, (owner5.cy + owner5.yr) * 24.0, null, 0.7);
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                anyHit = true;
                this.hitFromWeapon(e2);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var eCd: tool.Cooldown;
        var mob: en.Mob;
        var flag: Bool;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (Std.is(e, en.Mob)) {
            if (e.life > 0 && !e.destroyed) {
                eCd = e.cd;
                eCd.setF("lanternHitMarked", cast(this.itemInf.props.duration, Float) * e.cd.baseFps, false);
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
                mob = (cast e : en.Mob);
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = mob._infos.genTags & 1 << 2 != 0;
            } else {
                flag = false;
            }
            if (flag) {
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
        super.fixedUpdate();
        var i: Int = 0;
        while (i < this.markedEnemies.length) {
            var e: Entity;
            e = this.markedEnemies[i];
            if (e.life > 0 && !e.destroyed) {
                if (!e.cd.has("lanternHitMarked")) {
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
