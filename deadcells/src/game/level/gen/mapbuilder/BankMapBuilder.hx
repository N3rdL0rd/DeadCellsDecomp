// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.LevelMap;
import level.RoomNode;
import level.gen.MapBuilder;
import libs.Rand;

class BankMapBuilder extends MapBuilder {
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function fillRoomCollisions(rn: RoomNode, dat: LevelMap, inRoomCells: Array<Bool>): Void {
        super.fillRoomCollisions(rn, dat, inRoomCells);
    }
}
