// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelMap.CollisionData;
import level.RoomNode;
import level.gen.MapBuilder;
import libs.Rand;

class StiltVillageMapBuilder extends MapBuilder {
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function fillRoomCollisions(rn: RoomNode, dat: LevelMap, inRoomCells: Array<Bool>): Void {

        super.fillRoomCollisions(rn, dat, inRoomCells);
        for (marker in rn.template.markers) {
            if (marker.kind == "BreakableOneWay") {
                for (ty in 0...marker.height) {
                    for (tx in 0...marker.width) {
                        var cx = rn.x + marker.cx + tx;
                        var cy = rn.y + marker.cy + ty;
                        if (dat.collisions[cx + cy * dat.wid] == CollisionData.fromColType(ColType.Empty)) {
                            dat.setCell(cx, cy, ColType.OneWay);
                        }
                    }
                }
            }
        }
    }
}
