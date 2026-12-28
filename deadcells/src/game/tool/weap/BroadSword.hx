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
        {
            var owner2: en.Hero = this.owner;
            var var50: Float = 0.1 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var55: Int = (var50 > 0.0 ? 1 : -1);
                var var10: Float = 0.5 + (owner2.dx + owner2.bdx + (var50 < 0.0 ? -var50 : var50)) * 5.0;
                var var60: Float;
                if (owner2.get_pf() == null) {
                    var60 = 0.0;
                } else {
                    var var13: Float = owner2.cx + owner2.xr;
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
                    (cast owner2 : Entity).bump(var50, 0.0, true);
                }
            }
        }
        if (super.get_cycle() == 1) {
            var owner3: en.Hero = this.owner;
            var var28: Bool;
            if (owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null) {
                var groundMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var groundX: Int = owner3.cx;
                var groundY: Int = owner3.cy + 1;
                if (!(groundMap2.hasColl(groundX, groundY) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0)) {
                    if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                        var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var slopeX: Int = owner3.cx;
                        var slopeY: Int = owner3.cy;
                        var28 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = true;
                }
            } else {
                var28 = false;
            }
            if (var28 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3, this.owner.cy, (null : Null<Int>))) {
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
            if (owner6._level != null && (owner6._level == null ? null : owner6._level.map) != null) {
                var groundMap: LevelMap = (owner6._level == null ? null : owner6._level.map);
                var groundX: Int = owner6.cx;
                var groundY: Int = owner6.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && owner6.yr >= (owner6._level == null ? null : owner6._level.map).getGroundYr(owner6.cx, owner6.cy, owner6.xr, owner6.yr) && owner6.dy == 0.0)) {
                    if (!owner6.ignoreSlopes && Math.abs(owner6.dy) < 0.1) {
                        var slopeMap: LevelMap = (owner6._level == null ? null : owner6._level.map);
                        var slopeX: Int = owner6.cx;
                        var slopeY: Int = owner6.cy;
                        var228 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var228 = false;
                    }
                } else {
                    var228 = true;
                }
            } else {
                var228 = false;
            }
            if (var228 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 4, this.owner.cy, (null : Null<Int>))) {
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
