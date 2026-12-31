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
        var nextMax: Int = max + 1;
        for (x in min...nextMax) {
            var owner2: en.Hero;
            owner2 = this.owner;
            var flag: Bool;
            if (owner2._level != null) {
                var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var cx2: Int;
                    cx2 = owner2.cx;
                    var belowOwnerCy: Int;
                    belowOwnerCy = owner2.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowOwnerCy)) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            if (owner2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner2._level.map;
                            }
                            cx = owner2.cx;
                            cy = owner2.cy;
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
            if (flag && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, (null : Null<Int>))) {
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
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (!super.canHit(e, null) && !super.canHitBis(e)) {
                continue;
            }
            anyHit = true;
            if (Std.is(e, en.Mob)) {
                var ownerCd: tool.Cooldown = this.owner.cd;
                ownerCd.setF("tickScytheHitRight", cast(this.itemInf.props.duration2, Float) * this.owner.cd.baseFps, false);
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.setTag(2, this.owner.cd.has("tickScytheHitLeft"));
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var value: Float = 0.3 * this.owner.dir;
                if (e.life > 0 && !e.destroyed) {
                    var n3: Int;
                    n3 = (value > 0.0 ? 1 : -1);
                    var value2: Float;
                    value2 = 0.5 + (e.dx + e.bdx + (value < 0.0 ? -value : value)) * 5.0;
                    var absDiff: Float;
                    if (e.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var eCellX: Float;
                        eCellX = e.cx + e.xr;
                        var left: Int;
                        if (n3 == -1) {
                            left = e.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = e.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = eCellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value2 < absDiff) {
                        e.bump(value, 0.0, true);
                    }
                }
                if (Std.is(e, en.Mob) && e.life <= 0) {
                    super.deathWave(e, atk.finalDmg);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.unset("tickScytheHitLeft");
        return anyHit;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.has("tickScytheHitLeft")) {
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
