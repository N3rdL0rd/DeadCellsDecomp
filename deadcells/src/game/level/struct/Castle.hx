// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
import libs.RandList;
import libs.misc.Lib;

class Castle extends level.LevelStruct {
    public static var hallwayBiome: Array<String>;

    public var numHallway: Int;
    public var branches: Array<String>;
    public var zDoors: Array<RoomNode>;
    public var zBosses: Array<RoomNode>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.zDoors = ([] : Array<RoomNode>);
        this.zBosses = ([] : Array<RoomNode>);
        var addGenData2: RoomNode = super.createNode(null, "CastleEntrance", null, "start").addGenData({ specificBiome: "Castle" });
        super.createExit("T_Throne", "CastleExit", null, "end").set_parent(addGenData2);
        this.numHallway = cast(this.lInfos.props.numHallway, Int);
        var var52: Array<String> = ([] : Array<String>);
        for (b in (cast this.lInfos.specificSubBiome : Array<{ var biome: String; var zDoorColor: Int; }>).copy()) {
            var52.push(b.biome);
        }
        Castle.hallwayBiome = var52;
        Lib.shuffleArray((cast Castle.hallwayBiome : Array<Dynamic>), this.rng.random);
        this.branches = ["end"];
        var mTypes: Array<MerchantType> = [MerchantType.Actives, MerchantType.Weapons];
        super.createNode("Shop", null, null, null).addBetween("start", this.branches, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast mTypes : Array<Dynamic>)) });
        super.createNode("Shop", null, null, null).branchBetween("start", this.branches, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast mTypes : Array<Dynamic>)) }).addToList(null, cast this.branches);
        for (node in super.createCursedChestNodes(0.05)) {
            node.addBetween("start", "end", null);
        }
        var n: RoomNode = super.createNode("Treasure", null, null, null).branchBetween("start", this.branches, null, null).addToList(null, cast this.branches);
        super.createNode("WallJumpGate", null, null, null).addBefore(n, null);
        n = super.createNode("Treasure", null, null, null).branchBetween("start", this.branches, null, null).addToList(null, cast this.branches);
        super.createNode("BreakableGroundGate", null, null, null).addBefore(n, null);
        this.buildHallways();
        var id: RoomNode = super.getId("end");
        super.createNode(null, "CastleExitLoot", null, null).set_parent(id);
        var userStory: tool.StoryManager = this.user.story;
        var var165: Null<Int> = (userStory.counters.exists("killedDookuBeast") ? userStory.counters.get("killedDookuBeast") : 0);
        if (var165 == 1) {
            var id2: RoomNode = super.getId("end");
            super.createExit("T_DookuArena", "CastleExitToDooku", null, null).set_parent(id2);
        }
        return this.nodes.get("start");
    }

    public function buildHallways(): Void {
        var numHallway2: Int = this.numHallway;
        for (i in 0...numHallway2) {
            var var7: Array<RoomNode>;
            var7 = ([] : Array<RoomNode>);
            for (var14 in this.all) {
                if (!var14.isInZBranch() && var14.parent != null && !var14.hasParentMetaGate(false)) {
                    var7.push(var14);
                }
            }
            var targets: Array<RoomNode>;
            targets = var7;
            var rooms: Array<RoomNode>;
            rooms = ([] : Array<RoomNode>);
            for (var55 in targets) {
                if (!var55.isParentOf(super.getId("end"), null) && var55 != super.getId("end")) {
                    continue;
                }
                rooms.push(var55);
            }
            var to: RoomNode = (rooms.length > 0 ? rooms[0] : this.rng.arraySplice((cast targets : Array<Dynamic>)));
            targets.remove(to);
            var e: RoomNode;
            e = super.createNode(null, "CastleZDoorRoom", null, "entrance" + i).addToList(cast this.zDoors, null);
            var rng3: Rand;
            rng3 = this.rng;
            var seed2: Float;
            seed2 = rng3.seed;
            var var77: Float;
            var77 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var77;
            var c: RoomNode;
            if (((Std.int(var77) & 1073741823) : Int) % 10007 / 10007.0 < 0.66) {
                e.addBefore(to, null);
            } else {
                c = super.createNode("Corridor", null, null, null).addBefore(to, null);
                e.set_parent(c);
            }
            rooms = ([] : Array<RoomNode>);
            for (var101 in targets) {
                if (!var101.isParentOf(super.getId("end"), null) && var101 != super.getId("end") && !super.getId("end").isParentOf(var101, null)) {
                    rooms.push(var101);
                }
            }
            if (rooms.length > 0) {
                to = rooms[0];
            } else {
                to = this.rng.arraySplice((cast targets : Array<Dynamic>));
            }
            targets.remove(to);
            var x: RoomNode;
            x = super.createNode(null, "CastleZDoorRoom", null, "exit" + i).addToList(cast this.zDoors, null);
            var rng4: Rand;
            rng4 = this.rng;
            var seed3: Float;
            seed3 = rng4.seed;
            var var138: Float;
            var138 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var138;
            if (((Std.int(var138) & 1073741823) : Int) % 10007 / 10007.0 < 0.66) {
                x.addBefore(to, null);
            } else {
                c = super.createNode("Corridor", null, null, null).addBefore(to, null);
                x.set_parent(c);
            }
            var rng2: Rand;
            rng2 = this.rng;
            var seed4: Float;
            seed4 = rng2.seed;
            var var159: Float;
            var159 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var159;
            if (((Std.int(var159) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
                this.createHallway(e, x);
            } else {
                this.createHallway(x, e);
            }
        }
    }

    public function createHallway(mainEntrance: RoomNode, mainExit: RoomNode): Void {
        var start: RoomNode = super.createNode(null, "CastleZDoorRoom", null, null);
        start.set_isZRoot(true);
        var end: RoomNode = super.createNode(null, "CastleZDoorRoom", null, null);
        end.addAfter(start, null);
        mainEntrance.addZChild(start, null);
        var id2: RoomNode = mainExit.struct.getId(end.uid);
        var mainExitStruct: level.LevelStruct = mainExit.struct;
        var zLinkId2: Int = mainExitStruct.zLinkId++;
        mainExit.zLinks.push({ id: zLinkId2, dest: id2, doorId: null, contentClue: null });
        id2.zLinks.push({ id: zLinkId2, dest: mainExit, doorId: null, contentClue: null });
        var biome: String = Castle.hallwayBiome.shift();
        Castle.hallwayBiome.push(biome);
        start.addGenData({ specificBiome: biome });
        if (biome != null) {
            switch (biome) {
                case "CastleAlchemy":
                    super.createNode(null, "CastleLandmarkAlchemy", null, "miniBoss2").addBetween(start.uid, end.uid, null).addToList(cast this.zBosses, null);
                case "CastleTorture":
                    super.createNode(null, "CastleLandmarkTorture", null, "miniBoss1").addBetween(start.uid, end.uid, null).addToList(cast this.zBosses, null);
                case "CastleVegan":
                    super.createNode(null, "CastleLandmarkVegan", null, "miniBoss0").addBetween(start.uid, end.uid, null).addToList(cast this.zBosses, null);
            }
        }
        super.createTeleportAfter(start, null);
        super.createTeleportBefore(end, null);
    }

    public override function buildSecondaryRooms(): Void {
        var metaList: RandList = new RandList(this.rng.random, (cast [7, 9, 8] : Array<Dynamic>));
        super.addRooms("Combat", null, metaList.draw(null), 1, "start", this.branches, null);
        super.addRooms("Combat", null, metaList.draw(null), 1, "start", this.branches, null);
        super.addRooms("Combat", null, 11, 1, "start", this.branches, null);
        super.addRooms("Combat", null, 12, 1, "start", this.branches, null);
        var r: RoomNode = null;
        for (r_it in this.zDoors) {
            r = r_it;
            super.createNode("Combat", null, 51, null).addBefore(r, null);
        }
        for (r in this.zBosses) {
            super.createNode("Combat", null, 51, null).addBefore(r, null);
            var rng2: Rand;
            rng2 = this.rng;
            var seed2: Float;
            seed2 = rng2.seed;
            var var96: Float;
            var96 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var96;
            if (((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0 < 0.75) {
                super.createNode("Combat", null, 51, null).addAfter(r, null);
            } else {
                super.createNode("Combat", null, 51, null).addBefore(r, null);
            }
        }
    }

    public override function buildTriggeredDoors(cRooms: Array<RoomNode>): Void {
    }

    public override function addTeleports(): Void {
        super.addTeleports();
        var filterFunc: ((RoomNode) -> Bool) = __anon_33525;
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (filterFunc(var10)) {
                var3.push(var10);
            }
        }
        var targets: Array<RoomNode> = var3;
        for (r in targets) {
            super.createTeleportAfter(r, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var filterFunc: ((RoomNode) -> Bool) = __anon_33526;
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (filterFunc(var10)) {
                targets.push(var10);
            }
        }
        super.createNode(null, "RoseKeyReward", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
    }

    public static function __anon_33525(r: RoomNode): Bool {
        var hasNoChildren: Bool = r.children.length == 0;
        var isFarFromTp: Bool = r.calcTypeDistance("Teleport", true) > 1;
        var isMainLevel: Bool = !r.isInZBranch();
        var isSpecialType: Bool = r.rType == "Special";
        var isCastleExitToDooku: Bool = r.forcedTemplate != null && r.forcedTemplate.id == "CastleExitToDooku";
        return (hasNoChildren && isFarFromTp && isMainLevel && !isSpecialType ? !isCastleExitToDooku : false);
    }

    public static function __anon_33526(r: RoomNode): Bool {
        var hasNoChildren: Bool = r.children.length == 0;
        var hasParent: Bool = r.parent != null;
        var isMainLevel: Bool = !r.isInZBranch();
        var spawnDistance: Bool = r.spawnDistance >= 4;
        var isSpecialType: Bool = r.rType == "Special";
        var isCastleExitToDooku: Bool = r.forcedTemplate != null && r.forcedTemplate.id == "CastleExitToDooku";
        return (hasNoChildren && hasParent && isMainLevel && spawnDistance && !isSpecialType ? !isCastleExitToDooku : false);
    }
}
