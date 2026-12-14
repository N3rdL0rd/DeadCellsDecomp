// This file has been completely decompiled.
package en;

import level.Platform;
import level.Room;
class CrowManager extends Entity {
    public static var xSpawnPadding: Int = 150;
    public static var ySpawnPadding: Int = 150;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.CrowManager);
    public static var __eclids: Array<Int> = [51893, 38538];

    public var hero: en.Hero;
    public var crowMaxNb: Int;
    public var currentCrowNb: Int;
    public var lastKnownHeroRoom: Room;
    public var nearbyPlatforms: Array<Platform>;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        this.crowMaxNb = 5;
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
        var xCrow: Float;
        var cdInst: tool.Cooldown.CdInst;
        var dxCrow: Float = 0.2;
        if (Std.random(2) == 0) {
            var viewport2: Viewport = this._level.viewport;
            xCrow = viewport2.realX - viewport2.wid * 0.5 - en.CrowManager.xSpawnPadding;
        } else {
            var viewport3: Viewport = this._level.viewport;
            xCrow = viewport3.realX + viewport3.wid * 0.5 + en.CrowManager.xSpawnPadding;
            dxCrow *= -1.0;
        }
        var hero2: en.Hero = this.hero;
        var crowManagerYSpawnPadding: Int = en.CrowManager.ySpawnPadding;
        var yCrow: Float = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + Math.random() * crowManagerYSpawnPadding * (Std.random(2) * 2 - 1);
        var cyCrow: Int = Std.int(yCrow / 24.0);
        if (!this.collideRoomPlatforms(cyCrow) && !this.collideHeroPos(cyCrow)) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var78: Float = cast 5;
            var var88: Float = Math.ffloor((var78 + Math.random() * ((cast 9) - var78)) * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1153433600);
            if (get2 == null || var88 >= get2.frames || !false) {
                if (var88 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var88;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1153433600, var88);
                        cd2.fastCheck.set(1153433600, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
        result = result && this.currentCrowNb < Std.int(cast 3);
        result = result && !this.cd.fastCheck.exists(1153433600);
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

    public override function getCLID(): Int {
        return en.CrowManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var currentCrowNb2: Int = this.currentCrowNb;
        if (currentCrowNb2 >= 0 && currentCrowNb2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = currentCrowNb2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), currentCrowNb2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("currentCrowNb");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.CrowManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.crowMaxNb = 5;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentCrowNb = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CrowManager.__eclids;
    }
}
