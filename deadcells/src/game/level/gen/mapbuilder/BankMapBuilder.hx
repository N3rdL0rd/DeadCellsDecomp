// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.LevelMap;
import level.RoomNode;
import level.gen.MapBuilder;
import libs.Rand;
import level.LevelGen.GeneratedMap;

class BankMapBuilder extends MapBuilder {
    public function new(user: User, infos: Data.Level, seed: Int, genMapData: GeneratedMap, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function fillRoomCollisions(rn: RoomNode, dat: LevelMap, inRoomCells: Array<Bool>): Void {
        super.fillRoomCollisions(rn, dat, inRoomCells);
    }
}
