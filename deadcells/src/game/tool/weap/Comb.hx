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
        var flag: Bool = e.isOnGround();
        atk.setTag(2, !flag);
        atk.setTag(15, true);
        e.setAffectS(63, 3.0);
        var flag2: Bool = e.isOnGround();
        atk.setTag(2, !flag2);
        if (this.item.hasAffix("DevilMayComb")) {
            var flag3: Bool = this.owner.isOnGround();
            var flag4: Bool;
            if (!flag3) {
                var flag5: Bool = e.isOnGround();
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
                if (!this.owner.isOnGround()) {
                    if (e.isOnGround()) {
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
                var flag10: Bool = e.isOnGround();
                e.bump(0.0, flag10 ? cast(super.get_curSkillInf().props.bump, Float) : cast(super.get_curSkillInf().props.bump2, Float), null);
            } else {
                if (!e.isOnGround()) {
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
