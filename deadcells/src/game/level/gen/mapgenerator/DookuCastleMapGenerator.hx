// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.LevelTypes.RoomRect;
import level.RoomNode;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapGenerator;
import libs.Rand;
import level.LevelGen.GenerationResult;

class DookuCastleMapGenerator extends MapGenerator {
    public function new(ldat: Data.Level, root: RoomNode, rnd: Rand, res: GenerationResult, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function tryPlaceChildren(context: TemplateContext): Bool {
        if (super.tryPlaceChildren(context)) {
            var curRoom: RoomNode = context.childRoom;
            if (curRoom.uid != "bigRoom1-TransEnd" && curRoom.uid != "bigRoom1-Extension") {
                return true;
            }
            var startRoom: RoomNode = null;
            var endRoom: RoomNode = null;
            if (curRoom.uid == "bigRoom1-TransEnd") {
                startRoom = curRoom;
            }
            if (curRoom.uid == "bigRoom1-Extension") {
                endRoom = curRoom;
            }
            if (startRoom == null) {
                for (r in this.placedRooms) {
                    if (r.uid == "bigRoom1-TransEnd") {
                        startRoom = r;
                    }
                }
            }
            if (endRoom == null) {
                for (r in this.placedRooms) {
                    if (r.uid == "bigRoom1-Extension") {
                        endRoom = r;
                    }
                }
            }
            if (startRoom != null && endRoom != null) {
                var startX: Int = startRoom.x + startRoom.template.wid;
                var startY: Int = startRoom.y;
                var width: Int = endRoom.x - startX;
                var height: Int = startRoom.template.hei;
                var rect: RoomRect = new RoomRect(curRoom, startX, startY, width, height);
                if (!rect.checkFit(this.rects, 0, 0)) {
                    return false;
                }
                this.rects.push(rect);
                return true;
            }
            return true;
        }
        return false;
    }
}
