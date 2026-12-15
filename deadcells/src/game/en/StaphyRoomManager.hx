// This file has been completely decompiled.
package en;

class StaphyRoomManager extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.StaphyRoomManager);
    public static var __eclids: Array<Int> = [28848, 38538];

    public var hero: en.Hero;
    public var staphy: en.mob.BoilerRoom;
    public var hasStaphy: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        this.hasStaphy = false;
        super(lvl, cx, cy);
        this.collisionMode = CollisionMode.None;
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.colLayer = 0;
    }

    public override function init(): Void {
        super.init();
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
    }

    public override function fixedUpdate(): Void {
        if (this.staphy == null && !this.hasStaphy) {
            this.staphy = (pr.Level.inlineL41(this._level.entitiesByClass, 36676) : Array<en.mob.BoilerRoom>)[0];
            this.hasStaphy = true;
        }
        if (this.staphy != null && this.staphy.life <= 0 && this.hasStaphy) {
            this.staphy = null;
            this.triggerCutscene();
        }
    }

    public function triggerCutscene(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.itemMeta.unlockItem("SpawnLilStaphy");
        this._level.game.user.story.counters.set("seenStaphyCine", 1);
        new cine.StaphyRoomCine(this.hero, this);
    }

    public override function getCLID(): Int {
        return en.StaphyRoomManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.hero);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.StaphyRoomManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasStaphy = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.StaphyRoomManager.__eclids;
    }
}
