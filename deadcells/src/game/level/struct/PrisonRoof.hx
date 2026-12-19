// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;
import libs.RandList;

class PrisonRoof extends level.LevelStruct {
    public var exitInBranch: Bool;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var rng2: Rand = this.rng;
        var var37: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var37;
        this.exitInBranch = ((Std.int(var37) & 1073741823) : Int) % 100 < 70;
        if (this.user.itemMeta.hasPermanentItem("CustomKey")) {
            super.createNode(null, "RoofEntrance", null, "start").addFlag(RoomFlag.Outside);
        } else {
            var addFlag2: RoomNode = super.createNode(null, "RoofEntrance", null, "entrance").addFlag(RoomFlag.Outside);
            super.createNode(null, "RoofMiniBoss", null, "start").addFlag(RoomFlag.Outside).set_parent(addFlag2);
        }
        if (this.exitInBranch) {
            var rlist: RandList = new RandList(this.rng.random, cast null);
            if (!this.user.itemMeta.hasRevealedItem("StunningGrenade")) {
                rlist.add("RoofEndSubRoom", 2);
            }
            if (!this.user.itemMeta.hasRevealedItem("PreciseBow")) {
                rlist.add("RoofEndBridge", 2);
            }
            rlist.add("RoofEndNothing", 2);
            super.createNode(null, rlist.draw(null), null, "end").addFlag(RoomFlag.Outside).addAfter(null, "start");
        } else {
            super.createExit("T_Bridge", "RoofEndExit", null, "end").addFlag(RoomFlag.Outside).addAfter(null, "start");
        }
        var rng4: Rand = this.rng;
        var var103: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var103;
        if (((Std.int(var103) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
            super.createNode(null, "RoofSecret", null, null).addFlag(RoomFlag.Outside).addBetween("start", "end", null);
        }
        super.createNode("Treasure", null, null, null).branchBetween("start", "end", null, "crossTreasure");
        super.createNode("Shop", null, null, null).branchBetween("crossTreasure", "end", null, null);
        var chestNodes: Array<RoomNode> = super.createCursedChestNodes(0.1);
        if (chestNodes.length == 0) {
            chestNodes.push(super.createNode("Treasure", null, null, null));
        }
        for (node in chestNodes) {
            node.set_parent(super.createNode("BreakableGroundGate", null, null, null).branchBetween("crossTreasure", "end", null, null));
        }
        if (this.exitInBranch) {
            super.createExit("T_Bridge", "RoofInnerExit", null, "innerExit").branchBetween("start", "end", 2, null);
            var e: RoomNode = super.getId("innerExit");
            var rng3: Rand = this.rng;
            var var28: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var184 in this.all) {
                if (!var184.isInZBranch() && e.hasParent(var184, false) && var184.parent != null) {
                    var28.push(var184);
                }
            }
            var r: RoomNode = rng3.arrayPick((cast var28 : Array<Dynamic>));
            if (r == null) {
                r = e;
            }
            super.createNode(null, "RoofInnerExitClue", null, null).addFlag(RoomFlag.Outside).addBefore(r, null);
        }
        if (this.nodes.exists("entrance")) {
            return super.getId("entrance");
        }
        return super.getId("start");
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        if (overrideStructMode != null && lore.structMode == 0) {
            overrideStructMode = 1;
        }
        super.addLoreRoom(lore, overrideStructMode);
    }

