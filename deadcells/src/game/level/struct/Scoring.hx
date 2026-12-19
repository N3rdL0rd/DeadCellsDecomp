// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;
import libs.RandList;

class Scoring extends level.LevelStruct {
    public var exits: Array<String>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.exits = ([] : Array<String>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "ScoreEntrance", null, "start");
        super.createNode(null, "EndScoringBossRoom", null, "endScoreBoss").set_parent(createNode2);
        super.getId("start").genData.altarItemGroup = 4;
        var branchs: Array<Array<RoomNode>> = [];
        var rlistCursedChest: RandList = new RandList(this.rng.random, cast null);
        rlistCursedChest.add(1, 150);
        rlistCursedChest.add(2, 50);
        rlistCursedChest.add(3, 5);
        branchs.push([super.createNode("Treasure", null, null, null)]);
        branchs.push([super.createNode("Treasure", null, null, null)]);
        branchs.push([super.createNode(null, "EliteJail1", null, null)]);
        var nCursedChest: Null<Int> = rlistCursedChest.draw(null);
        (this.rng.arrayPick((cast branchs : Array<Dynamic>)) : Array<Dynamic>).push(super.createNode("CursedTreasure", null, null, null));
        var var95: Int = cast(nCursedChest, Int);
        var var97: Null<Int> = var95 - 1;
        if (cast(var97, Int) > 0) {
            branchs.push([super.createNode("CursedTreasure", null, null, null)]);
        } else {
            branchs.push([super.createNode("Treasure", null, null, null)]);
        }
        var var121: Int = cast(var97, Int);
        var var123: Null<Int> = var121 - 1;
        if (cast(var123, Int) > 0) {
            branchs.push([super.createNode("CursedTreasure", null, null, null)]);
        } else {
            branchs.push([super.createNode("Treasure", null, null, null)]);
        }
        cast(var123, Int) - 1;
        while (branchs.length > 0) {
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var26 in 0...dhElementsCount) {
                if (!dh.all[var26].out) {
                    if ((dh.all[var26].item : RoomNode).parent == null) {
                        dh.all[var26].out = true;
                    }
                }
            }
            var pn: RoomNode = dh.getRemainingRandom(this.rng.random);
            var b: Array<RoomNode> = this.rng.arraySplice((cast branchs : Array<Dynamic>));
            var first: Bool = true;
            while (b.length > 0) {
                var n: RoomNode = b.shift();
                if (first) {
                    n.branchBetween("start", pn.uid, null, null);
                } else {
                    n.addAfter(pn, null);
                }
                pn = n;
                first = false;
            }
        }
        this.exits = ([] : Array<String>);
        for (n1 in this.all) {
            if (n1.parent != null && n1.children.length == 0) {
                this.exits.push(n1.uid);
            }
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        for (e in this.exits) {
            var p: RoomNode;
            p = super.getId(e).parent;
            if (p.rType != "Combat") {
                super.createNode("Combat", null, null, null).addBefore(super.getId(e), null);
            }
        }
    }

    public override function addTeleports(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isZRoot) {
                var1.push(var10);
            }
        }
        var sorted: Array<RoomNode> = var1;
        var var15: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        sorted.sort(var15);
        for (n in sorted) {
            if (n.children.length > 1 && n.rType == "Corridor" && n.calcTypeDistance("Teleport", false) > 1) {
                n.rType = "Teleport";
            }
        }
        var e: { function hasNext(): Bool; function next(): RoomNode; } = this.nodes.iterator();
        while (e.hasNext()) {
            var e1: RoomNode;
            e1 = e.next();
            if (e1.uid != "endScoreBoss" && e1.rType != "Teleport" && e1.calcTypeDistance("Teleport", true) > 1 && e1.children.length == 0) {
                super.createTeleportAfter(e1, null);
            }
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var rng2: Rand = this.rng;
        var var32: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var32;
        var nChoiceTreasure: Int = 2 + ((Std.int(var32) & 1073741823) : Int) % 2;
        var i: Int = 0;
        while (i < nChoiceTreasure) {
            i++;
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var14 in 0...dhElementsCount) {
                var var22: Bool;
                if (!dh.all[var14].out) {
                    var item2: RoomNode;
                    item2 = dh.all[var14].item;
                    var22 = item2.parent == null || item2.children.length == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    dh.all[var14].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var54 in 0...dhElementsCount2) {
                var var71: Bool;
                if (!dh.all[var54].out) {
                    var item3: RoomNode;
                    item3 = dh.all[var54].item;
                    var71 = item3.hasParentType("Boss") || item3.hasParentType("BasicKeyDoor");
                } else {
                    var71 = false;
                }
                if (var71) {
                    dh.all[var54].out = true;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var80 in 0...dhElementsCount3) {
                if (!dh.all[var80].out && (dh.all[var80].item : RoomNode).calcTypeDistance("ScoringTreasure", true) < 3) {
                    dh.all[var80].out = true;
                }
            }
            var remainingRandom: Dynamic = dh.getRemainingRandom(this.rng.random);
            var pn: RoomNode;
            pn = remainingRandom;
            if (pn != null) {
                super.createNode("ScoringTreasure", null, null, null).addBefore(pn, null);
            }
        }
        if (super.getId("endScoreBoss").calcTypeDistance("Teleport", true) > 1) {
            super.createNode("Teleport", null, null, null).addBefore(null, "endScoreBoss");
        }
        super.getId("start").npcs.push(NpcId.ScoringGuy);
    }
}
