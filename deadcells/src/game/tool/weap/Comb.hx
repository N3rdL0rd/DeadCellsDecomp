// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class Comb extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (anyHit && super.get_cycle() == 0) {
            this.owner._level.viewport.bumpAng(0.5 * Math.PI, 1.0);
            this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var flag: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        atk.setTag(2, !flag);
        atk.setTag(15, true);
        e.setAffectS(63, 3.0);
        var flag2: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        atk.setTag(2, !flag2);
        if (this.item.hasAffix("DevilMayComb")) {
            var owner2: en.Hero = this.owner;
            var flag3: Bool = owner2._level != null && owner2.getLevelMap() != null && (owner2.getLevelMap().hasColl(owner2.cx, owner2.cy + 1) && owner2.yr >= owner2.getLevelMap().getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0 || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var slopeMap: LevelMap = owner2.getLevelMap(); var slopeX: Int = owner2.cx; var slopeY: Int = owner2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag4: Bool;
            if (!flag3) {
                var flag5: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                flag4 = !flag5;
            } else {
                flag4 = false;
            }
            if (flag4) {
                var atkDmgMultiplier: Float = atk.dmgMultiplier;
                var propsPrct2: Dynamic = Data.affix.byId.get("DevilMayComb").props.prct2;
                var propsPrct3: Float = Const.toFloat(propsPrct2);
                atk.dmgMultiplier = atkDmgMultiplier + propsPrct3;
            } else {
                var owner3: en.Hero = this.owner;
                var flag7: Bool = owner3._level != null && owner3.getLevelMap() != null && (owner3.getLevelMap().hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= owner3.getLevelMap().getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = owner3.getLevelMap(); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!flag7) {
                    var flag8: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (flag8) {
                        atk.setTag(2, true);
                        atk.critMul = 1.0;
                    }
                    var atkDmgMultiplier2: Float = atk.dmgMultiplier;
                    var propsPrct: Dynamic = Data.affix.byId.get("DevilMayComb").props.prct;
                    var propsPrct6: Float = Const.toFloat(propsPrct);
                    atk.dmgMultiplier = atkDmgMultiplier2 + propsPrct6;
                }
            }
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 0) {
                var flag10: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                e.bump(0.0, flag10 ? cast(super.get_curSkillInf().props.bump, Float) : cast(super.get_curSkillInf().props.bump2, Float), null);
            } else {
                var flag11: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!flag11) {
                    var propsBump2: Null<Float> = super.get_curSkillInf().props.bump2;
                    var owner4: en.Hero = this.owner;
                    var propsBump3: Float = cast(propsBump2, Float);
                    var dir: Int = (e == null ? owner4.dir : ((owner4.cx + owner4.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
                    var value5: Float = propsBump3 * dir;
                    var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(value5, propsBump, null);
                }
            }
            this.owner.disableRepellingForS(0.5, null);
        }
    }
}
