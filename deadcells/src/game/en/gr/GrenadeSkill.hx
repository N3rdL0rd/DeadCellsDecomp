// This file has been completely decompiled.
package en.gr;
class GrenadeSkill extends en.Grenade {
    public static var __eclids: Array<Int> = [27854, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.GrenadeSkill);

    public var item: tool.InventItem;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, null);
        super.addAllAffixesFrom(i);
        this.item = i;
        var relevantTierFor: Int = h.getRelevantTierFor(this.item);
        super.setBrutalityTier(relevantTierFor);
        super.setSurvivalTier(relevantTierFor);
        super.setTacticTier(relevantTierFor);
        this.triggerOnGround = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(369098752, 2.0 * this.cd.baseFps, false);
        this.dmgMul = 1.0 + this.item.getDamageBonus();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.GrenadeSkill.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.GrenadeSkill.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.gr.GrenadeSkill.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }
}
