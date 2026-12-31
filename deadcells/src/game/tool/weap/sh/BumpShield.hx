// This file has been completely decompiled.
package tool.weap.sh;

class BumpShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockBump";
        this.parryAnimId = "blockEndBump";
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldCounterSuccessful(sourceAtk, fullParry);
        sourceAtk.source.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * (fullParry ? 1.0 : 0.35));
        sourceAtk.source.setAffectS(17, 3.0);
        if (this.item.hasAffix("SuperBump")) {
            sourceAtk.source.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * (fullParry ? 1.0 : 0.4) * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.multiplier, Float), -0.23 * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.radius, Float), null);
        } else {
            sourceAtk.source.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * (fullParry ? 1.0 : 0.4), -0.23, null);
        }
        var sourceAtkSource: Entity = sourceAtk.source;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam100):
                    enumParam = enumParam100;
                case Active(enumParam101):
                    enumParam = enumParam101;
                case Talisman(enumParam102):
                    enumParam = enumParam102;
                case BagItem(enumParam103):
                    enumParam = enumParam103;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam104):
                    enumParam = enumParam104;
                case PreciousLoot(enumParam105):
                    enumParam = enumParam105;
                case Meta(enumParam106):
                    enumParam = enumParam106;
                case Perk(enumParam107):
                    enumParam = enumParam107;
                case Skin(enumParam108):
                    enumParam = enumParam108;
                case Head(enumParam109):
                    enumParam = enumParam109;
                case Aspect(enumParam110):
                    enumParam = enumParam110;
                case BossRushStatueUnlock(enumParam111):
                    enumParam = enumParam111;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        sourceAtkSource.setAffectS(104, 0.66, Const.scaleHeroValueToTier(item._itemData.props.power2, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()) * (fullParry ? 1.0 : 0.5), null);
    }
}
