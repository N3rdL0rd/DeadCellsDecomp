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
        sourceAtkSource.setAffectS(104, 0.66, Const.scaleHeroValueToTier(item.getItemData().props.power2, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()) * (fullParry ? 1.0 : 0.5), null);
    }
}
