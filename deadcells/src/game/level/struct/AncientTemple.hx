// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class AncientTemple extends level.LevelStruct {
    public var branches: Array<String>;
    public var mainCombats: Array<RoomNode>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        this.mainCombats = ([] : Array<RoomNode>);
        this.branches = ([] : Array<String>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "AncientEntrance", null, "start");
        var createNode3: RoomNode = super.createNode("AncientTempleSwitch", null, 49, "end");
        createNode3.set_parent(createNode2);
        createNode3.addToList(null, cast this.branches);
        var n: RoomNode = null;
        for (n_it in super.addRooms("Combat", null, 49, 1, "start", "end", null)) {
            n = n_it;
            this.mainCombats.push(n);
        }
        for (n in super.addRooms("Combat", null, null, 2, "start", "end", null)) {
            this.mainCombats.push(n);
        }
        var cryptExit: RoomNode = super.createNode("TeleportGate", null, null, null);
        super.createExit("T_Crypt", null, null, "eCrypt").set_parent(cryptExit);
        this.createExitBranch(cryptExit);
        this.createExitBranch(super.createExit("T_ClockTower", null, null, "eClock"));
        var userStory: tool.StoryManager = this.user.story;
        var var80: Null<Int> = (userStory.counters.exists("giantKilled") ? userStory.counters.get("giantKilled") : 0);
        if (var80 == 1) {
            var rng2: Rand = this.rng;
            var var86: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var86;
            var r: RoomNode = (((Std.int(var86) & 1073741823) : Int) % 2 == 0 ? super.getId("eCrypt") : super.getId("eClock"));
            super.createRunicZDoor(null, super.createExit("T_Cavern", null, null, null), 2, null, 0, null, null).set_parent(r);
        }
        super.createNode("Shop", null, null, "shop1").addGenData({ forcedMerchantType: MerchantType.Weapons }).branchOrAddBetween(this.rng, "start", "eCrypt", 2);
        super.createNode("Shop", null, null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchOrAddBetween(this.rng, "start", "eClock", 2);
        super.createNode("Treasure", null, 49, null).branchOrAddBetween(this.rng, "start", "eCrypt", 2);
        var node: RoomNode = null;
        for (node_it in super.createCursedChestNodes(1.0)) {
            node = node_it;
            node.branchOrAddBetween(this.rng, "start", "eClock", 2);
        }
        for (node in super.createCursedChestNodes(0.1)) {
            node.branchOrAddBetween(this.rng, "start", "eCrypt", 2);
        }
        return this.nodes.get("start");
    }

    public function createExitBranch(end: RoomNode): Void {
        var start: RoomNode = this.rng.arraySplice((cast this.mainCombats : Array<Dynamic>));
        var rng2: Rand = this.rng;
        var var26: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var26;
        if (((Std.int(var26) & 1073741823) : Int) % 100 < 60) {
            super.createNode(null, "AncientCells", null, null).set_parent(start);
        }
        start = super.createCross(null).addAfter(start, null);
        var interRoom: RoomNode = super.createNode(null, "InterRoom", null, "inter_" + end.uid);
        interRoom.set_parent(start);
        end.addAfter(interRoom, null);
        end.addToList(null, cast this.branches);
        super.addRooms("Combat", null, 50, 2, interRoom.uid, ([end.uid] : Array<String>), null);
    }

    public override function buildSecondaryRooms(): Void {
        if (!this.user.itemMeta.hasPermanentItem("WallJumpKey")) {
            super.createNode("MetaWallJumpKey", null, 49, null).addBefore(null, "end");
        }
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var28 in this.all) {
            if (!var28.isInZBranch() && var28.spawnDistance > 2 && var28.parent != null) {
                rooms.push(var28);
            }
        }
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 2, null, null, null, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 3, null, null, null, rooms);
    }

    public override function addTeleports(): Void {
        for (b in this.branches) {
            super.createTeleportAfter(super.getId(b), null);
        }
        super.createTeleportAfter(super.getId("start"), null);
        var var26:Array<RoomNode> = [for (var29 in this.all) if (var29.rType == "ATInterRoom") var29];
        var r:RoomNode = null;
        for (r_it in var26) {
            r = r_it;
            super.createTeleportAfter(r, null);
        }
        var targets:Array<RoomNode> = [for (var48 in this.all) if (!var48.isInZBranch() && var48.parent != null && var48.hasParentType("ATInterRoom")) var48];
        targets.sort((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) >= 3) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function buildEssentialLoreRooms(): Void {
        var rooms = (cast (cast (Data.loreRoom.all)) : Array<Rows.LoreRoomRow>);
        var i = 0;
        while (i < rooms.length) {
            var r = rooms[i++];
            var var18: Bool;
            if (r.room == "PortableDoorLore" && this.canGenerateThisLoreRoom(r)) {
                var rng2: Rand;
                rng2 = this.rng;
                var var24: Float;
                var24 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var24;
                var18 = ((Std.int(var24) & 1073741823) : Int) % 10007 / 10007.0 < 0.36;
            } else {
                var18 = false;
            }
            if (var18) {
                super.addLoreRoom(r, null);
            }
        }
    }

    public override function canGenerateThisLoreRoom(lore: Rows.LoreRoomRow): Bool {
        return (lore.room != "PortableDoorLore" || pr.Game.ME == null || !pr.Game.ME.user.itemMeta.hasRevealedItem("PortableDoor")) && super.canGenerateThisLoreRoom(lore);
    }

    public override function finalize(): Void {
        super.finalize();
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (var10.parent != null && var10.children.length > 0 && var10.spawnDistance >= 3 && var10.rType == "Teleport" && var10.hasParentType("Teleport")) {
                targets.push(var10);
            }
        }
        var n: RoomNode = super.createNode(null, "AncientPit", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.createTeleportBefore(n, null);
    }
}
