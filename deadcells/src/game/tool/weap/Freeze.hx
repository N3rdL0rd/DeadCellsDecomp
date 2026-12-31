// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import libs.data.GetText;

class Freeze extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.disableSounds = true;
    }

    public override function get_shootX(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0 + this.owner.dir * 30;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - 32.400000000000006;
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
        var loop: Null<Bool> = null;
        super.playChargeSfx(null, null, loop, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        var d: Int = 0;
        var lMap: LevelMap = this.owner._level.map;
        while (true) {
            var value: Float = d;
            var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
            var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; } = curSkillInf.area;
            var flag: Bool;
            if (value < curSkillInf.area.width - 1.0) {
                var n: Int = this.owner.cx + this.owner.dir * (d + 1);
                var ownerCy: Int = this.owner.cy;
                if (n >= 0 && n < lMap.wid && ownerCy >= 0 && ownerCy < lMap.hei ? lMap.collisions[n + ownerCy * lMap.wid] & 1 != 0 : true) {
                    var n2: Int;
                    n2 = this.owner.cx + this.owner.dir * (d + 1);
                    var aboveOwnerCy: Int;
                    aboveOwnerCy = this.owner.cy - 1;
                    flag = !(n2 < 0 || n2 >= lMap.wid || aboveOwnerCy < 0 || aboveOwnerCy >= lMap.hei || lMap.collisions[n2 + aboveOwnerCy * lMap.wid] & 1 != 0);
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (!flag) {
                break;
            }
            d++;
        }
        this.owner._level.fx.frostExplosion(this.get_shootX(), this.get_shootY(), this.owner.dir, d * 24, cast(super.get_curSkillInf().glowColor, Int));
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
            var e2: Entity;
            e2 = e.next();
            if (e2.canBeHitBy(this.owner) && super.canHit(e2, null) && !Std.is(e2, en.inter.BreakableProp)) {
                if (e2.affects[23].length <= 0) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    a.addTag(14);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e2);
                }
                if (!e2.cd.has("recentFrostBlast")) {
                    e2.diminishingReturns[3] = 0;
                    e2.diminishingReturnsTimers[3] = 0.0;
                }
                e2.addAllAffixesFrom(this.item);
                var f: Float = e2.getDiminishingFactor(3, 1, 8, null);
                var sec: Float = cast(super.get_curSkillInf().props.duration, Float) * f;
                e2.setAffectS(23, sec);
                if (f > 0.0) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e2.cd;
                    e1Cd.setF("recentFrostBlast", 18.0 * e2.cd.baseFps, false);
                } else {
                    e2.popText(Lang.t.get("Résiste",null), 16748823);
                }
                anyHit = true;
            }
        }
        for (dx in 0...d) {
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy + -2, 92, 4.0, 0.0);
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy + -1, 92, 4.0, 0.0);
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy, 92, 4.0, 0.0);
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy + 1, 92, 4.0, 0.0);
        }
        if (anyHit) {
            super.playHitSfx(null, null);
        }
        return anyHit;
    }
}
