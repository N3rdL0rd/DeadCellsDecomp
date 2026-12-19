// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.CursedLevel;
import libs.Rand;
import steam.Api;

class PrisonDepths extends CursedLevel {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function getEntranceRoomKind(): String {
        return "PrisonDepthsEntrance";
    }

    public override function getExitLevelKind(): String {
        return "T_OssuaryAfterPrison";
    }

    public override function getZExitLevelKind(): String {
        return "T_SewerDepthsAfterPrison";
    }

    public override function finalizeCursedLevel(): Void {
        var userStory: tool.StoryManager = this.user.story;
        var var5: Null<Int>;
        if (userStory.counters.exists("greenhouseReached")) {
            var5 = userStory.counters.get("greenhouseReached");
        } else {
            var5 = 0;
        }
        var hasFlag: Bool = var5 == 1;
        var var11: Bool = tool.DLC.installMaskCacheDirty;
        if (var11) {
            var var31: Int = 0;
            var var13: Int = 1;
            for (var20 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var20))) {
                    var31 = var31 | var13;
                }
                var13 = var13 << 1;
            }
            tool.DLC.installMask = var31;
            var11 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var41: tool.DLCId = tool.DLCId.BadSeed;
        switch (var41) {
            case RiseOfTheGiant:
                var11 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var11 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var11 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var11 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var11 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var11 && hasFlag) {
            var addBefore2: RoomNode = super.createCross(null).addBefore(null, "exit");
            super.createExit("T_SwampAfterPrison", null, null, null).set_parent(addBefore2);
        }
    }
}
