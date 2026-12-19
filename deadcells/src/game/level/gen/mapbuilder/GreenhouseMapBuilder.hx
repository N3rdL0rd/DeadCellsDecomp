// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.Marker;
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
    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function fillRoomData(rn: RoomNode, rd: Room, dat: LevelMap, inRoomCells: Array<Bool>, drooms: Array<Room>): Void {
        var var39: ColType = cast null;
        var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var t: RoomLinkType;
        var peerNode: RoomNode;
        var idx: Int;
        var var205: Bool;
        var lnkVert: Bool;
        var dir: Direction;
        var lnkDoorX: Int;
        var lnkDoorY: Int;
        var peerNodeId: Int;
        var var231: Int;
        var var391: ColType;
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
        rd.flags = new hxbit.EnumFlagsProxy.EnumFlagsData(rn.flags);
        rd.exitLevel = rn.exitLevel;
        rd.exitName = rn.exitName;
        rd.exitColor = rn.exitColor;
        if (rn.template.flip) {
            var rdFlags: hxbit.EnumFlagsProxy.EnumFlagsData = rd.flags;
            var var21: RoomFlag = RoomFlag.TemplateFlip;
            var var72: Int = rdFlags.value & 1 << Type.enumIndex(var21);
            if (var72 == 0) {
                if (rdFlags.obj != null) {
                    rdFlags.obj.networkSetBit(rdFlags.bit);
                }
                rdFlags.value = rdFlags.value | 1 << Type.enumIndex(var21);
            }
        }
        if (rn.template.dat.flags & 1 << 3 != 0) {
            var rdFlags2: hxbit.EnumFlagsProxy.EnumFlagsData = rd.flags;
            var var89: RoomFlag = RoomFlag.Holes;
            var var94: Int = rdFlags2.value & 1 << Type.enumIndex(var89);
            if (var94 == 0) {
                if (rdFlags2.obj != null) {
                    rdFlags2.obj.networkSetBit(rdFlags2.bit);
                }
                rdFlags2.value = rdFlags2.value | 1 << Type.enumIndex(var89);
            }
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
        var m: Marker = null;
        for (m_it in rn.template.markers) {
            m = m_it;
            rd.markers.push(m);
        }
        var lnk: RoomTemplateLink = null;
        for (lnk_it in rn.template.links) {
            lnk = lnk_it;
            if (lnk != rn.parentLink && rn.childrenLinks.indexOf(lnk, null) < 0 && !this.shouldKeepUnusedLink(rd, rn, lnk, cast drooms)) {
                for (p in (cast lnk.cells : Array<tool.CPoint>)) {
                    var var170: Int;
                    var170 = rn.x + p.cx;
                    var var172: Int;
                    var172 = rn.y + p.cy;
                    var39 = ColType.Plain;
                    dat.setCell(var170, var172, var39);
                    for (m in rd.markers.copy()) {
                        dataRoomMarker = Data.roomMarker;
                        byId2 = dataRoomMarker.byId;
                        if (!(cast dataRoomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                            rd.markers.remove(m);
                        }
                    }
                }
            }
        }
        for (lnk in rn.template.links) {
            t = null;
            peerNode = null;
            if (lnk == rn.parentLink) {
                t = RoomLinkType.Enter;
                peerNode = rn.parent;
            } else {
                idx = rn.childrenLinks.indexOf(lnk, null);
                if (idx < 0) {
                    continue;
                }
                t = RoomLinkType.Exit;
                peerNode = rn.children[idx];
            }
            if (lnk.vert) {
                var205 = lnk.doorY == 0;
            } else {
                var205 = lnk.doorX == 0;
            }
            lnkVert = lnk.vert;
            switch (t) {
                case Enter:
                    if (lnkVert) {
                        if (var205) {
                            dir = Direction.Down;
                        } else {
                            dir = Direction.Up;
                        }
                    } else {
                        if (var205) {
                            dir = Direction.Right;
                        } else {
                            dir = Direction.Left;
                        }
                    }
                case Exit:
                    if (lnkVert) {
                        if (var205) {
                            dir = Direction.Up;
                        } else {
                            dir = Direction.Down;
                        }
                    } else {
                        if (var205) {
                            dir = Direction.Left;
                        } else {
                            dir = Direction.Right;
                        }
                    }
                default:
                    dir = null;
            }
            lnkDoorX = lnk.doorX;
            lnkDoorY = lnk.doorY;
            peerNodeId = peerNode.id;
            rd.links.push(new RoomLink(lnkDoorX, lnkDoorY, t, drooms[peerNode.id], dir));
        }
        for (m1 in rn.template.mobs) {
            rd.mobs.push(m1);
        }
        var blocks: Array<RndBlock> = rn.template.getVariant(this.rnd);
        for (b in blocks) {
            var231 = Type.enumIndex(b.type);
            switch (var231) {
                case 0:
                    cellValue = ColType.Plain;
                    var391 = cellValue;
                case 1:
                    cellValue = ColType.Empty;
                    var391 = cellValue;
                default:
                    var391 = var39;
            }
            for (p in b.cells) {
                dat.setCell(rn.x + p.cx, rn.y + p.cy, var391);
                for (m in rd.markers.copy()) {
                    dataRoomMarker2 = Data.roomMarker;
                    byId3 = dataRoomMarker2.byId;
                    if (!(cast dataRoomMarker2.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                        rd.markers.remove(m);
                    }
                }
            }
        }
    }

    public function shouldKeepUnusedLink(room: Room, roomNode: RoomNode, link: RoomTemplateLink, allRooms: Array<Dynamic>): Bool {
        var var8: Bool = false;
        var correctNeighbor: Bool;
        var linkDir: LinkDirection;
        var var201: LinkDirection;
        var oppositeDir: LinkDirection;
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
                var var36: Int;
                var36 = Type.enumIndex(link.dir);
                var var85: Bool;
                switch (var36) {
                    case 0:
                        correctNeighbor = room.x == ox && room.y + 1 == oymax;
                        var85 = correctNeighbor;
                    case 1:
                        correctNeighbor = room.x == ox && room.y + room.hei == oy + 1;
                        var85 = correctNeighbor;
                    case 2:
                        correctNeighbor = room.x + room.wid == ox + 1 && room.y == oy;
                        var85 = correctNeighbor;
                    case 3:
                        correctNeighbor = room.x + 1 == oxmax && room.y == oy;
                        var85 = correctNeighbor;
                    default:
                        var85 = var8;
                }
                if (var85) {
                    linkDir = link.dir;
                    switch (linkDir) {
                        case Up:
                            oppositeDir = LinkDirection.Down;
                            var201 = oppositeDir;
                        case Down:
                            oppositeDir = LinkDirection.Up;
                            var201 = oppositeDir;
                        case Right:
                            oppositeDir = LinkDirection.Left;
                            var201 = oppositeDir;
                        case Left:
                            oppositeDir = LinkDirection.Right;
                            var201 = oppositeDir;
                        default:
                            var201 = linkDir;
                    }
                    for (otherLink in (cast otherRoomNode.template.links : Array<RoomTemplateLink>)) {
                        if (otherLink.dir == var201 && (otherLink.doorX == link.doorX && otherLink.doorY == room.hei - 1 - link.doorY || otherLink.doorY == link.doorY && otherLink.doorX == room.wid - 1 - link.doorX)) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }
}
