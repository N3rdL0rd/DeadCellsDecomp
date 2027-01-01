// This file has been completely decompiled.
package en;

import level.Platform;
import level.Room;

class CrowManager extends Entity {
    public static var xSpawnPadding: Int = 150;
    public static var ySpawnPadding: Int = 150;
    @:generated public static var __eclids: Array<Int> = [51893, 38538];

    public var hero: en.Hero;
    public var crowMaxNb: Int = 5;
    @:s public var currentCrowNb: Int;
    public var lastKnownHeroRoom: Room;
    public var nearbyPlatforms: Array<Platform>;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        super(lvl, cx, cy);
        this.hero = hero;
        super.disableAllPhysics();
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.currentCrowNb = 0;
        this.nearbyPlatforms = ([] : Array<Platform>);
        this.colLayer = 0;
    }

    public override function init(): Void {
        super.init();
        this.nearbyPlatforms = ([] : Array<Platform>);
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.updateCurrentRoom();
        if (this.shouldSpawnNewCrow()) {
            this.tryToSpawnFlyingCrow();
        }
    }

    public function updateCurrentRoom(): Void {
        var currentHeroRoom: Room = this._level.map.getRoomAt(this.hero.cx, this.hero.cy);
        if (this.lastKnownHeroRoom != currentHeroRoom) {
            this.lastKnownHeroRoom = currentHeroRoom;
            if (this.lastKnownHeroRoom != null) {
                this.nearbyPlatforms = this._level.map.getRoomPlatforms(this.lastKnownHeroRoom.id, false);
            }
        }
    }

    public function tryToSpawnFlyingCrow(): Void {
        var dxCrow: Float = Const.value0("TrapFlyingCrowSpeed");
        var xCrow: Float;
        if (Std.random(2) == 0) {
            var viewport2: Viewport = this._level.viewport;
            xCrow = viewport2.realX - viewport2.wid * 0.5 - en.CrowManager.xSpawnPadding;
        } else {
            var viewport3: Viewport = this._level.viewport;
            xCrow = viewport3.realX + viewport3.wid * 0.5 + en.CrowManager.xSpawnPadding;
            dxCrow *= -1.0;
        }
        var hero: en.Hero = this.hero;
        var crowManagerYSpawnPadding: Int = en.CrowManager.ySpawnPadding;
        var yCrow: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + Math.random() * crowManagerYSpawnPadding * (Std.random(2) * 2 - 1);
        var cyCrow: Int = Std.int(yCrow / 24.0);
        if (!this.collideRoomPlatforms(cyCrow) && !this.collideHeroPos(cyCrow)) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var value: Float = cast Const.value0("TrapFlyingCrowSpawningCooldown");
            cd2.setF("CrowSpawningCD", (value + Math.random() * ((cast Const.value1("TrapFlyingCrowSpawningCooldown")) - value)) * cd3.baseFps, false);
            (new en.mob.FlyingCrow(this._level, Std.int(xCrow / 24.0), cyCrow, this._level.map.mobDmgTier, 1, dxCrow, this.hero, this)).init();
            this.currentCrowNb++;
        }
    }

    public function decrementCrow(): Void {
        this.currentCrowNb--;
    }

    public function shouldSpawnNewCrow(): Bool {
        var result: Bool = this.lastKnownHeroRoom != null;
        result = result && (this.lastKnownHeroRoom.rGroup == 92 || this.lastKnownHeroRoom.rGroup == 93 || this.lastKnownHeroRoom.rGroup == 95);
        result = result && this.currentCrowNb < Std.int(cast Const.value0("TrapFlyingCrowMax"));
        result = result && !this.cd.has("CrowSpawningCD");
        return result;
    }

    public function collideRoomPlatforms(cy: Int): Bool {
        for (platform in this.nearbyPlatforms) {
            if (platform.collY == cy) {
                return true;
            }
        }
        return false;
    }

    public function collideHeroPos(cy: Int): Bool {
        var gameHero: en.Hero = this._level.game.hero;
        var cyHero: Float = (gameHero.cy + gameHero.yr) * 24.0 / 24.0;
        return cyHero - 1.0 == cy;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CrowManager.__eclids;
    }
}
