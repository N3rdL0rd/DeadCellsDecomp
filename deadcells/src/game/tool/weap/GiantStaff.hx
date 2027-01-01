// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class GiantStaff extends tool.Weapon {
    public var shouldCrit: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.shouldCrit = false;
        super(o, i);
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
    }

    public override function set_cycle(v: Int): Int {
        var newCycle: Int = super.set_cycle(v);
        if (newCycle == 0) {
            this.shouldCrit = false;
            super.stopCritFeedback();
        }
        return newCycle;
    }

    public override function initSkill(idx: Int, chainInf: Data.Weapon_strikeChain, s: tool.Weapon.WeaponSkill): Void {
        if (idx == 0) {
            s.dynOnChargeStart = () -> {
        this.owner.setAffectS(100, cast(chainInf.props.duration2, Float), this.item.permanentId, null);
        this.owner._level.fx.shieldParryStart(this.owner, 4488542, null);
        return;
    };
            s.dynOnInterrupt = function(ratio): Void { this.owner.removeAllAffects(100); };
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        var blockAffect: { var a: Int; var t: Float; var uniqId: Int; var val: Float; } = this.owner.getAffect(100, (this.item.permanentId : Float));
        if (a.hitResult == HitResult.Block && !a.hasTag(7) && blockAffect != null) {
            if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                a.source.dx *= 0.5;
                a.source.dy *= 0.5;
                a.source.bump(this.owner.dir * 0.05, 0.0, null);
                if (!a.hasTag(22)) {
                    a.source.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float));
                }
            }
            this.owner._level.fx.frontShieldHit(this.owner, 6921449);
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
            super.playHitSfx(null, null);
            this.owner.recoil(a.dirSourceToTarget() * 7);
            this.shouldCrit = true;
            super.setCritFeedback((cast 1 : Float) * this.skills.length - 1.0);
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner4._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                if (super.canHit(e2, null)) {
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    atk.addTag(13);
                    atk.setTag(25, true);
                    tool.atk.AttackUtils.hit(atk, e2);
                }
            }
            this.owner.setAffectS(9, cast(this.itemInf.props.frict, Float));
            this.owner.addTimeToAffect(blockAffect, cast(this.itemInf.props.frict, Float));
            var durationFrame: Float = 60.0 * cast(this.itemInf.props.frict, Float);
            this.owner.spr.get_anim().suspendForF(durationFrame);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.2 * super.get_cycle());
        this.owner._level.viewport.shakeS(0.15 * super.get_cycle(), 0.25 * super.get_cycle(), 0.15 * super.get_cycle());
        {
            var owner2: en.Hero = this.owner;
            var value: Float = (super.isLastCycle() ? 0.25 : 0.1) * this.owner.dir;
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
                this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 5, (owner5.cy + owner5.yr) * 24.0, null, 0.7);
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
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (super.isLastCycle()) {
            e.bump(this.owner.dir * 0.1, -0.15, null);
        }
    }
}
