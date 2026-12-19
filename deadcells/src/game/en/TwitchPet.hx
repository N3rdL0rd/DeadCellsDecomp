// This file has been completely decompiled.
package en;
class TwitchPet extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.TwitchPet);
    public static var __eclids: Array<Int> = [584, 38538];

    public var target: Entity;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity) {
        super(lvl, x, y);
        this.parent = p;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.isAlwaysUpdated = true;
        super.bump(0.0, -0.15, null);
    }

    public function depop(): Void {
        this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 2983647, null);
        super.destroy();
    }

    public function lockAiS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(486539264, sec * this.cd.baseFps, false);

    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function onHeroTeleport(): Void {
        this.target = null;
        var parent3: Entity = this.parent;
        var parent2: Entity = this.parent;
        super.setPosPixel((parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
    }

    public function initTarget(): Void {
    }

    public override function fixedUpdate(): Void {
        var var22: Bool;
        var var28: Bool;
        super.fixedUpdate();
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var22 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var22 = true;
        }
        if (var22) {
            this.depop();
            return;
        }
        if (this.target != null) {
            var target2: Entity = this.target;
            var28 = !(target2.life > 0 && !target2.destroyed);
        } else {
            var28 = false;
        }
        if (var28) {
            this.target = null;
        }
        if (!this.cd.fastCheck.exists(486539264)) {
            if (this.target == null && !this.cd._hasSetF(488636416, 0.1 * this.cd.baseFps, false)) {
                this.initTarget();
            }
        }
    }

    public override function getCLID(): Int {
        return en.TwitchPet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.TwitchPet.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.TwitchPet.__eclids;
    }
}
