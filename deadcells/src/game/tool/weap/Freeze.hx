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
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 30;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - 32.400000000000006;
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
            var var13: Float = d;
            var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
            var area2: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; } = curSkillInf.area;
            var var103: Bool;
            if (var13 < curSkillInf.area.width - 1.0) {
                var var60: Int = this.owner.cx + this.owner.dir * (d + 1);
                var ownerCy: Int = this.owner.cy;
                if (var60 >= 0 && var60 < lMap.wid && ownerCy >= 0 && ownerCy < lMap.hei ? lMap.collisions[var60 + ownerCy * lMap.wid] & 1 != 0 : true) {
                    var var83: Int;
                    var83 = this.owner.cx + this.owner.dir * (d + 1);
                    var var87: Int;
                    var87 = this.owner.cy - 1;
                    var103 = !(var83 < 0 || var83 >= lMap.wid || var87 < 0 || var87 >= lMap.hei || lMap.collisions[var83 + var87 * lMap.wid] & 1 != 0);
                } else {
                    var103 = true;
                }
            } else {
                var103 = false;
            }
            if (!var103) {
                break;
            }
            d++;
        }
        this.owner._level.fx.frostExplosion(this.get_shootX(), this.get_shootY(), this.owner.dir, d * 24, cast(super.get_curSkillInf().glowColor, Int));
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var116: tool.Team = owner2._team;
            e = var116.opponentsIterator.reset(var116);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (e1.canBeHitBy(this.owner) && super.canHit(e1, null) && !Std.is(e1, en.inter.BreakableProp)) {
                if (e1.affects[23].length <= 0) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    a.addTag(14);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e1);
                }
                if (!e1.cd.fastCheck.exists(1465909248)) {
                    e1.diminishingReturns[3] = 0;
                    e1.diminishingReturnsTimers[3] = 0.0;
                }
                e1.addAllAffixesFrom(this.item);
                var f: Float = e1.getDiminishingFactor(3, 1, 8, null);
                var var153: Float = cast(super.get_curSkillInf().props.duration, Float) * f;
                e1.setAffectS(23, var153);
                if (f > 0.0) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    e1Cd._setF(1465909248, 18.0 * e1.cd.baseFps, false);
                } else {
                    e1.popText(GetText.inlineL113(Lang.t, "Résiste", null), 16748823);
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
