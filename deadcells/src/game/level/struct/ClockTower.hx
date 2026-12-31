// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class ClockTower extends level.LevelStruct {
    public var importants: Array<String>;
    public var crosses: Array<RoomNode>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.crosses = ([] : Array<RoomNode>);
        this.importants = ([] : Array<String>);
        var createNode: RoomNode = this.createNode(null, "ClockTowerEntrance", null, "start");
        super.createExit("T_TopClockTower", "ClockTowerExit", null, "exit").set_parent(createNode);
        this.createNode("Corridor", null, null, null).addBefore(null, "exit").addToList(cast this.crosses, null);
        this.createNode("Corridor", null, null, null).addBefore(null, "exit").addToList(cast this.crosses, null);
        this.createNode("Corridor", null, null, null).addBefore(null, "exit").addToList(cast this.crosses, null);
        this.addInBranch(this.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Actives }).addToList(null, cast this.importants));
        this.addInBranch(this.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }).addToList(null, cast this.importants));
        this.addInBranch(this.createNode("Treasure", null, null, null).addToList(null, cast this.importants));
        this.addInBranch(this.createNode("CellTreasure", null, null, null).addToList(null, cast this.importants));
        for (node in super.createCursedChestNodes(0.1)) {
            this.addInBranch(node.addToList(null, cast this.importants));
        }
        var exit: RoomNode = super.getId("exit");
        var deadEnds: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.children.length == 0 && item != exit) {
                deadEnds.push(item);
            }
        }
        this.createNode(null, "CT_Key", null, null).addAfter(this.rng.arrayPick((cast deadEnds : Array<Dynamic>)), null);
        return this.nodes.get("start");
    }

    public override function addLoreRoom(lore: Rows.LoreRoomRow, overrideStructMode: Null<Int>): Void {
        super.addLoreRoom(lore, 2);
    }

    public function addInBranch(n: RoomNode): Void {
        var exit: RoomNode = super.getId("exit");
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.crosses : Array<RoomNode>));
        dh.score(function(element1) {
            element1;
            var owner = this.rng;
            var seed: Float = (owner.seed * 16807.0) % 2147483647.0;
            owner.seed = seed;
            return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
        });
        dh.score(function(element2) return -element2.countChildrenRec((var1) -> !var1.isParentOf(exit, null)));
        var cross: RoomNode = dh.getBest();
        if (cross.children.length <= 1) {
            n.set_parent(cross);
        } else {
            var exit1: RoomNode = super.getId("exit");
            for (c in cross.children) {
                if (c != exit1 && !c.isParentOf(exit1, null)) {
                    var rng: Rand = this.rng;
                    var seed2: Float = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed2;
                    if (((Std.int(seed2) & 1073741823) : Int) % 2 == 0) {
                        n.addBefore(c, null);
                    } else {
                        n.addAfter(c, null);
                    }
                    break;
                }
            }
        }
    }

    public override function buildSecondaryRooms(): Void {
        var exit: RoomNode = super.getId("exit");
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && !item.isParentOf(exit, null)) {
                branchRooms.push(item);
            }
        }
        var all: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (item2.parent != null && !item2.isInZBranch() && item2.calcDistanceCond((var0) -> var0.forcedTemplate != null && var0.forcedTemplate.id == "CT_VSpacer", true) > 3) {
                all.push(item2);
            }
        }
        if (all.length > 0) {
            this.createNode(null, "CT_VSpacer", null, null).addBefore(this.rng.arrayPick((cast all : Array<Dynamic>)), null);
        }
        all = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (item3.parent != null && !item3.isInZBranch() && item3.calcDistanceCond((var0) -> var0.forcedTemplate != null && var0.forcedTemplate.id == "CT_VSpacer", true) > 3) {
                all.push(item3);
            }
        }
        if (all.length > 0) {
            this.createNode(null, "CT_VSpacer", null, null).addBefore(this.rng.arrayPick((cast all : Array<Dynamic>)), null);
        }
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item4 in this.all) {
            if (item4.parent != null && !item4.isInZBranch() && item4.spawnDistance >= 3) {
                targets.push(item4);
            }
        }
        this.createNode(null, "CT_BellTreasure", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.addRooms("Combat", null, 46, 3, "start", "exit", null);
        for (r1 in this.importants) {
            this.createNode("Combat", null, 46, null).addBefore(null, r1);
        }
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item5 in this.all) {
            if (!item5.isInZBranch() && item5 != exit && item5.parent != null && !item5.isParentOf(exit, null) && item5.parent.isParentOf(exit, null)) {
                roomNodes.push(item5);
            }
        }
        var branchFirstRooms: Array<RoomNode> = roomNodes;
        var n: RoomNode = this.rng.arraySplice((cast branchFirstRooms : Array<Dynamic>));
        var t: RoomNode = this.createNode(null, "CT_TeleportDoor", null, null).addBefore(n, null);
        this.createNode("Combat", null, 46, null).addAfter(t, null);
        n = this.rng.arraySplice((cast branchFirstRooms : Array<Dynamic>));
        t = this.createNode(null, "CT_TeleportDoor", null, null).addBefore(n, null);
        this.createNode("Combat", null, 46, null).addAfter(t, null);
        for (r in branchFirstRooms) {
            this.createNode(null, "CT_BranchClue", null, null).addBefore(r, null);
        }
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item6 in this.all) {
            if (!item6.isInZBranch() && item6.spawnDistance > 2 && item6.rType == "Combat" && item6.parent.rType == "Combat") {
                rooms.push(item6);
            }
        }
        super.createRunicZDoor(null, this.createNode("Shop", null, null, null), 1, null, null, null, rooms);
        super.createRunicZDoor(null, this.createNode("CellTreasure", null, null, null), 2, null, null, null, rooms);
        super.createRunicZDoor(null, this.createNode("Treasure", null, null, null), 3, null, null, null, rooms);
    }

    public override function addTeleports(): Void {
    }

    public override function getInsideLoreRoomSpot(): RoomNode {
        var rng: Rand = this.rng;
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.flags & 8 == 0 && item.parent != null && item.parent.rType != "Teleport" && item.spawnDistance >= 3) {
                roomNodes.push(item);
            }
        }
        return rng.arrayPick((cast roomNodes : Array<Dynamic>));
    }

    public override function createNode(type: String, templateId: String, group: Null<Int>, id: String): RoomNode {
        if (type == "GenericZDoor") {
            group = 46;
        }
        return super.createNode(type, templateId, group, id);
    }

    public override function finalize(): Void {
        var exit: RoomNode = super.getId("exit");
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.rType == "SubTeleport") {
                roomNodes.push(item);
            }
        }
        var teleports: Array<RoomNode> = roomNodes;
        for (n in teleports) {
            var targets: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item2 in this.all) {
                if (!item2.isInZBranch() && item2.rType == "Combat" && item2.hasParent(n, null)) {
                    targets.push(item2);
                }
            }
            var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast targets : Array<RoomNode>));
            dh.score(function(element1) {
                element1;
                var owner = this.rng;
                var seed: Float = (owner.seed * 16807.0) % 2147483647.0;
                owner.seed = seed;
                return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
            });
            dh.score(function(element2) {
                var n2: Int = element2.spawnDistance - n.spawnDistance;
                return n2 >= 3 ? -10.0 : (n2 >= 2 ? 0.0 : 10.0);
            });
            n.subTeleportTo = dh.getBest();
        }
        var r: RoomNode;
        var r: RoomNode;
        for (r_it in this.all) {
            r = r_it;
            if (r.children.length == 1 && r.parent != null) {
                r.children[0].setConstraint(LinkConstraint.UpOnly);
            }
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (!item3.isInZBranch() && item3.children.length > 1) {
                roomNodes2.push(item3);
            }
        }
        var crosses: Array<RoomNode> = roomNodes2;
        r = this.rng.arraySplice((cast crosses : Array<Dynamic>));
        var upDone: Bool = false;
        var c: RoomNode;
        for (c_it in (cast r.children : Array<RoomNode>)) {
            c = c_it;
            if (!(c != exit && !c.isParentOf(exit, null))) {
                c.setConstraint(LinkConstraint.HorizontalOnly);
            } else {
                if (upDone) {
                    c.setConstraint(LinkConstraint.HorizontalOnly);
                } else {
                    c.setConstraint(LinkConstraint.UpOnly);
                    upDone = true;
                }
            }
        }
        var r1: RoomNode;
        for (r1_it in crosses) {
            r1 = r1_it;
            for (c in r1.children) {
                if (c != exit && !c.isParentOf(exit, null)) {
                    c.setConstraint(LinkConstraint.HorizontalOnly);
                } else {
                    c.setConstraint(LinkConstraint.UpOnly);
                }
            }
        }
        var roomNodes3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item4 in this.all) {
            if (!item4.isInZBranch()) {
                roomNodes3.push(item4);
            }
        }
        var towerRooms: Array<RoomNode> = roomNodes3;
        var r1: RoomNode;
        for (r1_it in towerRooms.copy()) {
            r1 = r1_it;
            if (r1.parentLinkConstraint == LinkConstraint.HorizontalOnly) {
                this.createNode("Teleport", null, 47, null).setConstraint(LinkConstraint.HorizontalOnly).addBefore(r1, null);
            }
        }
        var r1: RoomNode;
        for (r1_it in towerRooms) {
            r1 = r1_it;
            if (r1.isParentOf(exit, null)) {
                r1.childPriority = 1;
            }
        }
        var r1: RoomNode;
        for (r1_it in towerRooms.copy()) {
            r1 = r1_it;
            if (r1.children.length == 0 && r1 != exit) {
                super.createTeleportAfter(r1, null);
            }
        }
        for (r1 in towerRooms.copy()) {
            if (r1.parent != null && r1.calcTypeDistance("Teleport", true) > 2) {
                super.createTeleportBefore(r1, null).setConstraint(LinkConstraint.UpOnly);
            }
        }
        this.createNode(null, "CT_VSpacer", null, null).addAfter(null, "start");
    }
}
