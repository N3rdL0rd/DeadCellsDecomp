// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;

class Astrolab extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, 55, "start");
        var createNode3: RoomNode = super.createNode(null, "ALTowerBase", null, "towerBase");
        createNode3.set_parent(createNode2);
        super.createExit("T_Observatory", "ALTowerTop", null, "towerTop").set_parent(createNode3);
        super.getId("towerTop").childPriority = 2;
        var r: RoomNode = super.createNode(null, "ALTowerBottom", null, "towerBottom");
        r.childPriority = 2;
        r.set_parent(super.getId("towerBase"));
        this.createAstrolabBranch(super.createNode(null, "ALKeyA", null, null)).addBetween("start", "towerBase", null);
        this.createAstrolabBranch(super.createNode(null, "ALKeyB", null, null)).addBetween("start", "towerBase", null);
        var nativeArray: hl.NativeArray<RoomNode> = new hl.NativeArray<RoomNode>(3);
        var createNode4: RoomNode = super.createNode("Shop", null, null, null);
        nativeArray[0] = createNode4.addGenData(cast { forcedMerchantType: MerchantType.Heals });
        nativeArray[1] = super.createNode("Shop", null, null, null);
        nativeArray[2] = super.createNode("Treasure", null, null, null);
        var pois: Array<RoomNode> = cast hl.types.ArrayObj.alloc(nativeArray);
        this.createAstrolabBranch(this.rng.arraySplice((cast pois : Array<Dynamic>))).addBetween("start", "towerBase", null);
        var base: RoomNode = super.getId("towerBase");
        var branches: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null && item.children.length == 0 && !item.hasParent(base, true)) {
                branches.push(item);
            }
        }
        (this.rng.arraySplice((cast pois : Array<Dynamic>)) : RoomNode).addBefore(this.rng.arraySplice((cast branches : Array<Dynamic>)), null);
        (this.rng.arraySplice((cast pois : Array<Dynamic>)) : RoomNode).addBefore(this.rng.arraySplice((cast branches : Array<Dynamic>)), null);
        return this.nodes.get("start");
    }

    public function createAstrolabBranch(content: RoomNode): RoomNode {
        var cross: RoomNode = super.createNode("Combat", null, null, null);
        content.set_parent(cross);
        return cross;
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        var base: RoomNode = super.getId("towerBase");
        super.createNode("Combat", null, 58, null).addBefore(super.getId("towerBottom"), null);
        super.createNode("Combat", null, 58, null).addBefore(super.getId("towerBottom"), null);
        super.createNode("Combat", null, 58, null).addBefore(super.getId("towerBottom"), null);
        var branches: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null && item.children.length == 0 && !item.hasParent(base, null)) {
                branches.push(item);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.parent != null && item2.spawnDistance >= 2 && item2.isParentOf(base, false)) {
                targets.push(item2);
            }
        }
        super.createNode(null, "ALSecret", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
    }

    public override function addTeleports(): Void {
        var astrolab: Astrolab = this;
        var base: RoomNode = super.getId("towerBase");
        var top: RoomNode = super.getId("towerTop");
        var bottom: RoomNode = super.getId("towerBottom");
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.rType == "Corridor" && item.isParentOf(base, null)) {
                roomNodes.push(item);
            }
        }
        for (r in roomNodes) {
            r.rType = "Teleport";
        }
        for (r in this.all.copy()) {
            if (r.parent != null && !r.isParentOf(base, true) && r.parent.isParentOf(base, null)) {
                super.createNode("Teleport", null, 59, null).addBefore(r, null);
            }
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.parent != null && !astrolab.isTower(item2) && item2.children.length > 0) {
                roomNodes2.push(item2);
            }
        }
        var targets: Array<RoomNode> = roomNodes2;
        targets.sort(function(a: RoomNode, b: RoomNode): Int {
            return Reflect.compare(a.spawnDistance, b.spawnDistance);
        });
        for (r in targets) {
            if (r.parentDistanceType("Teleport", true) > 2) {
                super.createTeleportBefore(r, 55);
            }
        }
        var roomNodes3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (!item3.isInZBranch() && !astrolab.isTower(item3) && item3.children.length == 0 && item3.calcTypeDistance("Teleport", true) > 1) {
                roomNodes3.push(item3);
            }
        }
        targets = roomNodes3;
        for (r in targets) {
            super.createTeleportAfter(r, 55);
        }
        var roomNodes4: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item4 in this.all) {
            if (astrolab.isTower(item4) && !item4.isParentOf(top, true)) {
                roomNodes4.push(item4);
            }
        }
        var towers: Array<RoomNode> = roomNodes4;
        super.createTeleportBefore(bottom, 58);
        for (r in towers) {
            if (r.parent.rType != "Teleport" && r.calcTypeDistance("Teleport", true) > 1) {
                super.createTeleportBefore(r, 58);
            }
        }
    }

    public function isTower(r: RoomNode): Bool {
        return !r.isInZBranch() && r.group == 58;
    }

    public override function finalize(): Void {
        super.finalize();
        var top: RoomNode = super.getId("towerTop");
        var base: RoomNode = super.getId("towerBase");
        super.getId("start").addFlag(RoomFlag.ForceCollExtBottom);
        for (r in this.all) {
            if (r.isInZBranch()) {
                continue;
            }
            if (r.group == 1) {
                r.group = 55;
            }
            r.addFlag(RoomFlag.Outside);
        }
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        return !r.hasParent(super.getId("towerBase"), null);
    }
}
