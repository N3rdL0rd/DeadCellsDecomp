// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.RoomLink;
import level.Room;
import level.RoomFlag;
import level.RoomLinkType;
import level.RoomNode;
import level.RoomTemplate.RndBlock;
import level.gen.MapBuilder;
import libs.Rand;

class RichterCastleMapBuilder extends MapBuilder {
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function fillRoomData(rn: RoomNode, rd: Room, dat: LevelMap, inRoomCells: Array<Bool>, drooms: Array<Room>): Void {
        var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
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
        if (rn.template.dat.flags & 1 << 3 != 0) {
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
        var m: Marker;
        for (m in rn.template.markers) {
            rd.markers.push(m);
        }
        for (lnk in rn.template.links) {
            var t: RoomLinkType;
            t = null;
            var peerNode: RoomNode;
            peerNode = null;
            if (lnk == rn.parentLink) {
                t = RoomLinkType.Enter;
                peerNode = rn.parent;
            } else {
                var idx: Int;
                idx = rn.childrenLinks.indexOf(lnk, null);
                if (idx < 0) {
                    continue;
                }
                t = RoomLinkType.Exit;
                peerNode = rn.children[idx];
            }
            var var167: Bool = (lnk.vert ? lnk.doorY == 0 : lnk.doorX == 0);
            var lnkVert: Bool;
            lnkVert = lnk.vert;
            var dir: Direction;
            switch (t) {
                case Enter:
                    if (lnkVert) {
                        if (var167) {
                            dir = Direction.Down;
                        } else {
                            dir = Direction.Up;
                        }
                    } else {
                        if (var167) {
                            dir = Direction.Right;
                        } else {
                            dir = Direction.Left;
                        }
                    }
                case Exit:
                    if (lnkVert) {
                        if (var167) {
                            dir = Direction.Up;
                        } else {
                            dir = Direction.Down;
                        }
                    } else {
                        if (var167) {
                            dir = Direction.Left;
                        } else {
                            dir = Direction.Right;
                        }
                    }
                default:
                    dir = null;
            }
            rd.links.push(new RoomLink(lnk.doorX, lnk.doorY, t, drooms[peerNode.id], dir));
        }
        for (m in rn.template.mobs) {
            rd.mobs.push(m);
        }
        var blocks: Array<RndBlock> = rn.template.getVariant(this.rnd);
        for (b in blocks) {
            var cellValue: ColType;
            switch (b.type) {
                case level.RndBlockType.Add:
                    cellValue = ColType.Plain;
                case level.RndBlockType.Del:
                    cellValue = ColType.Empty;
            }
            for (p in b.cells) {
                dat.setCell(rn.x + p.cx, rn.y + p.cy, cellValue);
                for (m in rd.markers.copy()) {
                    dataRoomMarker = Data.roomMarker;
                    byId2 = dataRoomMarker.byId;
                    if (!(cast dataRoomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                        rd.markers.remove(m);
                    }
                }
            }
        }
    }
}
