// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelMap.CollisionData;
import level.Room;
import level.RoomNode;
import level.gen.MapBuilder;
import libs.Rand;

class LighthouseMapBuilder extends MapBuilder {
    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function removeCollisionOutOfRooms(dat: LevelMap, drooms: Array<Room>, inRoomCells: Array<Bool>, hasError: Bool): Void {
        super.removeCollisionOutOfRooms(dat, drooms, inRoomCells, hasError);
        var var6: Array<Room> = ([] : Array<Room>);
        for (var13 in drooms) {
            if (var13.name == "start") {
                var6.push(var13);
            }
        }
        var entranceRoom: Room = var6[0];
        if (entranceRoom == null) {
            return;
        }
        for (marker in entranceRoom.getMarkersOfType("CustomSpot")) {
            if (marker.customId == "groundLevel") {
                var width: Int;
                width = 30;
                var height: Int;
                height = 6;
                var baseCy: Int;
                baseCy = entranceRoom.y + marker.cy;
                var baseCx: Int;
                baseCx = entranceRoom.x + marker.cx;
                for (genCx in baseCx - width...baseCx) {
                    var var24: Int;
                    var24 = baseCy + height;
                    for (genCy in baseCy...var24) {
                        if (genCx >= 0 && genCy >= 0) {
                            dat.setCell(genCx, genCy, ColType.Plain);
                        }
                    }
                }
            }
        }
    }

    public override function fillRoomCollisions(rn: RoomNode, dat: LevelMap, inRoomCells: Array<Bool>): Void {
        super.fillRoomCollisions(rn, dat, inRoomCells);
        for (marker in rn.template.markers) {
            if (marker.kind == "BreakableTile") {
                for (tx in 0...marker.width) {
                    var cx: Int;
                    cx = rn.x + marker.cx + tx;
                    var cyBottom: Int;
                    cyBottom = rn.y + marker.cy + marker.height;
                    var cyTop: Int;
                    cyTop = rn.y + marker.cy;
                    if (dat.collisions[cx + (cyBottom + 1) * dat.wid] == CollisionData.fromColType(ColType.Ladder)) {
                        var cyIncrement: Int;
                        cyIncrement = cyBottom + 1;
                        var securityIncr: Int;
                        securityIncr = 0;
                        while (true) {
                            if (dat.collisions[cx + cyIncrement * dat.wid] != CollisionData.fromColType(ColType.Ladder)) {
                                break;
                            }
                            dat.setCell(cx, cyIncrement, ColType.Empty);
                            cyIncrement++;
                            if (securityIncr > 50) {
                                break;
                            }
                            securityIncr++;
                        }
                    }
                    if (dat.collisions[cx + cyBottom * dat.wid] == CollisionData.fromColType(ColType.OneWay)) {
                        dat.setCell(cx, cyBottom, ColType.Plain);
                    }
                    if (dat.collisions[cx + cyTop * dat.wid] == CollisionData.fromColType(ColType.OneWay)) {
                        dat.setCell(cx, cyTop, ColType.Plain);
                    }
                }
            }
        }
    }

    public override function afterLevelMapInitProcess(levelMap: LevelMap): LevelMap {
        for (room in levelMap.rooms) {
            var roomHei: Int;
            roomHei = room.hei;
            for (cy in 0...roomHei) {
                var roomWid: Int;
                roomWid = room.wid;
                for (cx in 0...roomWid) {
                    var worldCx: Int;
                    worldCx = room.x + cx;
                    var worldCy: Int;
                    worldCy = room.y + cy;
                    var colType: Int;
                    colType = levelMap.collisions[worldCx + worldCy * levelMap.wid];
                    var isPlain: ((Int) -> Bool);
                    isPlain = (data) -> data & 1 != 0 && data & 8 == 0;
                    if (colType == CollisionData.fromColType(ColType.OneWay) && isPlain(levelMap.collisions[worldCx - 1 + worldCy * levelMap.wid]) && isPlain(levelMap.collisions[worldCx + 1 + worldCy * levelMap.wid])) {
                        var upColType: Int;
                        upColType = levelMap.collisions[worldCx + (worldCy - 1) * levelMap.wid];
                        if (upColType == CollisionData.fromColType(ColType.Empty) || upColType == CollisionData.fromColType(ColType.RollZone)) {
                            if (levelMap.collisions[worldCx + (worldCy - 2) * levelMap.wid] == CollisionData.fromColType(ColType.Plain)) {
                                levelMap.setCell(worldCx, worldCy - 1, ColType.Plain);
                            }
                        }
                        levelMap.setCell(worldCx, worldCy, ColType.Plain);
                    }
                }
            }
        }
        return levelMap;
    }
}
