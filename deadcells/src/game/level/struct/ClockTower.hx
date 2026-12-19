// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomNode;
import libs.Rand;
class ClockTower extends level.LevelStruct {
    public var importants: Array<String>;
    public var crosses: Array<RoomNode>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.crosses = ([] : Array<RoomNode>);
        this.importants = ([] : Array<String>);
        var createNode2: RoomNode = this.createNode(null, "ClockTowerEntrance", null, "start");
        super.createExit("T_TopClockTower", "ClockTowerExit", null, "exit").set_parent(createNode2);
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
        for (var116 in this.all) {
            if (var116.children.length == 0 && var116 != exit) {
                deadEnds.push(var116);
            }
        }
        this.createNode(null, "CT_Key", null, null).addAfter(this.rng.arrayPick((cast deadEnds : Array<Dynamic>)), null);
        return this.nodes.get("start");
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        super.addLoreRoom(lore, 2);
    }

    public function addInBranch(n: RoomNode): Void {
        var exit: RoomNode = super.getId("exit");
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.crosses : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var11 in 0...dhElementsCount) {
            if (!dh.all[var11].out) {
                var var33: tool.DecisionHelper.DecisionElement;
                var33 = dh.all[var11];
                dh.all[var11].item;
                var rng2: Rand;
                rng2 = this.rng;
                var var43: Float;
                var43 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var43;
                var33.score += ((Std.int(var43) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var55 in 0...dhElementsCount2) {
            if (!dh.all[var55].out) {
                var var64: tool.DecisionHelper.DecisionElement;
                var64 = dh.all[var55];
                var64.score += -(dh.all[var55].item : RoomNode).countChildrenRec((var1) -> !var1.isParentOf(exit, null));
            }
        }
        var cross: RoomNode = dh.getBest();
        if (cross.children.length <= 1) {
            n.set_parent(cross);
        } else {
            var exit1: RoomNode = super.getId("exit");
            for (c in cross.children) {
                if (c != exit1 && !c.isParentOf(exit1, null)) {
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var96: Float;
                    var96 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var96;
                    if (((Std.int(var96) & 1073741823) : Int) % 2 == 0) {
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
        for (var12 in this.all) {
            if (!var12.isInZBranch() && !var12.isParentOf(exit, null)) {
                branchRooms.push(var12);
            }
        }
        var all: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var43 in this.all) {
            if (var43.parent != null && !var43.isInZBranch() && var43.calcDistanceCond((var0) -> var0.forcedTemplate != null && var0.forcedTemplate.id == "CT_VSpacer", true) > 3) {
                all.push(var43);
            }
        }
        if (all.length > 0) {
            this.createNode(null, "CT_VSpacer", null, null).addBefore(this.rng.arrayPick((cast all : Array<Dynamic>)), null);
        }
        all = ([] : Array<RoomNode>);
        for (var66 in this.all) {
            if (var66.parent != null && !var66.isInZBranch() && var66.calcDistanceCond((var0) -> var0.forcedTemplate != null && var0.forcedTemplate.id == "CT_VSpacer", true) > 3) {
                all.push(var66);
            }
        }
        if (all.length > 0) {
            this.createNode(null, "CT_VSpacer", null, null).addBefore(this.rng.arrayPick((cast all : Array<Dynamic>)), null);
        }
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var96 in this.all) {
            if (var96.parent != null && !var96.isInZBranch() && var96.spawnDistance >= 3) {
                targets.push(var96);
            }
        }
        this.createNode(null, "CT_BellTreasure", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.addRooms("Combat", null, 46, 3, "start", "exit", null);
        for (r1 in this.importants) {
            this.createNode("Combat", null, 46, null).addBefore(null, r1);
        }
        var var138: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var142 in this.all) {
            if (!var142.isInZBranch() && var142 != exit && var142.parent != null && !var142.isParentOf(exit, null) && var142.parent.isParentOf(exit, null)) {
                var138.push(var142);
            }
        }
        var branchFirstRooms: Array<RoomNode> = var138;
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
        for (var204 in this.all) {
            if (!var204.isInZBranch() && var204.spawnDistance > 2 && var204.rType == "Combat" && var204.parent.rType == "Combat") {
                rooms.push(var204);
            }
        }
        super.createRunicZDoor(null, this.createNode("Shop", null, null, null), 1, null, null, null, rooms);
        super.createRunicZDoor(null, this.createNode("CellTreasure", null, null, null), 2, null, null, null, rooms);
        super.createRunicZDoor(null, this.createNode("Treasure", null, null, null), 3, null, null, null, rooms);
    }

    public override function addTeleports(): Void {
    }

    public override function getInsideLoreRoomSpot(): RoomNode {
        var rng2: Rand = this.rng;
        var var2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var9 in this.all) {
            if (!var9.isInZBranch() && var9.flags & 8 == 0 && var9.parent != null && var9.parent.rType != "Teleport" && var9.spawnDistance >= 3) {
                var2.push(var9);
            }
        }
        return rng2.arrayPick((cast var2 : Array<Dynamic>));
    }

    public override function createNode(type: String, templateId: String, group: Null<Int>, id: String): RoomNode {
        if (type == "GenericZDoor") {
            group = 46;
        }
        return super.createNode(type, templateId, group, id);
    }

    public override function finalize(): Void {
        var exit: RoomNode = super.getId("exit");
        var var5: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var13 in this.all) {
            if (!var13.isInZBranch() && var13.rType == "SubTeleport") {
                var5.push(var13);
            }
        }
        var teleports: Array<RoomNode> = var5;
        for (n in teleports) {
            var targets: Array<RoomNode>;
            targets = ([] : Array<RoomNode>);
            for (var16 in this.all) {
                if (!var16.isInZBranch() && var16.rType == "Combat" && var16.hasParent(n, null)) {
                    targets.push(var16);
                }
            }
            var dh: tool.DecisionHelper;
            dh = new tool.DecisionHelper((cast targets : Array<Dynamic>));
            var dhElementsCount: Int;
            dhElementsCount = dh.elementsCount;
            for (var67 in 0...dhElementsCount) {
                if (!dh.all[var67].out) {
                    var var73: tool.DecisionHelper.DecisionElement;
                    var73 = dh.all[var67];
                    dh.all[var67].item;
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var84: Float;
                    var84 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var84;
                    var73.score += ((Std.int(var84) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var dhElementsCount2: Int;
            dhElementsCount2 = dh.elementsCount;
            for (var94 in 0...dhElementsCount2) {
                if (!dh.all[var94].out) {
                    var var110: Int;
                    var110 = (dh.all[var94].item : RoomNode).spawnDistance - n.spawnDistance;
                    var var112: tool.DecisionHelper.DecisionElement;
                    var112 = dh.all[var94];
                    var112.score += (var110 >= 3 ? -10.0 : (var110 >= 2 ? 0.0 : 10.0));
                }
            }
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
        var var140: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var145 in this.all) {
            if (!var145.isInZBranch() && var145.children.length > 1) {
                var140.push(var145);
            }
        }
        var crosses: Array<RoomNode> = var140;
        r = this.rng.arraySplice((cast crosses : Array<Dynamic>));
        var upDone: Bool = false;
        var c: RoomNode = null;
        for (c_it in (cast r.children : Array<RoomNode>)) {
            c = c_it;
            if (c != exit && !c.isParentOf(exit, null)) {
                if (upDone) {
                    c.setConstraint(LinkConstraint.HorizontalOnly);
                } else {
                    c.setConstraint(LinkConstraint.UpOnly);
                    upDone = true;
                }
            } else {
                c.setConstraint(LinkConstraint.HorizontalOnly);
            }
        }
        var r1: RoomNode = null;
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
        var var189: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var193 in this.all) {
            if (!var193.isInZBranch()) {
                var189.push(var193);
            }
        }
        var towerRooms: Array<RoomNode> = var189;
        var r1: RoomNode = null;
        for (r1_it in towerRooms.copy()) {
            r1 = r1_it;
            if (r1.parentLinkConstraint == LinkConstraint.HorizontalOnly) {
                this.createNode("Teleport", null, 47, null).setConstraint(LinkConstraint.HorizontalOnly).addBefore(r1, null);
            }
        }
        var r1: RoomNode = null;
        for (r1_it in towerRooms) {
            r1 = r1_it;
            if (r1.isParentOf(exit, null)) {
                r1.childPriority = 1;
            }
        }
        var r1: RoomNode = null;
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
