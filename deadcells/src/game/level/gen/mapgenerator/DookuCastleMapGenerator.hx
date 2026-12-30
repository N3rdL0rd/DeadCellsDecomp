// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.LevelTypes.RoomRect;
import level.RoomNode;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapGenerator;
import libs.Rand;

class DookuCastleMapGenerator extends MapGenerator {
    public function new(ldat: Rows.LevelRow2, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function tryPlaceChildren(context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Bool {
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
                var startX: Int;
                startX = startRoom.x + startRoom.template.wid;
                var startY: Int;
                startY = startRoom.y;
                var width: Int;
                width = endRoom.x - startX;
                var height: Int;
                height = startRoom.template.hei;
                var rect: RoomRect;
                rect = new RoomRect(curRoom, startX, startY, width, height);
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
