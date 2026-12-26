// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.LinkConstraint;
import level.RoomNode;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapGenerator;
import libs.Rand;
import libs.misc.Lib;

class CliffMapGenerator extends MapGenerator {
    public function new(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function setTemplatesScore(validTemplates: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>, context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Void {
        if (!cast(context.childRoom.genData.isCliffPath, Bool)) {
            super.setTemplatesScore(validTemplates, context);
        } else {
            Lib.shuffleArray((cast validTemplates : Array<Dynamic>), this.rnd.random);
            for (vtpl in validTemplates) {
                var xMin2: Int;
                xMin2 = this.xMin;
                var vtplCx: Int;
                vtplCx = vtpl.cx;
                var vxMin: Int = (xMin2 < vtplCx ? xMin2 : vtplCx);
                var xMax2: Int;
                xMax2 = this.xMax;
                var var31: Int;
                var31 = vtpl.cx + vtpl.tpl.wid;
                var vxMax: Int = (var31 < xMax2 ? xMax2 : var31);
                var width: Int;
                width = (vxMax - vxMin > 90 ? vxMax - vxMin : 90);
                if (context.childRoom.parentLinkConstraint == LinkConstraint.LeftOnly) {
                    vtpl.score += width * 10;
                } else {
                    if (context.childRoom.parentLinkConstraint == LinkConstraint.RightOnly) {
                        vtpl.score -= width * 10;
                    }
                }
                vtpl.score -= (vtpl.useCount : Int) * 200;
            }
        }
    }
}
