// This file has been completely decompiled.
package en;

class StaphyRoomManager extends Entity {
    @:generated public static var __eclids: Array<Int> = [28848, 38538];

    @:s public var hero: en.Hero;
    public var staphy: en.mob.BoilerRoom;
    public var hasStaphy: Bool = false;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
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
        var var3: User = (this._level == null ? null : this._level.game.user);
        var3.itemMeta.unlockItem("SpawnLilStaphy");
        this._level.game.user.story.counters.set("seenStaphyCine", 1);
        new cine.StaphyRoomCine(this.hero, this);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.StaphyRoomManager.__eclids;
    }
}
