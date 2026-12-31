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
        var flag: Bool;
        var xr: Float;
        var flag2: Bool;
        switch (cycle) {
            case 0:
                dist = 5;
                this.owner._level.viewport.bumpAng(Math.PI / 2.0, cast 4);
                var owner3: en.Hero = this.owner;
                flag = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag) {
                    var n: Int;
                    n = dist + 1;
                    for (x in 1...n) {
                        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * x, this.owner.cy, (null : Null<Int>))) {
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
                            xr = owner4.xr;
                            var value: Float;
                            value = (cx4 + xr) * 24.0 + this.owner.dir * 24 * x;
                            var cy2: Int;
                            cy2 = owner5.cy;
                            xr = owner5.cy;
                            var yr2: Float;
                            yr2 = owner5.yr;
                            xr += owner5.yr;
                            xr *= 24.0;
                            fx2.groundStones(value, xr, null, 0.5);
                        }
                    }
                    if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, (null : Null<Int>))) {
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
                flag2 = owner8._level != null && (owner8._level == null ? null : owner8._level.map) != null && ((owner8._level == null ? null : owner8._level.map).hasColl(owner8.cx, owner8.cy + 1) && owner8.yr >= (owner8._level == null ? null : owner8._level.map).getGroundYr(owner8.cx, owner8.cy, owner8.xr, owner8.yr) && owner8.dy == 0.0 || !owner8.ignoreSlopes && Math.abs(owner8.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner8._level == null ? null : owner8._level.map); var slopeX: Int = owner8.cx; var slopeY: Int = owner8.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag2 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dist, this.owner.cy, (null : Null<Int>))) {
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
            var team: tool.Team = owner12._team;
            e = team.opponentsIterator.reset(team);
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
                        var value2: Float;
                        value2 = 0.1 * dirBump;
                        if (e1.life > 0 && !e1.destroyed) {
                            var n2: Int;
                            n2 = (value2 > 0.0 ? 1 : -1);
                            var value3: Float;
                            value3 = 0.5 + (e1.dx + e1.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                            var value4: Float;
                            if (e1.get_pf() == null) {
                                value4 = 0.0;
                            } else {
                                var value5: Float;
                                value5 = e1.cx + e1.xr;
                                var left: Int;
                                if (n2 == -1) {
                                    left = e1.get_pf().left;
                                } else {
                                    var pf: Platform;
                                    pf = e1.get_pf();
                                    left = pf.left + pf.wid - 1 + 1;
                                }
                                var value6: Float;
                                value6 = value5 - left;
                                value4 = (value6 < 0.0 ? -value6 : value6);
                            }
                            if (value3 < value4) {
                                e1.bump(value2, 0.0, true);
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
