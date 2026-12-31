// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.RoomLink;
import level.LinkDirection;
import level.Room;
import level.RoomFlag;
import level.RoomLinkType;
import level.RoomNode;
import level.RoomTemplate.RndBlock;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapBuilder;
import libs.Rand;

class GreenhouseMapBuilder extends MapBuilder {
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function fillRoomData(rn: RoomNode, rd: Room, dat: LevelMap, inRoomCells: Array<Bool>, drooms: Array<Room>): Void {
                var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var idx: Int;
        var flag: Bool;
        var lnkVert: Bool;
        var dir: Direction;
        var lnkDoorX: Int;
        var lnkDoorY: Int;
        var peerNodeId: Int;
        var enumIndex: Int;
        var cellValue2: ColType;
        var cellValue: ColType;
        var dataRoomMarker2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        if (rn.subTeleportTo != null) {
            rn.addGenData({ subTeleportTo: rn.subTeleportTo.id });
        }
        rd.genData = rn.genData;
        rd.x = rn.x;
        rd.y = rn.y;
        rd.wid = rn.template.wid;
        rd.hei = rn.template.hei;
        rd.tplName = rn.template.name;
        rd.name = rn.uid;
        rd.flags = new hxbit.EnumFlagsProxy(rn.flags);
        rd.exitLevel = rn.exitLevel;
        rd.exitName = rn.exitName;
        rd.exitColor = rn.exitColor;
        if (rn.template.flip) {
            var rdFlags: hxbit.EnumFlagsProxy<level.RoomFlag> = rd.flags;
            rdFlags.set(RoomFlag.TemplateFlip);
        }
        if (rn.template.dat.flags & 1 << (3 : Int) != 0) {
            var rdFlags2: hxbit.EnumFlagsProxy<level.RoomFlag> = rd.flags;
            rdFlags2.set(RoomFlag.Holes);
        }
        rd.spawnDistance = rn.spawnDistance;
        rd.npcs = rn.npcs;
        dat.rooms[rd.id] = rd;
        var n: RoomNode = rn.parent;
        while (n != null) {
            var nRType: String = n.rType;
            switch (nRType) {
                case "BreakableGroundGate":
                    rd.metaGates.push("BreakableGroundKey");
                case "LadderGate":
                    rd.metaGates.push("LadderKey");
                case "TeleportGate":
                    rd.metaGates.push("TeleportKey");
                case "WallJumpGate":
                    rd.metaGates.push("WallJumpKey");
            }
            n = n.parent;
        }
        super.fillRoomCollisions(rn, dat, inRoomCells);
        for (m in rn.template.markers) {
            rd.markers.push(m);
        }
        for (lnk in rn.template.links) {
            if (lnk != rn.parentLink && rn.childrenLinks.indexOf(lnk, null) < 0) {
                if (this.shouldKeepUnusedLink(rd, rn, lnk, drooms)) {
                    continue;
                }
                for (p in (cast lnk.cells : Array<tool.CPoint>)) {
                    dat.setCell(rn.x + p.cx, rn.y + p.cy, ColType.Plain);
                    for (m in rd.markers.copy()) {
                        if (!(cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                            rd.markers.remove(m);
                        }
                    }
                }
            }
        }
        for (lnk in rn.template.links) {
            var t: RoomLinkType = null;
            var peerNode: RoomNode = null;
            if (lnk == rn.parentLink) {
                t = RoomLinkType.Enter;
                peerNode = rn.parent;
            } else {
                idx = rn.childrenLinks.indexOf(lnk, null);
                if (idx >= 0) {
                    t = RoomLinkType.Exit;
                    peerNode = rn.children[idx];
                } else {
                    continue;
                }
            }
            flag = (lnk.vert ? lnk.doorY == 0 : lnk.doorX == 0);
            lnkVert = lnk.vert;
            switch (t) {
                case Enter:
                    dir = (lnkVert ? (flag ? Direction.Down : Direction.Up) : (flag ? Direction.Right : Direction.Left));
                case Exit:
                    dir = (lnkVert ? (flag ? Direction.Up : Direction.Down) : (flag ? Direction.Left : Direction.Right));
                default:
                    dir = null;
            }
            lnkDoorX = lnk.doorX;
            lnkDoorY = lnk.doorY;
            peerNodeId = peerNode.id;
            rd.links.push(new RoomLink(lnkDoorX, lnkDoorY, t, drooms[peerNode.id], dir));
        }
        for (m in rn.template.mobs) {
            rd.mobs.push(m);
        }
        var blocks: Array<RndBlock> = rn.template.getVariant(this.rnd);
        for (b in blocks) {
            enumIndex = Type.enumIndex(b.type);
            switch ((enumIndex : SwitchCases.ScarfBlendModeCase)) {
                case 0:
                    cellValue2 = ColType.Plain;
                case 1:
                    cellValue2 = ColType.Empty;
            }
            for (p in b.cells) {
                dat.setCell(rn.x + p.cx, rn.y + p.cy, cellValue2);
                for (m in rd.markers.copy()) {
                    if (!(cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                        rd.markers.remove(m);
                    }
                }
            }
        }
    }

    public function shouldKeepUnusedLink(room: Room, roomNode: RoomNode, link: RoomTemplateLink, allRooms: Array<Room>): Bool {
                if (roomNode.group != 75 && roomNode.group != 76) {
            return false;
        }
        for (otherRoomNode in this.roomNodes) {
            if (roomNode != otherRoomNode && roomNode.parent != otherRoomNode && roomNode != otherRoomNode.parent && (otherRoomNode.group == 75 || otherRoomNode.group == 76)) {
                var ox: Int;
                ox = otherRoomNode.x;
                var oy: Int;
                oy = otherRoomNode.y;
                var oxmax: Int;
                oxmax = ox + otherRoomNode.template.wid;
                var oymax: Int;
                oymax = oy + otherRoomNode.template.hei;
                                var correctNeighbor: Bool = switch (link.dir) {
                    case Up: room.x == ox && room.y + 1 == oymax;
                    case Down: room.x == ox && room.y + room.hei == oy + 1;
                    case Right: room.x + room.wid == ox + 1 && room.y == oy;
                    case Left: room.x + 1 == oxmax && room.y == oy;
                };
                if (correctNeighbor) {
                    var oppositeDir: LinkDirection = switch (link.dir) {
                        case Up: LinkDirection.Down;
                        case Down: LinkDirection.Up;
                        case Right: LinkDirection.Left;
                        case Left: LinkDirection.Right;
                    };
                    for (otherLink in (cast otherRoomNode.template.links : Array<RoomTemplateLink>)) {
                        if (otherLink.dir == oppositeDir && (otherLink.doorX == link.doorX && otherLink.doorY == room.hei - 1 - link.doorY || otherLink.doorY == link.doorY && otherLink.doorX == room.wid - 1 - link.doorX)) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }
}
