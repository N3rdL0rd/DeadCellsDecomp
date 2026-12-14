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
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(486539264);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(486539264, var18);
                    cd2.fastCheck.set(486539264, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var cd2: tool.Cooldown;
        var var34: Float;
        var var13: Bool;
        var var40: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var56: Bool;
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
            if (this.target == null) {
                cd2 = this.cd;
                var34 = 0.1 * this.cd.baseFps;
                if (cd2.fastCheck.exists(488636416)) {
                    var13 = true;
                } else {
                    var40 = Math.ffloor(var34 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(488636416);
                    if (get2 == null || var40 >= get2.frames || !false) {
                        if (var40 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var40;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(488636416, var40);
                                cd2.fastCheck.set(488636416, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var13 = false;
                }
                var56 = !var13;
            } else {
                var56 = false;
            }
            if (var56) {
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
