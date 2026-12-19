// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class PrisonRoofCorrupt extends level.LevelStruct {
    public var exitInBranch: Bool;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var rng2: Rand = this.rng;
        var var18: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var18;
        this.exitInBranch = ((Std.int(var18) & 1073741823) : Int) % 100 < 80;
        super.createNode(null, "RCEntrance", null, "start").addFlag(RoomFlag.Outside);
        super.createNode(null, "RoofEndNothing", null, "exit").addFlag(RoomFlag.Outside).addAfter(null, "start");
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        super.createNode("Combat", null, 69, null).addFlag(RoomFlag.Outside).addBefore(super.getId("exit"), null);
        super.createNode("Combat", null, 69, null).addFlag(RoomFlag.Outside).addBefore(super.getId("exit"), null);
        super.createNode("Combat", null, 69, null).addFlag(RoomFlag.Outside).addBefore(super.getId("exit"), null);
    }

    public override function addTeleports(): Void {
    }

    public override function finalize(): Void {
        for (r in this.all) {
            if (r.parent == null) {
                continue;
            }
            if (r.flags & 8 != 0) {
                r.childPriority = 1;
                r.setConstraint(LinkConstraint.HorizontalLevelDirOnly);
            } else {
                if (r.parent.flags & 8 != 0) {
                    r.setConstraint(LinkConstraint.VerticalOnly);
                }
            }
        }
    }
}
