// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Scoring;
import libs.Rand;

class S_SewerDepths extends Scoring {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildSecondaryRooms(): Void {
        var rng2: Rand = this.rng;
        var var18: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var18;
        var var9: Null<Int>;
        if (((Std.int(var18) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            var9 = 6;
        } else {
            var9 = 7;
        }
        super.addRooms("Combat", null, var9, 1, "start", this.exits, null);
        var rng3: Rand = this.rng;
        var var33: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var33;
        var var45: Null<Int>;
        if (((Std.int(var33) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            var45 = 6;
        } else {
            var45 = 7;
        }
        super.addRooms("Combat", null, var45, 1, "start", this.exits, null);
        super.addRooms("Combat", null, 21, 2, "start", this.exits, null);
        super.addRooms("Combat", null, 19, 2, "start", this.exits, null);
        super.addRooms("Combat", null, null, 4, "start", this.exits, null);
        super.buildSecondaryRooms();
    }

    public override function addTeleports(): Void {
        super.addTeleports();
        var all2: Array<RoomNode> = cast this.all;
        var var4: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null) {
            var4 = null;
        } else {
            var4 = (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance);
        }
        all2.sort(var4);
        for (n in this.all) {
            if (n.parent != null && n.spawnDistance > 1) {
                if (n.parent.group == 19 && n.parent.calcTypeDistance("Teleport", true) > 1) {
                    super.createNode("Teleport", null, null, null).addBefore(n, null);
                }
                if (n.group == 19 && n.parent.calcTypeDistance("Teleport", true) > 1) {
                    super.createNode("Teleport", null, null, null).addBefore(n, null);
                }
            }
        }
    }
}
