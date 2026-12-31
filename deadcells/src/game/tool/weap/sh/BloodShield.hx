// This file has been completely decompiled.
package tool.weap.sh;

class BloodShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockBloodShield";
        this.parryAnimId = "blockEndBloodShield";
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var owner2: en.Hero = this.owner;
            var owner3: en.Hero = this.owner;
            this.owner._level.fx.bloodNova((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, cast(super.get_curSkillInf().props.range, Float) * 24.0);
        }
        var item: tool.InventItem = this.item;
        var inf: Rows.ItemRow2 = item.getItemData();
        if (fullParry) {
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
                var owner5: en.Hero;
                owner5 = this.owner;
                var dist: Float;
                if (e2 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e2 == null) {
                        distSq = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var dx: Float = owner5.cx + owner5.xr - (e2.cx + e2.xr);
                        var ownerCenterY: Float;
                        ownerCenterY = owner5.cy + owner5.yr - heiScale * owner5.hei - (e2.cy + e2.yr - heiScale * e2.hei);
                        distSq = dx * dx + ownerCenterY * ownerCenterY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if ((cast(super.get_curSkillInf().props.range, Float)) >= dist) {
                    if (this.item.hasAffix("BleedPoison")) {
                        e2.addReceivedAffix("BleedPoison");
                    }
                    var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e2, this);
                    e2.setAffectS(89, cast(inf.props.duration, Float), dotDmg, null);
                }
            }
        } else {
            if (sourceAtk != null && sourceAtk.source != null && Std.is(sourceAtk.source, en.Mob)) {
                var e: en.Mob;
                e = (cast sourceAtk.source : en.Mob);
                if (this.item.hasAffix("BleedPoison")) {
                    e.addReceivedAffix("BleedPoison");
                }
                var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, null);
                e.setAffectS(89, cast(inf.props.duration, Float), dotDmg, null);
            }
        }
    }
}
