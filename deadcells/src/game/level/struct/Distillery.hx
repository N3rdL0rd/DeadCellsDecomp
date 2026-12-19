// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class Distillery extends level.LevelStruct {
    public var hub: RoomNode;
    public var branches: Array<String>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.branches = ([] : Array<String>);
        var start: RoomNode = super.createNode(null, "DistEntrance", null, null);
        var intro: RoomNode = super.createNode(null, "DistIntro", null, null).addAfter(start, null);
        var cross: RoomNode = super.createNode(null, "DistCross", null, null).addAfter(intro, null).setConstraint(LinkConstraint.HorizontalOnly);
        this.hub = super.createNode(null, "DistHub", null, null).addAfter(cross, null).setConstraint(LinkConstraint.HorizontalOnly);
        super.createNode("Combat", null, 84, null).addBefore(this.hub, null).setConstraint(LinkConstraint.HorizontalOnly);
        super.createNode(null, "DistLongCorridor", null, null).addBefore(this.hub, null).setConstraint(LinkConstraint.HorizontalOnly);
        var launcherBranch: RoomNode = super.createNode("Combat", null, 84, null).setConstraint(LinkConstraint.VerticalOnly);
        var createNode2: RoomNode = super.createNode("Corridor", null, 83, null);
        createNode2.set_parent(launcherBranch);
        super.createNode(null, "DistLauncher", null, "launcher").set_parent(createNode2);
        launcherBranch.set_parent(cross);
        var createBranch2: RoomNode = this.createBranch(super.createNode("Corridor", null, 83, null));
        var createNode3: RoomNode = super.createNode(null, "DistCorridorBreakableWall", null, null);
        createNode3.set_parent(createBranch2);
        super.createNode(null, "DistKey", null, "key").set_parent(createNode3);
        this.createBranch(super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Actives }));
        this.createBranch(super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }));
        for (node in super.createCursedChestNodes(0.05)) {
            this.createBranch(node);
        }
        var n: RoomNode = this.createBranch(super.createNode("Treasure", null, null, null), true);
        super.createNode("WallJumpGate", null, null, null).addBefore(n, null);
        var n1: RoomNode = this.createBranch(super.createNode("Treasure", null, null, null), true);
        super.createNode("BreakableGroundGate", null, null, null).addBefore(n1, null);
        var lock: RoomNode = super.createNode("Combat", null, 81, null).setConstraint(LinkConstraint.HorizontalOnly);
        lock.set_parent(this.hub);
        var createNode4: RoomNode = super.createNode("Combat", null, 84, null);
        createNode4.set_parent(lock);
        var createNode5: RoomNode = super.createNode("Special", null, 82, null);
        createNode5.set_parent(createNode4);
        super.createExit("T_ThroneAfterDistillery", null, 1, "exit").setConstraint(LinkConstraint.HorizontalOnly).set_parent(createNode5);
        if (this.user.userStats.getReachedBiomeCount("Lighthouse") > 0) {
            var id: RoomNode = super.getId("exit");
            var createNode6: RoomNode = super.createNode("Combat", null, 84, null);
            createNode6.set_parent(id);
            super.createExit("T_Lighthouse", null, 1, "exitLighthouse").setConstraint(LinkConstraint.HorizontalOnly).set_parent(createNode6);
        }
        return start;
    }

    public function createBranch(node: RoomNode, forceSubBranch: Bool = false): RoomNode {
        if (!forceSubBranch && this.hub.children.length < 4) {
            node.set_parent(this.hub);
        } else {
            var child: RoomNode = this.rng.arrayPick((cast this.hub.children : Array<Dynamic>));
            var cross: RoomNode = super.createCross(null);
            cross.rType = "Corridor";
            node.addAfter(cross, null);
            cross.addBetween(this.hub.uid, child.uid, null);
        }
        if (!forceSubBranch) {
            this.branches.push(node.uid);
        }
        return node;
    }

    public override function buildSecondaryRooms(): Void {
        var metaList: Array<Int> = [7, 9, 8];
        super.addRooms("Combat", null, this.rng.arraySplice((cast metaList : Array<Dynamic>)), 1, this.hub.uid, this.branches, null);
        super.addRooms("Combat", null, this.rng.arraySplice((cast metaList : Array<Dynamic>)), 1, this.hub.uid, this.branches, null);
        super.addRooms("Combat", null, 11, 1, this.hub.uid, this.branches, null);
        super.addRooms("Combat", null, 12, 1, this.hub.uid, this.branches, null);
        var branchesCopy: Array<String> = cast this.branches.copy();
        var branchesLength: Int = this.branches.length;
        if (branchesLength == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
        var branchesLength2: Int = this.branches.length;
        if (branchesLength2 == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
        var branchesLength3: Int = this.branches.length;
        if (branchesLength3 == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
        var branchesLength4: Int = this.branches.length;
        if (branchesLength4 == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
    }

    public override function addTeleports(): Void {
        super.createTeleportBefore(super.getId("exit"), null);
        var var6: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var20 in this.all) {
            if (var20.children.length == 0 && var20.rType != "Exit") {
                var6.push(var20);
            }
        }
        for (room in var6) {
            super.createTeleportAfter(room, null);
        }
    }

    public override function finalize(): Void {
        for (cross in this.all) {
            if (cross.rType == "Corridor" && cross.children.length > 1 && cross.calcTypeDistance("Teleport", false) >= 2) {
                cross.rType = "Teleport";
            }
        }
    }
}
