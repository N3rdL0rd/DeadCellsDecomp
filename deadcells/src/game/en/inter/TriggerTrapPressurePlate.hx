// This file has been completely decompiled.
package en.inter;
class TriggerTrapPressurePlate extends en.inter.PressurePlate {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TriggerTrapPressurePlate);
    public static var __eclids: Array<Int> = [26873, 35861, 47977, 38538];

    public var linkedTrap: en.ltrap.TriggerTrap;

    public function new(lvl: pr.Level, x: Int, y: Int, trap: en.ltrap.TriggerTrap) {
        super(lvl, x, y);
        this.linkedTrap = trap;
    }

    public override function dispose(): Void {
        super.dispose();
        this.linkedTrap = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(423624704, 99999.0 * this.cd.baseFps, false);
        super.postUpdate();
    }

    public override function execute(by: Entity): Void {
        if (this.linkedTrap != null) {
            this.linkedTrap.trigger();
        }
    }

    public override function getCLID(): Int {
        return en.inter.TriggerTrapPressurePlate.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.linkedTrap);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("linkedTrap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.ltrap.TriggerTrap"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.TriggerTrapPressurePlate.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.linkedTrap = (cast __ctx.getRef(en.ltrap.TriggerTrap, en.ltrap.TriggerTrap.__clid) : en.ltrap.TriggerTrap);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TriggerTrapPressurePlate.__eclids;
    }
}
