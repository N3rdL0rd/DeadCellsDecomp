// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.RoomNode;
import level.RoomTemplate;
import level.gen.MapBuilder;
import libs.Rand;

class DookuCastleMapBuilder extends MapBuilder {
    public var extensionPossibleRooms: haxe.ds.IntMap<Array<Dynamic>>;
    public var roomSizes: Array<Int>;

    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public override function initRoomNodes(): Void {
        super.initRoomNodes();
        this.addBigRoomExtension();
    }

    public override function buildMap(): LevelMap {
        var dat: LevelMap = super.buildMap();
        dat = this.buildBigRoomExtensionTransitions(dat);
        for (cx in 0...dat.wid) {
            for (cy in 0...dat.viewportRect.yMin) {
                var solid = dat.hasColl(cx, cy);
                if (!solid) {
                    dat.setCell(cx, cy, ColType.Invisible);
                }
            }
        }
        return dat;
    }

    public function getBigRoomExtensionBounds(): { var height: Int; var startX: Int; var startY: Int; var width: Int; } {
        var startRoom: RoomNode = null;
        var endRoom: RoomNode = null;
        for (r in this.roomNodes) {
            if (r.uid == "bigRoom1-TransEnd") {
                startRoom = r;
            }
            if (r.uid == "bigRoom1-Extension") {
                endRoom = r;
            }
        }
        if (startRoom != null && endRoom != null) {
            var startX: Int = startRoom.x + startRoom.template.wid;
            var startY: Int = startRoom.y;
            var width: Int = endRoom.x - startX;
            var height: Int = startRoom.template.hei;
            return { startX: startX, startY: startY, width: width, height: height };
        }
        return { startX: 0, startY: 0, width: 0, height: 0 };
    }

    public function addBigRoomExtension(): Void {
        var b: { var height: Int; var startX: Int; var startY: Int; var width: Int; } = this.getBigRoomExtensionBounds();
        var widToFill: Int = b.width;
        var curX: Int = 0;
        this.computeExtensionPossibleRooms();
        while (widToFill > 0) {
            var cx: Int = b.startX + curX;
            var room: RoomTemplate = this.pickExtensionRoom(widToFill);
            this.addIndependentRoom(cx, b.startY, room);
            widToFill -= room.wid;
            curX += room.wid;
        }
    }

    public function computeExtensionPossibleRooms(): Void {
        this.extensionPossibleRooms = new haxe.ds.IntMap<Array<Dynamic>>();
        this.roomSizes = [];
        var template: RoomTemplate;
        var wid: Int;
        var pushToMap: ((RoomTemplate) -> Void) = function(template: RoomTemplate) {
        if (this.extensionPossibleRooms.exists(template.wid)) {
            (cast this.extensionPossibleRooms : haxe.ds.IntMap<Array<RoomTemplate>>).get(template.wid).push(template);
        } else {
            this.extensionPossibleRooms.set(template.wid, ([template] : Array<RoomTemplate>));
        }
    };
        var rtIterator644Rows = (cast (cast (Data.room.all)) : Array<{ var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; }>);
        var rtIterator644Index: Int = 0;
        while (rtIterator644Index < rtIterator644Rows.length) {
            var rdat = rtIterator644Rows[rtIterator644Index++];
            if (rdat.group == 127) {
                template = RoomTemplate.getTemplate(rdat, null, null);
                wid = template.wid;
                pushToMap(template);
                this.roomSizes.push(wid);
                if (rdat.flags & 1 << 2 != 0) {
                    continue;
                }
                pushToMap(RoomTemplate.getTemplate(rdat, true, null));
            }
        }
        this.roomSizes.sort((a, b) -> b - a);
    }

    public function pickExtensionRoom(widToFill: Int): RoomTemplate {
        var possibleRooms: Array<RoomTemplate>;
        var rnd2: Rand;
        var var23: Int;
        var var26: Float;
        for (wid in this.roomSizes) {
            if (widToFill % wid == widToFill) {
                continue;
            }
            possibleRooms = (cast this.extensionPossibleRooms : haxe.ds.IntMap<Array<RoomTemplate>>).get(wid);
            rnd2 = this.rnd;
            var23 = possibleRooms.length - 1;
            var26 = (rnd2.seed * 16807.0) % 2147483647.0;
            rnd2.seed = var26;
            return possibleRooms[((Std.int(var26) & 1073741823) : Int) % ((var23 + 1) : Int)];
        }
        return (cast this.extensionPossibleRooms : haxe.ds.IntMap<Array<RoomTemplate>>).get(1)[0];
    }

    public function buildBigRoomExtensionTransitions(dat: LevelMap): LevelMap {
        var b: { var height: Int; var startX: Int; var startY: Int; var width: Int; } = this.getBigRoomExtensionBounds();
        var cx: Int = b.startX - 1;
        var var11: Int = b.height - 1;
        for (ty in 1...var11) {
            dat.setCell(cx, b.startY + ty, ColType.Empty);
        }
        cx = b.startX + b.width;
        var var18: Int = b.height - 1;
        for (ty in 1...var18) {
            dat.setCell(cx, b.startY + ty, ColType.Empty);
        }
        return dat;
    }

    public function addIndependentRoom(cx: Int, cy: Int, template: RoomTemplate): Void {
        var t: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } = template.dat;
        var rn: RoomNode = new RoomNode(t.type, t.group, null, null);
        rn.forceTemplate(t.id);
        rn.template = template;
        rn.id = this.roomNodes.length;
        rn.x = cx;
        rn.y = cy;
        this.roomNodes.push(rn);
    }
}
