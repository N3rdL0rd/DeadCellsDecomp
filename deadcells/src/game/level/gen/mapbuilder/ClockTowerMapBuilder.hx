// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.RoomNode;
import level.gen.MapBuilder;
import libs.Rand;

class ClockTowerMapBuilder extends MapBuilder {
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function removeCollisionOutOfRooms(dat: LevelMap, drooms: Array<Room>, inRoomCells: Array<Bool>, hasError: Bool): Void {
        super.removeCollisionOutOfRooms(dat, drooms, inRoomCells, hasError);
        var enter: RoomNode = null;
        var exit: RoomNode = null;
        for (r in this.roomNodes) {
            if (r.template.dat.id == "ClockTowerEntrance") {
                enter = r;
            }
            if (r.template.dat.id == "ClockTowerExit") {
                exit = r;
            }
        }
        if (enter != null && exit != null) {
            var datHei: Int = dat.hei;
            for (cy in enter.y + enter.template.hei...datHei) {
                var var33: Int;
                var33 = enter.x + enter.template.wid;
                for (cx in enter.x...var33) {
                    dat.setCell(cx, cy, ColType.Plain);
                }
            }
            var exitY: Int = exit.y;
            for (cy in 0...exitY) {
                var var40: Int;
                var40 = exit.x + exit.template.wid;
                for (cx in exit.x...var40) {
                    dat.setCell(cx, cy, ColType.Plain);
                }
            }
        }
    }
}
