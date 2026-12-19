// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Lighthouse extends level.LevelStruct {
    public var combats: Array<RoomNode>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.combats = ([] : Array<RoomNode>);
        if (pr.Game.ME != null && (pr.Game.ME.isTraining() || pr.Game.ME.isBossRush())) {
            var addToList2: RoomNode = super.createNode(null, "LH_TrainingCorridorToEntrance", null, "start").addFlag(RoomFlag.Outside).addToList(cast this.combats, null);
            super.createExit("T_Queen", "LH_TopDoor", null, "exit").addFlag(RoomFlag.Outside).set_parent(addToList2);
            super.createNode(null, "LH_TrainingBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
            return this.nodes.get("start");
        }
        var addToList3: RoomNode = super.createNode(null, "LH_CorridorToEntrance", null, "start").addFlag(RoomFlag.Outside).addToList(cast this.combats, null);
        super.createExit("T_Queen", "LH_TopDoor", null, "exit").addFlag(RoomFlag.Outside).set_parent(addToList3);
        super.createNode(null, "LH_CorridorToEntrance2", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Entrance", null, "startLighthouse").addFlag(RoomFlag.Outside).addBefore(null, "exit");
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat12", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonSurvivalBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonTactic", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat9", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat12", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonTacticBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonBrutal", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat12", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonBrutalBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        return this.nodes.get("start");
    }

    public override function finalize(): Void {
        if (pr.Game.ME == null || !pr.Game.ME.isTraining() && !pr.Game.ME.isBossRush()) {
            var roomUnder: RoomNode = super.createNode(null, "LH_AmazonSurvival", 105, null).addFlag(RoomFlag.Outside);
            roomUnder.set_parent(this.nodes.get("startLighthouse"));
        }
        for (c in this.combats) {
            if (c.rType != "Entrance" && c.rType != "Corridor") {
                c.setConstraint(LinkConstraint.UpOnly);
            } else {
                c.setConstraint(LinkConstraint.HorizontalOnly);
            }
        }
    }
}
