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
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam127):
                    enumParam = enumParam127;
                case Active(enumParam128):
                    enumParam = enumParam128;
                case Talisman(enumParam129):
                    enumParam = enumParam129;
                case BagItem(enumParam130):
                    enumParam = enumParam130;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam131):
                    enumParam = enumParam131;
                case PreciousLoot(enumParam132):
                    enumParam = enumParam132;
                case Meta(enumParam133):
                    enumParam = enumParam133;
                case Perk(enumParam134):
                    enumParam = enumParam134;
                case Skin(enumParam135):
                    enumParam = enumParam135;
                case Head(enumParam136):
                    enumParam = enumParam136;
                case Aspect(enumParam137):
                    enumParam = enumParam137;
                case BossRushStatueUnlock(enumParam138):
                    enumParam = enumParam138;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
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
                var e11: Entity;
                e11 = e.next();
                var owner5: en.Hero;
                owner5 = this.owner;
                var value: Float;
                if (e11 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e11 == null) {
                        value2 = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var value3: Float = owner5.cx + owner5.xr - (e11.cx + e11.xr);
                        var value4: Float;
                        value4 = owner5.cy + owner5.yr - heiScale * owner5.hei - (e11.cy + e11.yr - heiScale * e11.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if ((cast(super.get_curSkillInf().props.range, Float)) >= value) {
                    if (this.item.hasAffix("BleedPoison")) {
                        e11.addReceivedAffix("BleedPoison");
                    }
                    var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e11, this);
                    e11.setAffectS(89, cast(inf.props.duration, Float), dotDmg, null);
                }
            }
        } else {
            if (sourceAtk != null && sourceAtk.source != null && Std.is(sourceAtk.source, en.Mob)) {
                var e1: en.Mob;
                e1 = (cast sourceAtk.source : en.Mob);
                if (this.item.hasAffix("BleedPoison")) {
                    e1.addReceivedAffix("BleedPoison");
                }
                var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e1, null);
                e1.setAffectS(89, cast(inf.props.duration, Float), dotDmg, null);
            }
        }
    }
}
