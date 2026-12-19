// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.RoomNode;
import libs.Rand;

class DebugMat extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var setConstraint2: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.LeftOnly);
        setConstraint2.set_parent(createNode2);
        var setConstraint3: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly);
        setConstraint3.set_parent(setConstraint2);
        var setConstraint4: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.RightOnly);
        setConstraint4.set_parent(setConstraint3);
        var setConstraint5: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.DownOnly);
        setConstraint5.set_parent(setConstraint4);
        var setConstraint6: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.LeftOnly);
        setConstraint6.set_parent(setConstraint5);
        var setConstraint7: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly);
        setConstraint7.set_parent(setConstraint6);
        var setConstraint8: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.RightOnly);
        setConstraint8.set_parent(setConstraint7);
        var setConstraint9: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.DownOnly);
        setConstraint9.set_parent(setConstraint8);
        var setConstraint10: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.LeftOnly);
        setConstraint10.set_parent(setConstraint9);
        var setConstraint11: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly);
        setConstraint11.set_parent(setConstraint10);
        var setConstraint12: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.RightOnly);
        setConstraint12.set_parent(setConstraint11);
        var setConstraint13: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.DownOnly);
        setConstraint13.set_parent(setConstraint12);
        super.createExit("DebugMat", null, null, null).set_parent(setConstraint13);
        return this.nodes.get("start");
    }
}
