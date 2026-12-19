// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.LevelTypes.RoomRect;
import level.RoomNode;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapGenerator;
import libs.Rand;

class DookuCastleMapGenerator extends MapGenerator {
    public function new(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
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
