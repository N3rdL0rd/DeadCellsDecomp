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
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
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