    public override function buildSecondaryRooms(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch() && var10.flags & 8 == 0 && var10.children.length == 0) {
                var1.push(var10);
            }
        }
        var branchEnds: Array<RoomNode> = var1;
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        var isAfterBreakableGroundGate: ((RoomNode) -> Bool) = null;
        var var88: ((RoomNode) -> Bool) = function(room: RoomNode): Bool {
        if (room.rType == "BreakableGroundGate") {
            return true;
        }
        if (room.parent == null) {
            return false;
        }
        return isAfterBreakableGroundGate(room.parent);
    };
        isAfterBreakableGroundGate = var88;
        var beholderBranches: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var97 in branchEnds) {
            if (!isAfterBreakableGroundGate(var97)) {
                beholderBranches.push(var97);
            }
        }
        super.createRunicZDoor(null, super.createExit("T_BeholderPit", null, null, null), 3, null, 0, null, null).addBefore(this.rng.arrayPick((cast beholderBranches : Array<Dynamic>)), null);
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var var125: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var125;
        var var131: Int = 1 + ((Std.int(var125) & 1073741823) : Int) % 2;
        while (i < var131) {
            i++;
            var n: RoomNode = super.createNode("Combat", null, null, null).branchBetween("start", "end", null, null);
            super.createNode("Teleport", null, null, null).addAfter(n, null);
        }
        var all: Array<RoomNode> = super.addRooms("Combat", null, 17, (this.exitInBranch ? 6 : 5), "start", "end", null);
        for (r in all) {
            r.addFlag(RoomFlag.Outside);
        }
        if (this.exitInBranch) {
            super.createNode("Combat", null, null, null).addBefore(null, "innerExit");
        }
        var exit: RoomNode = (this.exitInBranch ? super.getId("innerExit") : null);
        var ends: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var180 in branchEnds) {
            if (!var180.hasParent(exit, true)) {
                ends.push(var180);
            }
        }
        var arrayPick2: RoomNode = this.rng.arrayPick((cast ends : Array<Dynamic>));
        var rng3: Rand = this.rng;
        var var195: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var195;
        var createNode2: RoomNode = super.createNode((((Std.int(var195) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? "TeleportGate" : "WallJumpGate"), null, null, null);
        createNode2.set_parent(arrayPick2);
        super.createNode("Combat", null, null, null).set_parent(createNode2);
    }

    public override function buildTriggeredDoors(cRooms: Array<RoomNode>): Void {
        super.buildTriggeredDoors(cRooms);
        var cRooms1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in cRooms) {
            if (var10.flags & 8 == 0 && var10.flags & 16 == 0) {
                cRooms1.push(var10);
            }
        }
        var var15: Bool;
        if (cRooms1.length > 0) {
            var rng2: Rand = this.rng;
            var var32: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var32;
            var15 = ((Std.int(var32) & 1073741823) : Int) % 100 < 40;
        } else {
            var15 = false;
        }
        if (var15) {
            (this.rng.arrayPick((cast cRooms1 : Array<Dynamic>)) : RoomNode).group = 4;
        }
    }

    public override function addTeleports(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch() && var10.flags & 8 == 0 && var10.children.length == 0) {
                var1.push(var10);
            }
        }
        var branchEnds: Array<RoomNode> = var1;
        for (n in branchEnds) {
            if (n.calcTypeDistance("Teleport", true) >= 2) {
                if (n.rType == "Combat") {
                    super.createTeleportAfter(n, null);
                } else {
                    super.createTeleportBefore(n, null);
                }
            }
        }
        var end: RoomNode = super.getId("end");
        var gates: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var45 in this.all) {
            if (!var45.isInZBranch() && (var45.rType == "LadderGate" || var45.rType == "TeleportGate" || var45.rType == "BreakableGroundGate" || var45.rType == "WallJumpGate" || var45.rType == "TimedDoor")) {
                gates.push(var45);
            }
        }
        if (this.exitInBranch) {
            super.createTeleportAfter(super.getId("innerExit"), null);
        } else {
            super.createTeleportBefore(super.getId("end"), null);
        }
    }

    public override function finalize(): Void {
        var end: RoomNode = super.getId("end");
        var r: RoomNode = null;
        for (r_it in this.all) {
            r = r_it;
            if (r.isParentOf(end, null) && (r.rType == "Corridor" || r.rType == "Teleport")) {
                r.group = 17;
                r.addFlag(RoomFlag.Outside);
                if (r.rType == "Corridor" && r.calcTypeDistance("Teleport", false) >= 2) {
                    r.rType = "Teleport";
                }
            }
        }
        var var53: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var9 in this.all) {
            if (!var9.isInZBranch() && var9.flags & 8 != 0 && var9.parent != null && var9.children.length > 1) {
                var53.push(var9);
            }
        }
        var targets: Array<RoomNode> = var53;
        var r: RoomNode = null;
        for (r_it in targets) {
            r = r_it;
            super.createNode("Corridor", null, 18, null).addBefore(r, null).addFlag(RoomFlag.Outside);
        }
        var var84: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var88 in this.all) {
            if (!var88.isInZBranch() && var88.flags & 8 != 0 && var88.parent != null && var88.parent.children.length > 1 && var88.group != 18) {
                var84.push(var88);
            }
        }
        targets = var84;
        var r: RoomNode = null;
        for (r_it in targets) {
            r = r_it;
            var rng2: Rand;
            rng2 = this.rng;
            var seed2: Float;
            seed2 = rng2.seed;
            var var110: Float;
            var110 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var110;
            if (((Std.int(var110) & 1073741823) : Int) % 10007 / 10007.0 < 0.75) {
                super.createNode("Corridor", null, 18, null).addBefore(r, null).addFlag(RoomFlag.Outside);
            }
        }
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var135 in this.all) {
            if (!var135.isInZBranch() && var135.parent != null && var135.flags & 8 == 0 && var135.parent.flags & 8 == 0 && !var135.hasParentType("TimedDoor")) {
                branchRooms.push(var135);
            }
        }
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 2, null, null, null, branchRooms);
        if (!this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var169 in this.all) {
                if (!var169.isInZBranch() && var169.parent != null && var169.spawnDistance >= 4 && var169.flags & 8 == 0 && var169.parent.flags & 8 == 0) {
                    sRooms.push(var169);
                }
            }
            var sn: RoomNode = super.createNode(null, "RoseKeyConverterRoof", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        }
        for (r in this.all) {
            if (!r.isInZBranch() && r.parent != null) {
                if (r.flags & 8 != 0) {
                    r.childPriority = 1;
                    r.setConstraint(LinkConstraint.HorizontalLevelDirOnly);
                } else {
                    if (r.parent.flags & 8 != 0) {
                        r.setConstraint(LinkConstraint.VerticalOnly);
                    }
                }
            }
        }
    }
}
