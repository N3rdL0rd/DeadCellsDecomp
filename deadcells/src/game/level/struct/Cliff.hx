// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;

class Cliff extends level.LevelStruct {
    public var branches: Array<{ var end: String; var start: String; }>;
    public var mainPath: Array<RoomNode>;
    public var loreHost: Array<RoomNode>;
    public var benchLoreHost: Array<RoomNode>;
    public var zDoorHost: Array<RoomNode>;
    public var verticalSpacers: Array<RoomNode>;

    public function new(user: User, level: Data.Level, rng: Rand) {
        this.verticalSpacers = ([] : Array<RoomNode>);
        this.zDoorHost = ([] : Array<RoomNode>);
        this.benchLoreHost = ([] : Array<RoomNode>);
        this.loreHost = ([] : Array<RoomNode>);
        this.mainPath = ([] : Array<RoomNode>);
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.branches = ([] : Array<{ var end: String; var start: String; }>);
        var current: RoomNode = super.createNode("Entrance", null, 96, "start");
        var i: Int = 0;
        while (i < 2) {
            var node: RoomNode = (i == 0 ? super.createNode(null, "CL_TransitionOutHigh", null, "startBorder" + i) : super.createNode("Combat", null, 97, "startBorder" + i));
            var addToList2: RoomNode = node.addToList(cast this.mainPath, null);
            var addToList3: RoomNode = addToList2.addToList(cast this.zDoorHost, null);
            var addFlag2: RoomNode = addToList3.addFlag(RoomFlag.Outside);
            var setConstraint2: RoomNode = addFlag2.setConstraint(LinkConstraint.RightOnly);
            var current4: RoomNode = setConstraint2.setChildPriority(100);
            current4.set_parent(current);
            current = super.createNode("Combat", null, 98, null).addToList(cast this.mainPath, null).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.RightOnly);
            current.set_parent(current4);
            var current2: RoomNode = super.createNode("Teleport", null, 98, null).addToList(cast this.mainPath, null).addToList(cast this.benchLoreHost, null).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.DownOnly);
            current2.set_parent(current);
            var current3: RoomNode = super.createNode("Combat", null, 98, null).addToList(cast this.mainPath, null).addToList(cast this.benchLoreHost, null).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.DownOnly);
            current3.set_parent(current2);
            var group: Null<Int> = 97;
            var str: String = Std.string(i);
            var str2: String = "endBorder" + str;
            var createNode: RoomNode = super.createNode("Combat", null, group, str2);
            var addToList4: RoomNode = createNode.addToList(cast this.mainPath, null);
            var setChildPriority: RoomNode = addToList4.setChildPriority(100);
            var addFlag3: RoomNode = setChildPriority.addFlag(RoomFlag.Outside);
            var setConstraint3: RoomNode = addFlag3.setConstraint(LinkConstraint.LeftOnly);
            setConstraint3.set_parent(current3);
            current = setConstraint3;
            if (i >= 1) {
                this.branches.push({ start: "endBorder" + (i - 1), end: "startBorder" + i });
            }
            i++;
        }
        var setConstraint4: RoomNode = super.createNode("Combat", null, 97, "startBorder" + i).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.RightOnly);
        setConstraint4.set_parent(current);
        var setConstraint5: RoomNode = super.createNode("Combat", null, 98, null).addFlag(RoomFlag.Outside).setChildPriority(100).setConstraint(LinkConstraint.RightOnly);
        setConstraint5.set_parent(setConstraint4);
        super.createExit("T_GardenerStage", "CL_ExitGardener", null, "exit").setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.RightOnly).set_parent(setConstraint5);
        this.branches.push({ start: "endBorder" + (i - 1), end: "startBorder" + i });
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
		super.createNode("Combat", null, 1, null).addToList(cast this.mainPath, null).addToList(cast this.zDoorHost, null).setChildPriority(100).setConstraint(LinkConstraint.RightOnly).addBetween("start", (["startBorder0"] : Array<String>), null);
		var countBranch: Int = 0;
		for (branch in this.branches) {
			countBranch++;
			var nameTurnRoom = "turn" + countBranch;
			var turnRoom = super.createNode("Corridor", null, 96, nameTurnRoom).addToList(cast this.mainPath, null).addToList(cast this.zDoorHost, null).setChildPriority(100).addToList(cast this.verticalSpacers, null).setConstraint(LinkConstraint.LeftOnly).addBetween(branch.start, ([branch.end] : Array<String>), null);
			super.createNode("Combat", null, 1, null).addToList(cast this.mainPath, null).addToList(cast this.zDoorHost, null).setChildPriority(100).setConstraint(LinkConstraint.LeftOnly).addGenData({ isCliffPath: true }).addBetween(branch.start, ([nameTurnRoom] : Array<String>), null);
			super.createNode("Combat", null, 1, null).addToList(cast this.mainPath, null).addToList(cast this.zDoorHost, null).addToList(cast this.loreHost, null).setChildPriority(100).setConstraint(LinkConstraint.RightOnly).addGenData({ isCliffPath: true }).addBetween(nameTurnRoom, ([branch.end] : Array<String>), null);
		}
		this.addInside(super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Actives }).addToList(cast this.zDoorHost, null));
		this.addInside(super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }).addToList(cast this.zDoorHost, null));
		this.addInside(super.createNode("Treasure", null, null, null).addToList(cast this.zDoorHost, null));
		this.addInside(super.createNode("CellTreasure", null, null, null).addToList(cast this.zDoorHost, null));
		for (node in super.createCursedChestNodes(0.1)) {
			this.addInside(node.addToList(cast this.zDoorHost, null));
		}
		if (!this.user.itemMeta.hasRevealedItem("BubbleShieldPower")) {
			this.createCliffEnigma();
		}
	}

    public function createCliffEnigma(): Void {
        var self = this;
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.zDoorHost : Array<RoomNode>));
        dh.remove(function(element1) return element1.parent == null || element1.parent.rType == "GenericZDoor");
        dh.score(function(element2) {
            element2;
            return self.rng.rand();
        });
        var parent: RoomNode = dh.getBest();
        var entrance: RoomNode = this.createNode(null, "CL_Enigma", null, null).addBefore(parent, null).addGenData({ zDoorType: ZDoorType.CliffEnigma });
        var exit: RoomNode = this.createNode("GenericZDoor", null, null, null);
        this.createNode(null, "CL_EnigmaReward", null, null).set_parent(exit);
        entrance.addZChild(exit, null);
    }

    public function addInside(roomNode: RoomNode): Void {
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.verticalSpacers : Array<RoomNode>));
        dh.remove(function(element1) return element1.children.length >= 4);
        dh.score(function(element2) return -element2.children.length);
        dh.score(function(element3) {
            element3;
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
        });
        var parent: RoomNode = dh.getBest();
        if (parent != null) {
            roomNode.set_parent(parent).addToList(cast this.loreHost, null);
        }
        roomNode.setConstraint(LinkConstraint.NeverRight);
    }

    public override function createTeleportBefore(ref: RoomNode, group: Null<Int>): RoomNode {
        if (ref.parent.group == 98 || ref.parent.group == 97 && ref.parentLinkConstraint == LinkConstraint.RightOnly || ref.parent.forcedTemplate != null && ref.parent.forcedTemplate.id == Data.RoomKind.CL_TransitionOutHigh) {
            group = 98;
        }
        var n: RoomNode = super.createNode("Teleport", null, group, null);
        if (group == 98) {
            n.addFlag(RoomFlag.Outside);
        }
        n.setConstraint(ref.parentLinkConstraint);
        return n.addBefore(ref, null);
    }

    public override function addLoreRoom(lore: Data.LoreRoom, overrideStructMode: Null<Int>): Void {
        var structMode: Null<Int> = (overrideStructMode == null ? lore.structMode.toInt() : overrideStructMode);
        var target: RoomNode;
        var lr: RoomNode;
        if (lore.roomId == Data.RoomKind.CliffGardenerBench) {
            target = this.rng.arrayPick(cast this.benchLoreHost);
            if (target == null) {
                throw 'No target for lore room ${lore.roomId.toString()} in ${this.lInfos.id.toString()}';
            }
            lr = super.createNode(null, lore.roomId.toString(), null, null);
            lr.addBefore(target, null).addFlag(RoomFlag.Outside);
        } else {
            if (structMode == 2) {
                target = this.rng.arrayPick(cast this.zDoorHost);
                if (target == null) {
                    throw 'No target for lore room ${lore.roomId.toString()} in ${this.lInfos.id.toString()}';
                }
                lr = super.createNode(null, lore.roomId.toString(), null, null);
                if (lore.roomId == Data.RoomKind.CliffBoatext) {
                    lr.addFlag(RoomFlag.Outside);
                }
                var entrance: RoomNode;
                entrance = super.createNode("GenericZDoor", null, null, null).addBefore(target, null);
                var exit: RoomNode;
                exit = super.createNode("GenericZDoor", null, null, null);
                lr.set_parent(exit);
                entrance.addZChild(exit, null);
            } else {
                var group: Int;
                group = lore.room.group.toInt();
                if (group == 52 && structMode != 1) {
                    var lr: RoomNode;
                    lr = super.createNode(null, lore.roomId.toString(), null, null);
                    this.addInside(lr);
                    if (lr.parent == null) {
                        super.addLoreRoom(lore, overrideStructMode);
                    }
                } else {
                    super.addLoreRoom(lore, overrideStructMode);
                }
            }
        }
    }
}
