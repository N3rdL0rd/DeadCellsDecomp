// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class DebugSeb extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var createNode3: RoomNode = super.createNode(null, "LabSeb", null, "lab");
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "DebugArmory", null, "debugArmory");
        createNode4.set_parent(createNode3);
        super.createExit("DebugSeb", null, null, "exit").set_parent(createNode4);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
        var checkedSelf: level.LevelStruct = this;
        super.createNode("Teleport", null, null, null).addBefore(null, "exit");
        var var9: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var23 in this.all) {
            if (!var23.isInZBranch() && var23.parent != null && var23.parent != checkedSelf.getId("start")) {
                var9.push(var23);
            }
        }
        var targets: Array<RoomNode> = var9;
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) >= 2) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function buildSecondaryRooms(): Void {
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
    }
}
