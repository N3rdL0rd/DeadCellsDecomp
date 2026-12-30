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
        var sourceAtkSource4: Entity = sourceAtk.source;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            var var27: String;
            switch (kind2) {
                case Weapon(enumParam100):
                    var27 = enumParam100;
                case Active(enumParam101):
                    var27 = enumParam101;
                case Talisman(enumParam102):
                    var27 = enumParam102;
                case BagItem(enumParam103):
                    var27 = enumParam103;
                case __D_Passive:
                    var27 = null;
                case Consumable(enumParam104):
                    var27 = enumParam104;
                case PreciousLoot(enumParam105):
                    var27 = enumParam105;
                case Meta(enumParam106):
                    var27 = enumParam106;
                case Perk(enumParam107):
                    var27 = enumParam107;
                case Skin(enumParam108):
                    var27 = enumParam108;
                case Head(enumParam109):
                    var27 = enumParam109;
                case Aspect(enumParam110):
                    var27 = enumParam110;
                case BossRushStatueUnlock(enumParam111):
                    var27 = enumParam111;
            }
            item2._itemData = dataItem.byId.get(var27);
        }
        sourceAtkSource4.setAffectS(104, 0.66, Const.scaleHeroValueToTier(item2._itemData.props.power2, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()) * (fullParry ? 1.0 : 0.5), null);
    }
}
