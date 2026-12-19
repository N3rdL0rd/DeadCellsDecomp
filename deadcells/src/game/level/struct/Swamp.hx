// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Swamp extends level.LevelStruct {
    public var trees: Array<RoomNode>;
    public var treeIds: Array<Int>;
    public var exitTreeId: Int;
    public var branchCrosses: haxe.ds.IntMap<Array<Dynamic>>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.addCorridorsBeforeRunicZDoors = false;
        var first: RoomNode = super.createNode(null, "SwEntrance", null, null);
        super.createNode(null, "SwEntranceTransition", null, "start").addFlag(RoomFlag.Outside).set_parent(first);
        this.trees = ([] : Array<RoomNode>);
        var tpl: String = "SwToUpCorridor0";
        this.trees.push(super.createNode(null, tpl, null, "tree" + 0).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly).addAfter(null, "start"));
        tpl = "SwToUpCorridor2";
        this.trees.push(super.createNode(null, tpl, null, "tree" + 1).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly).addAfter(null, "start"));
        tpl = "SwToUpCorridor1";
        this.trees.push(super.createNode(null, tpl, null, "tree" + 2).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly).addAfter(null, "start"));
        for (tree in this.trees) {
            super.createNode("Combat", null, 71, null).addFlag(RoomFlag.Outside).addBefore(tree, null);
        }
        var buildBigTree: ((Int) -> RoomNode) = function(id: Int): RoomNode {
        var tree: RoomNode = this.trees[id];
        tree.setConstraint(LinkConstraint.DownOnly);
        var tp: RoomNode = tree.parent;
        tp.rType = "Teleport";
        tp.group = 73;
        tp.flags = tp.flags & -9;
        tp.setConstraint(LinkConstraint.LeftOnly);
        this.createNode("Combat", null, 73, "treeCross" + (id + 1)).setConstraint(LinkConstraint.UpOnly).addBefore(tp, null);
        return this.createNode("Combat", null, 73, "treeCross" + id).setConstraint(LinkConstraint.LeftOnly).addAfter(tp, null);
    };
        buildBigTree(1);
        var var26: Array<Int> = ([] : Array<Int>);
        var treesLength: Int = this.trees.length;
        for (i in 0...treesLength) {
            var26.push(i);
        }
        this.treeIds = var26;
        this.branchCrosses = new haxe.ds.IntMap<Array<Dynamic>>();
        var rng2: Rand = this.rng;
        var var98: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var98;
        this.exitTreeId = ((Std.int(var98) & 1073741823) : Int) % 2;
        this.createBranch(super.createExit("T_SwampHeart", null, null, "exit"), this.exitTreeId);
        var node: RoomNode = null;
        for (node_it in super.createCursedChestNodes(1.0)) {
            node = node_it;
            this.createBranch(node);
        }
        this.createBranch(super.createNode("Shop", null, null, null));
        var chestNodes: Array<RoomNode> = super.createCursedChestNodes(0.1);
        if (chestNodes.length == 0) {
            chestNodes.push(super.createNode("Treasure", null, null, null));
        }
        for (node in chestNodes) {
            node.set_parent(super.createNode("BreakableGroundGate", null, null, null));
            this.createBranch(node.parent);
        }
        return first;
    }

    public function getEnds(node: RoomNode, ends: Array<String>, checkAnyway: Bool = false): Void {
        var childrenLength: Int = node.children.length;
        var child: RoomNode;
        switch (childrenLength) {
            case 0:
                ends.push(node.uid);
            case 1:
                child = node.children[0];
                if (child.rType == "Teleport") {
                    ends.push(node.uid);
                } else {
                    this.getEnds(child, ends);
                }
            default:
                if (checkAnyway) {
                    var var15: Int;
                    var15 = 0;
                    var nodeChildren: Array<RoomNode>;
                    nodeChildren = cast node.children;
                    while (true) {
                        if (var15 >= nodeChildren.length) {
                            break;
                        }
                        child = nodeChildren[var15];
                        var15++;
                        this.getEnds(child, ends);
                    }
                }
        }
    }

    public function createBranch(room: RoomNode, treeId: Int = -1): Void {
        if (treeId < 0) {
            if (this.treeIds.length == 0) {
                var rng2: Rand;
                rng2 = this.rng;
                var var39: Float;
                var39 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var39;
                treeId = 1 + ((Std.int(var39) & 1073741823) : Int) % 2;
            } else {
                treeId = cast(this.rng.arraySplice((cast this.treeIds : Array<Dynamic>)), Int);
            }
        } else {
            this.treeIds.remove(treeId);
        }
        var cross: RoomNode;
        if (this.branchCrosses.get(treeId) != null) {
            cross = this.rng.arrayPick((cast this.branchCrosses.get(treeId) : Array<Dynamic>));
            var ends: Array<String> = ([] : Array<String>);
            this.getEnds(cross, ends, true);
            room.branchBetween(cross.uid, ends, null, null);
            (this.branchCrosses.get(treeId) : Array<Dynamic>).push(room.parent);
            if (ends.length <= 1) {
                (this.branchCrosses.get(treeId) : Array<Dynamic>).remove(cross);
            }
        } else {
            var treeTop: RoomNode;
            if (this.nodes.exists("treeTop" + treeId)) {
                treeTop = super.getId("treeTop" + treeId);
                var rng3: Rand;
                rng3 = this.rng;
                var var74: Array<RoomNode>;
                var74 = ([] : Array<RoomNode>);
                for (var78 in this.all) {
                    if (var78.children.length == 0 && !var78.isInZBranch() && treeTop.isParentOf(var78, null)) {
                        var74.push(var78);
                    }
                }
                var branch: RoomNode;
                branch = rng3.arrayPick((cast var74 : Array<Dynamic>));
                while (true) {
                    if (branch.rType != "Exit" && branch.group != 52 || branch.parent == treeTop) {
                        break;
                    }
                    branch = branch.parent;
                }
                cross = super.createNode("Corridor", null, 1, null);
                cross.addBetween(treeTop.uid, branch.uid, null);
                room.set_parent(cross);
                if (cross.parent == treeTop) {
                    var var34: LinkConstraint;
                    if (treeId % 2 != 1 && treeId != 0) {
                        var34 = LinkConstraint.RightOnly;
                    } else {
                        var34 = LinkConstraint.LeftOnly;
                    }
                    cross.setConstraint(var34);
                } else {
                    cross.setConstraint(LinkConstraint.NeverDown);
                }
                var var108: Array<RoomNode>;
                var108 = [cross];
                this.branchCrosses.set(treeId, var108);
            } else {
                cross = super.createNode("Combat", null, 73, "treeTop" + treeId).setConstraint(LinkConstraint.UpOnly);
                var addAfter2: RoomNode;
                addAfter2 = room.addAfter(cross, null);
                var var122: LinkConstraint;
                if (treeId % 2 != 1 && treeId != 0) {
                    var122 = LinkConstraint.RightOnly;
                } else {
                    var122 = LinkConstraint.LeftOnly;
                }
                addAfter2.setConstraint(var122);
                var treeCross: RoomNode;
                if (treeId > 0) {
                    treeCross = super.getId("treeCross" + treeId);
                } else {
                    treeCross = this.trees[treeId];
                }
                cross.set_parent(treeCross);
            }
        }
    }

    public override function buildSecondaryRooms(): Void {
        var ids: Array<Int> = ([] : Array<Int>);
        var i1: Int = 0;
        var i: Int;
        var var11: Int;
        while (i1 < 4) {
            i1++;
            var treeTop: RoomNode;
            if (ids.length == 0) {
                var var7: Array<Int> = ([] : Array<Int>);
                var treesLength: Int = this.trees.length;
                for (i in 0...treesLength) {
                    var nodes2: haxe.ds.StringMap<RoomNode>;
                    nodes2 = this.nodes;
                    var11 = i;
                    var var15: hl.Ref<Int>;
                    var15 = new hl.Ref(var11);
                    var var47: hl.Bytes;
                    var47 = Native.n6267_itos(var11, var15);
                    var var48: String;
                    var48 = "treeTop" + (@:privateAccess String.__alloc__(var47, var11));
                    if (nodes2.exists(var48)) {
                        var11 = var7.push(i);
                    }
                }
                ids = var7;
            }
            var id: Null<Int> = this.rng.arraySplice((cast ids : Array<Dynamic>));
            var var50: String;
            if (id == null) {
                var50 = null;
            } else {
                var50 = Std.string(id);
            }
            treeTop = super.getId("treeTop" + var50);
            var rng3: Rand = this.rng;
            var var54: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var27 in this.all) {
                if (var27.children.length == 0 && treeTop.isParentOf(var27, null)) {
                    var54.push(var27);
                }
            }
            var arrayPick2: Dynamic = rng3.arrayPick((cast var54 : Array<Dynamic>));
            var branch: RoomNode = arrayPick2;
            var createNode2: RoomNode = super.createNode("Combat", null, 1, null);
            var branchUid: String = branch.uid;
            var room: RoomNode;
            room = createNode2.addBetween(treeTop.uid, branch.uid, null);
            if (room.parent == treeTop) {
                var var33: LinkConstraint;
                if ((cast(id, Int) : Int) % 2 != 1 && id != 0) {
                    var33 = LinkConstraint.RightOnly;
                } else {
                    var33 = LinkConstraint.LeftOnly;
                }
                room.setConstraint(var33);
            }
        }
        var count: Int;
        if (this.treeIds.length > 0) {
            count = 2;
        } else {
            var rng4: Rand = this.rng;
            var var83: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var83;
            count = 1 + ((Std.int(var83) & 1073741823) : Int) % 2;
        }
        i = 0;
        while (i < count) {
            i++;
            this.createBranch(super.createNode("Combat", null, null, null));
        }
        var rng5: Rand = this.rng;
        var var101: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var101;
        if (((Std.int(var101) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
            var rng2: Rand = this.rng;
            var var113: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var118 in this.all) {
                if (var118.rType == "Combat" && var118.group == 1 && var118.children.length > 0) {
                    var113.push(var118);
                }
            }
            (rng2.arrayPick((cast var113 : Array<Dynamic>)) : RoomNode).group = 11;
        }
        var treesLength2: Int = this.trees.length;
        for (i in 0...treesLength2) {
            var11 = 2;
            var var136: Int;
            var136 = i % var11;
            var11 = 1;
            if (var136 == var11) {
                super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addBefore(this.trees[i], null);
                super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addBefore(this.trees[i], null);
                super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addBefore(this.trees[i], null);
            }
        }
        var treesLength3: Int = this.trees.length;
        for (i in 0...treesLength3) {
            var11 = 2;
            var var182: Int;
            var182 = i % var11;
            var11 = 0;
            if (var182 == var11) {
                super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addAfter(this.trees[i], null);
            }
        }
    }

    public override function addTeleports(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (var10.children.length == 0) {
                var1.push(var10);
            }
        }
        var branches: Array<RoomNode> = var1;
        var room: RoomNode = null;
        for (room_it in branches) {
            room = room_it;
            var tp: RoomNode;
            tp = super.createNode("Teleport", null, null, null);
            var var18: ((RoomNode, String) -> RoomNode);
            if (room.rType == "Combat") {
                var18 = tp.addAfter;
            } else {
                var18 = tp.addBefore;
            }
            var18(room, null);
            if (room.parentLinkConstraint != LinkConstraint.LeftOnly && room.parentLinkConstraint != LinkConstraint.RightOnly) {
                continue;
            }
            tp.setConstraint(room.parentLinkConstraint);
        }
        var var44: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var48 in this.all) {
            if (var48.rType == "Corridor" && var48.group == 1 && var48.children.length > 1) {
                var44.push(var48);
            }
        }
        var crosses: Array<RoomNode> = var44;
        for (room in crosses) {
            room.rType = (room.calcTypeDistance("Teleport", false) >= 2 ? "Teleport" : "Combat");
        }
    }

    public override function finalize(): Void {
        var parent: RoomNode;
        for (r in this.all) {
            if (r.children.length == 0 && r.parent.group != 73) {
                r.setConstraint(LinkConstraint.NeverDown);
                parent = r.parent;
                while (parent != null) {
                    if (parent.parent == null || parent.parent.group == 73) {
                        break;
                    }
                    parent.setConstraint(LinkConstraint.NeverDown);
                    parent = parent.parent;
                }
            }
        }
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var7 in this.all) {
            if (var7.rType == "Combat" && var7.group == 1 && var7.children.length < 2) {
                branchRooms.push(var7);
            }
        }
        var runicDoor: RoomNode = super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 2, null, null, null, [this.rng.arraySplice((cast branchRooms : Array<Dynamic>))]);
        if (runicDoor.parent.group == 73) {
            var parentUid: String = runicDoor.parent.uid;
            switch (parentUid) {
                case "treeTop0", "treeTop1", "treeTop3":
                    runicDoor.setConstraint(LinkConstraint.LeftOnly);
                case "treeTop2", "treeTop4":
                    runicDoor.setConstraint(LinkConstraint.RightOnly);
            }
        }
        super.createNode(null, "SwampAltar", null, "swampAltar").addBefore(super.getId("exit"), null);
        super.getId("swampAltar").npcs.push(NpcId.TickPriest);
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<Dynamic>; @:optional var fxEmitters: Array<Dynamic>; @:optional var levels: Array<Dynamic>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<Dynamic>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        if (lore.room == "SwampPipe") {
            var rng2: Rand = this.rng;
            var var7: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var15 in this.all) {
                if (var15.group == 73 && var15.rType == "Combat" && var15.children.length == 1 && var15.parent.group == 72) {
                    var7.push(var15);
                }
            }
            var room: RoomNode = rng2.arrayPick((cast var7 : Array<Dynamic>));
            room.forceTemplate(lore.room).addFlag(RoomFlag.Outside);
        } else {
            var corridor: RoomNode = super.createNode("Teleport", null, 1, null).setConstraint(LinkConstraint.NeverDown);
            super.createNode(null, lore.room, null, null).addAfter(corridor, null);
            this.createBranch(corridor);
        }
    }
}
