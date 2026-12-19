// This file has been completely decompiled.
package level.struct;

import level.struct.Scoring;
import libs.Rand;

class S_AncientTemple extends Scoring {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildSecondaryRooms(): Void {
        var rng2: Rand = this.rng;
        var var20: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var20;
        var var10: Null<Int>;
        if (((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            var10 = 6;
        } else {
            var10 = 7;
        }
        super.addRooms("Combat", null, var10, 1, "start", this.exits, null);
        var rng3: Rand = this.rng;
        var var35: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var35;
        var var47: Null<Int>;
        if (((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            var47 = 6;
        } else {
            var47 = 7;
        }
        super.addRooms("Combat", null, var47, 1, "start", this.exits, null);
        var rng4: Rand = this.rng;
        var var58: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var58;
        var var70: Null<Int>;
        if (((Std.int(var58) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            var70 = 6;
        } else {
            var70 = 7;
        }
        super.addRooms("Combat", null, var70, 1, "start", this.exits, null);
        super.addRooms("Combat", null, 49, 5, "start", this.exits, null);
        super.addRooms("Combat", null, null, 5, "start", this.exits, null);
        super.buildSecondaryRooms();
    }
}
