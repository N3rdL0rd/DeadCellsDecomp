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
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var25: String;
            switch (kind2) {
                case Weapon(enumParam127):
                    var25 = enumParam127;
                case Active(enumParam128):
                    var25 = enumParam128;
                case Talisman(enumParam129):
                    var25 = enumParam129;
                case BagItem(enumParam130):
                    var25 = enumParam130;
                case __D_Passive:
                    var25 = null;
                case Consumable(enumParam131):
                    var25 = enumParam131;
                case PreciousLoot(enumParam132):
                    var25 = enumParam132;
                case Meta(enumParam133):
                    var25 = enumParam133;
                case Perk(enumParam134):
                    var25 = enumParam134;
                case Skin(enumParam135):
                    var25 = enumParam135;
                case Head(enumParam136):
                    var25 = enumParam136;
                case Aspect(enumParam137):
                    var25 = enumParam137;
                case BossRushStatueUnlock(enumParam138):
                    var25 = enumParam138;
            }
            item3._itemData = dataItem.byId.get(var25);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        if (fullParry) {
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var var65: tool.Team;
                var65 = owner4._team;
                e = var65.opponentsIterator.reset(var65);
            }
            while (e.hasNext()) {
                var e11: Entity;
                e11 = e.next();
                var owner5: en.Hero;
                owner5 = this.owner;
                var var70: Float;
                if (e11 == null) {
                    var70 = 99999.0;
                } else {
                    var var71: Float;
                    if (e11 == null) {
                        var71 = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var var14: Float = owner5.cx + owner5.xr - (e11.cx + e11.xr);
                        var var88: Float;
                        var88 = owner5.cy + owner5.yr - heiScale * owner5.hei - (e11.cy + e11.yr - heiScale * e11.hei);
                        var71 = var14 * var14 + var88 * var88;
                    }
                    var70 = Math.sqrt(var71);
                }
                if ((cast(super.get_curSkillInf().props.range, Float)) >= var70) {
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
