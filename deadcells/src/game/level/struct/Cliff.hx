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

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.verticalSpacers = ([] : Array<RoomNode>);
        this.zDoorHost = ([] : Array<RoomNode>);
        this.benchLoreHost = ([] : Array<RoomNode>);
        this.loreHost = ([] : Array<RoomNode>);
        this.mainPath = ([] : Array<RoomNode>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.branches = ([] : Array<{ var end: String; var start: String; }>);
        var current: RoomNode = super.createNode("Entrance", null, 96, "start");
        var i: Int = 0;
        while (i < 2) {
            var var12: RoomNode = (i == 0 ? super.createNode(null, "CL_TransitionOutHigh", null, "startBorder" + i) : super.createNode("Combat", null, 97, "startBorder" + i));
            var addToList2: RoomNode = var12.addToList(cast this.mainPath, null);
            var addToList3: RoomNode = addToList2.addToList(cast this.zDoorHost, null);
            var addFlag2: RoomNode = addToList3.addFlag(RoomFlag.Outside);
            var setConstraint2: RoomNode = addFlag2.setConstraint(LinkConstraint.RightOnly);
            var current1: RoomNode = setConstraint2.setChildPriority(100);
            current1.set_parent(current);
            current = super.createNode("Combat", null, 98, null).addToList(cast this.mainPath, null).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.RightOnly);
            current.set_parent(current1);
            var current2: RoomNode = super.createNode("Teleport", null, 98, null).addToList(cast this.mainPath, null).addToList(cast this.benchLoreHost, null).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.DownOnly);
            current2.set_parent(current);
            var current3: RoomNode = super.createNode("Combat", null, 98, null).addToList(cast this.mainPath, null).addToList(cast this.benchLoreHost, null).setChildPriority(100).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.DownOnly);
            current3.set_parent(current2);
            var var103: Null<Int> = 97;
            var var108: String = Std.string(i);
            var var109: String = "endBorder" + var108;
            var createNode2: RoomNode = super.createNode("Combat", null, var103, var109);
            var addToList4: RoomNode = createNode2.addToList(cast this.mainPath, null);
            var setChildPriority2: RoomNode = addToList4.setChildPriority(100);
            var addFlag3: RoomNode = setChildPriority2.addFlag(RoomFlag.Outside);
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
            var var50: String;
            var50 = Std.string(countBranch);
            var nameTurnRoom: String;
            nameTurnRoom = "turn" + var50;
            var createNode2: RoomNode;
            createNode2 = super.createNode("Corridor", null, 96, nameTurnRoom);
            var addToList2: RoomNode;
            addToList2 = createNode2.addToList(cast this.mainPath, null);
            var addToList3: RoomNode;
            addToList3 = addToList2.addToList(cast this.zDoorHost, null);
            var setChildPriority2: RoomNode;
            setChildPriority2 = addToList3.setChildPriority(100);
            var addToList4: RoomNode;
            addToList4 = setChildPriority2.addToList(cast this.verticalSpacers, null);
            var setConstraint2: RoomNode;
            setConstraint2 = addToList4.setConstraint(LinkConstraint.LeftOnly);
            var turnRoom: RoomNode;
            turnRoom = setConstraint2.addBetween(branch.start, ([branch.end] : Array<String>), null);
            var addGenData2: RoomNode;
            addGenData2 = super.createNode("Combat", null, 1, null).addToList(cast this.mainPath, null).addToList(cast this.zDoorHost, null).setChildPriority(100).setConstraint(LinkConstraint.LeftOnly).addGenData({ isCliffPath: true });
            var branchStart: String;
            branchStart = branch.start;
            var var96: Array<String>;
            var96 = [nameTurnRoom];
            addGenData2.addBetween(branchStart, var96, null);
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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.zDoorHost : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var8 in 0...dhElementsCount) {
            var var16: Bool;
            if (!dh.all[var8].out) {
                var item2: RoomNode;
                item2 = dh.all[var8].item;
                var16 = item2.parent == null || item2.parent.rType == "GenericZDoor";
            } else {
                var16 = false;
            }
            if (var16) {
                dh.all[var8].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var51 in 0...dhElementsCount2) {
            if (!dh.all[var51].out) {
                var var60: tool.DecisionHelper.DecisionElement;
                var60 = dh.all[var51];
                dh.all[var51].item;
                var rng2: Rand;
                rng2 = this.rng;
                var var71: Float;
                var71 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var71;
                var60.score += ((Std.int(var71) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var parent: RoomNode = dh.getBest();
        var entrance: RoomNode = super.createNode(null, "CL_Enigma", null, null).addBefore(parent, null).addGenData({ zDoorType: ZDoorType.CliffEnigma });
        var exit: RoomNode = super.createNode("GenericZDoor", null, null, null);
        super.createNode(null, "CL_EnigmaReward", null, null).set_parent(exit);
        entrance.addZChild(exit, null);
    }

    public function addInside(roomNode: RoomNode): Void {
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.verticalSpacers : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var9 in 0...dhElementsCount) {
            if (!dh.all[var9].out) {
                if ((dh.all[var9].item : RoomNode).children.length >= 4) {
                    dh.all[var9].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var43 in 0...dhElementsCount2) {
            if (!dh.all[var43].out) {
                var var52: tool.DecisionHelper.DecisionElement;
                var52 = dh.all[var43];
                var52.score += -(dh.all[var43].item : RoomNode).children.length;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var67 in 0...dhElementsCount3) {
            if (!dh.all[var67].out) {
                var var76: tool.DecisionHelper.DecisionElement;
                var76 = dh.all[var67];
                dh.all[var67].item;
                var rng2: Rand;
                rng2 = this.rng;
                var var90: Float;
                var90 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var90;
                var76.score += ((Std.int(var90) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var parent: RoomNode = dh.getBest();
        if (parent != null) {
            roomNode.set_parent(parent).addToList(cast this.loreHost, null);
        }
        roomNode.setConstraint(LinkConstraint.NeverRight);
    }

    public override function createTeleportBefore(ref: RoomNode, group: Null<Int>): RoomNode {
        if (ref.parent.group == 98 || ref.parent.group == 97 && ref.parentLinkConstraint == LinkConstraint.RightOnly || ref.parent.forcedTemplate != null && ref.parent.forcedTemplate.id == "CL_TransitionOutHigh") {
            group = 98;
        }
        var n: RoomNode = super.createNode("Teleport", null, group, null);
        if (group == 98) {
            n.addFlag(RoomFlag.Outside);
        }
        n.setConstraint(ref.parentLinkConstraint);
        return n.addBefore(ref, null);
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        var structMode: Null<Int> = (overrideStructMode == null ? lore.structMode : overrideStructMode);
        var target: RoomNode;
        var lr: RoomNode;
        if (lore.room == "CliffGardenerBench") {
            target = this.rng.arrayPick((cast this.benchLoreHost : Array<Dynamic>));
            if (target == null) {
                throw 'No target for lore room ${lore.room} in ${this.lInfos.id}';
            }
            lr = super.createNode(null, lore.room, null, null);
            lr.addBefore(target, null).addFlag(RoomFlag.Outside);
        } else {
            if (structMode == 2) {
                target = this.rng.arrayPick((cast this.zDoorHost : Array<Dynamic>));
                if (target == null) {
                    throw 'No target for lore room ${lore.room} in ${this.lInfos.id}';
                }
                lr = super.createNode(null, lore.room, null, null);
                if (lore.room == "CliffBoatext") {
                    lr.addFlag(RoomFlag.Outside);
                }
                var entrance: RoomNode;
                entrance = super.createNode("GenericZDoor", null, null, null).addBefore(target, null);
                var exit: RoomNode;
                exit = super.createNode("GenericZDoor", null, null, null);
                lr.set_parent(exit);
                entrance.addZChild(exit, null);
            } else {
                var group2: Int;
                group2 = (lore : Data.LoreRoom).room.group;
                if (group2 == 52 && structMode != 1) {
                    var lr1: RoomNode;
                    lr1 = super.createNode(null, lore.room, null, null);
                    this.addInside(lr1);
                    if (lr1.parent == null) {
                        super.addLoreRoom(lore, overrideStructMode);
                    }
                } else {
                    super.addLoreRoom(lore, overrideStructMode);
                }
            }
        }
    }
}
