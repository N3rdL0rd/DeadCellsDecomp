// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class Burner extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        if ((super.get_cycle() : Int) % 2 != 0) {
            var owner3: en.Hero = this.owner;
            var owner4: en.Hero = this.owner;
            this.owner._level.fx.fireEmber((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 50, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 - 10.0, this.owner.dir, 25.0, 40.0);
        } else {
            var owner5: en.Hero = this.owner;
            var owner6: en.Hero = this.owner;
            this.owner._level.fx.fireEmber((owner5.cx + owner5.xr) * 24.0 + this.owner.dir * 50, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5 - 10.0, this.owner.dir, 15.0, 12.0);
        }
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam229):
                    enumParam = enumParam229;
                case Active(enumParam230):
                    enumParam = enumParam230;
                case Talisman(enumParam231):
                    enumParam = enumParam231;
                case BagItem(enumParam232):
                    enumParam = enumParam232;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam233):
                    enumParam = enumParam233;
                case PreciousLoot(enumParam234):
                    enumParam = enumParam234;
                case Meta(enumParam235):
                    enumParam = enumParam235;
                case Perk(enumParam236):
                    enumParam = enumParam236;
                case Skin(enumParam237):
                    enumParam = enumParam237;
                case Head(enumParam238):
                    enumParam = enumParam238;
                case Aspect(enumParam239):
                    enumParam = enumParam239;
                case BossRushStatueUnlock(enumParam240):
                    enumParam = enumParam240;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var anyHit: Bool = false;
        var owner7: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner7._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner7._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.range != null) {
            var r: Int = Std.int(cast(super.get_curSkillInf().props.range, Float));
            var n2: Int = r + 1;
            for (d in -r...n2) {
                if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3 + d, this.owner.cy, false, null)) {
                    this.owner._level.addAreaAffectS(this.owner.cx + this.owner.dir * 3 + d, this.owner.cy, (0.8 + Math.random() * 0.3999999999999999) * cast(super.get_curSkillInf().props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam45):
                    enumParam = enumParam45;
                case Active(enumParam46):
                    enumParam = enumParam46;
                case Talisman(enumParam47):
                    enumParam = enumParam47;
                case BagItem(enumParam48):
                    enumParam = enumParam48;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam49):
                    enumParam = enumParam49;
                case PreciousLoot(enumParam50):
                    enumParam = enumParam50;
                case Meta(enumParam51):
                    enumParam = enumParam51;
                case Perk(enumParam52):
                    enumParam = enumParam52;
                case Skin(enumParam53):
                    enumParam = enumParam53;
                case Head(enumParam54):
                    enumParam = enumParam54;
                case Aspect(enumParam55):
                    enumParam = enumParam55;
                case BossRushStatueUnlock(enumParam56):
                    enumParam = enumParam56;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, this);
            e.setAffectS(88, cast(inf.props.duration, Float), dotDmg, null);
        }
    }
}
