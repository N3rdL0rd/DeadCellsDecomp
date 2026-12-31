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

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.zDoors = ([] : Array<RoomNode>);
        this.zBosses = ([] : Array<RoomNode>);
        var addGenData: RoomNode = super.createNode(null, "CastleEntrance", null, "start").addGenData({ specificBiome: "Castle" });
        super.createExit("T_Throne", "CastleExit", null, "end").set_parent(addGenData);
        this.numHallway = cast(this.lInfos.props.numHallway, Int);
        var hallwayBiome: Array<String> = ([] : Array<String>);
        for (b in (cast this.lInfos.specificSubBiome : Array<{ var biome: String; var zDoorColor: Int; }>).copy()) {
            hallwayBiome.push(b.biome);
        }
        Castle.hallwayBiome = hallwayBiome;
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
        var counter: Null<Int> = (userStory.counters.exists("killedDookuBeast") ? userStory.counters.get("killedDookuBeast") : 0);
        if (counter == 1) {
            var id2: RoomNode = super.getId("end");
            super.createExit("T_DookuArena", "CastleExitToDooku", null, null).set_parent(id2);
        }
        return this.nodes.get("start");
    }

    public function buildHallways(): Void {
        var self: Castle = this;
        for (i in 0...this.numHallway) {
            var roomNodes: Array<RoomNode>;
            roomNodes = ([] : Array<RoomNode>);
            for (item in this.all) {
                if (!item.isInZBranch() && item.parent != null && !item.hasParentMetaGate(false)) {
                    roomNodes.push(item);
                }
            }
            var targets: Array<RoomNode>;
            targets = roomNodes;
            var rooms: Array<RoomNode>;
            rooms = ([] : Array<RoomNode>);
            var targetsSource: Array<RoomNode> = roomNodes;
            for (item2 in targetsSource) {
                if (item2.isParentOf(self.getId("end"), null) || item2 == self.getId("end")) {
                    rooms.push(item2);
                }
            }
            var to: RoomNode = (rooms.length > 0 ? rooms[0] : this.rng.arraySplice((cast targets : Array<Dynamic>)));
            targets.remove(to);
            var e: RoomNode;
            e = super.createNode(null, "CastleZDoorRoom", null, "entrance" + i).addToList(cast this.zDoors, null);
            var rng3: Rand;
            rng3 = this.rng;
            var seed: Float;
            seed = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed;
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.66) {
                e.addBefore(to, null);
            } else {
                var c: RoomNode = super.createNode("Corridor", null, null, null).addBefore(to, null);
                e.set_parent(c);
            }
            rooms = ([] : Array<RoomNode>);
            var targetsSource2: Array<RoomNode> = targets;
            for (item3 in targetsSource2) {
                if (!item3.isParentOf(self.getId("end"), null) && item3 != self.getId("end") && !self.getId("end").isParentOf(item3, null)) {
                    rooms.push(item3);
                }
            }
            to = (rooms.length > 0 ? rooms[0] : this.rng.arraySplice((cast targets : Array<Dynamic>)));
            targets.remove(to);
            var x: RoomNode;
            x = super.createNode(null, "CastleZDoorRoom", null, "exit" + i).addToList(cast this.zDoors, null);
            var rng4: Rand;
            rng4 = this.rng;
            var seed2: Float;
            seed2 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = seed2;
            if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.66) {
                x.addBefore(to, null);
            } else {
                var c2: RoomNode = super.createNode("Corridor", null, null, null).addBefore(to, null);
                x.set_parent(c2);
            }
            var rng2: Rand;
            rng2 = this.rng;
            var seed3: Float;
            seed3 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed3;
            if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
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
        var zLinkId: Int = mainExitStruct.zLinkId++;
        mainExit.zLinks.push({ id: zLinkId, dest: id2, doorId: null, contentClue: null });
        id2.zLinks.push({ id: zLinkId, dest: mainExit, doorId: null, contentClue: null });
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
            var rng: Rand;
            rng = this.rng;
            var seed: Float;
            seed = rng.seed;
            var seed3: Float;
            seed3 = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed3;
            if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.75) {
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
        var filterFunc: ((RoomNode) -> Bool) = function(r: RoomNode): Bool {
            var hasNoChildren: Bool = r.children.length == 0;
            var isFarFromTp: Bool = r.calcTypeDistance("Teleport", true) > 1;
            var isMainLevel: Bool = !r.isInZBranch();
            var isSpecialType: Bool = r.rType == "Special";
            var isCastleExitToDooku: Bool = r.forcedTemplate != null && r.forcedTemplate.id == "CastleExitToDooku";
            return (hasNoChildren && isFarFromTp && isMainLevel && !isSpecialType ? !isCastleExitToDooku : false);
        };
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (filterFunc(item)) {
                roomNodes.push(item);
            }
        }
        var targets: Array<RoomNode> = roomNodes;
        for (r in targets) {
            super.createTeleportAfter(r, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var filterFunc: ((RoomNode) -> Bool) = function(r: RoomNode): Bool {
            var hasNoChildren: Bool = r.children.length == 0;
            var hasParent: Bool = r.parent != null;
            var isMainLevel: Bool = !r.isInZBranch();
            var spawnDistance: Bool = r.spawnDistance >= 4;
            var isSpecialType: Bool = r.rType == "Special";
            var isCastleExitToDooku: Bool = r.forcedTemplate != null && r.forcedTemplate.id == "CastleExitToDooku";
            return (hasNoChildren && hasParent && isMainLevel && spawnDistance && !isSpecialType ? !isCastleExitToDooku : false);
        };
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (filterFunc(item)) {
                targets.push(item);
            }
        }
        super.createNode(null, "RoseKeyReward", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
    }
}
