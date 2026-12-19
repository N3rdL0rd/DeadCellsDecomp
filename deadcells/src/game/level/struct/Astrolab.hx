// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;

class Astrolab extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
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
        var var11: hl.NativeArray<RoomNode> = new hl.NativeArray<RoomNode>(3);
        var createNode4: RoomNode = super.createNode("Shop", null, null, null);
        var var16: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; } = cast { forcedMerchantType: MerchantType.Heals };
        var11[0] = createNode4.addGenData(var16);
        var11[1] = super.createNode("Shop", null, null, null);
        var11[2] = super.createNode("Treasure", null, null, null);
        var pois: Array<RoomNode> = cast hl.types.ArrayObj.alloc(var11);
        this.createAstrolabBranch(this.rng.arraySplice((cast pois : Array<Dynamic>))).addBetween("start", "towerBase", null);
        var base: RoomNode = super.getId("towerBase");
        var branches: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var99 in this.all) {
            if (!var99.isInZBranch() && var99.parent != null && var99.children.length == 0 && !var99.hasParent(base, true)) {
                branches.push(var99);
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
        for (var50 in this.all) {
            if (!var50.isInZBranch() && var50.parent != null && var50.children.length == 0 && !var50.hasParent(base, null)) {
                branches.push(var50);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var93 in this.all) {
            if (!var93.isInZBranch() && var93.parent != null && var93.spawnDistance >= 2 && var93.isParentOf(base, false)) {
                targets.push(var93);
            }
        }
        super.createNode(null, "ALSecret", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
    }

    public override function addTeleports(): Void {
        var base: RoomNode = super.getId("towerBase");
        var top: RoomNode = super.getId("towerTop");
        var bottom: RoomNode = super.getId("towerBottom");
        var var8: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var16 in this.all) {
            if (!var16.isInZBranch() && var16.rType == "Corridor" && var16.isParentOf(base, null)) {
                var8.push(var16);
            }
        }
        var r: RoomNode = null;
        for (r_it in var8) {
            r = r_it;
            r.rType = "Teleport";
        }
        var r: RoomNode = null;
        for (r_it in this.all.copy()) {
            r = r_it;
            if (r.parent != null && !r.isParentOf(base, true) && r.parent.isParentOf(base, null)) {
                super.createNode("Teleport", null, 59, null).addBefore(r, null);
            }
        }
        var var64: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var69 in this.all) {
            if (!var69.isInZBranch() && var69.parent != null && !this.isTower(var69) && var69.children.length > 0) {
                var64.push(var69);
            }
        }
        var targets: Array<RoomNode> = var64;
        var var25: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        targets.sort(var25);
        var r: RoomNode = null;
        for (r_it in targets) {
            r = r_it;
            if (r.parentDistanceType("Teleport", true) > 2) {
                super.createTeleportBefore(r, 55);
            }
        }
        var var93: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var97 in this.all) {
            if (!var97.isInZBranch() && !this.isTower(var97) && var97.children.length == 0 && var97.calcTypeDistance("Teleport", true) > 1) {
                var93.push(var97);
            }
        }
        targets = var93;
        var r: RoomNode = null;
        for (r_it in targets) {
            r = r_it;
            super.createTeleportAfter(r, 55);
        }
        var var120: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var124 in this.all) {
            if (this.isTower(var124) && !var124.isParentOf(top, true)) {
                var120.push(var124);
            }
        }
        var towers: Array<RoomNode> = var120;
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
