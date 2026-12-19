// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class DookuArena extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "ArenaEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "DookuArena", null, "boss").addFlag(RoomFlag.Outside).addFlag(RoomFlag.NoCritters);
        addFlag3.set_parent(addFlag2);
        super.createNode(null, "DookuBeastArena", null, "boss2").addFlag(RoomFlag.Outside).addFlag(RoomFlag.NoCritters).set_parent(addFlag3);
        return super.getId("start");
    }

    public override function finalize(): Void {
        super.finalize();
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            return;
        }
        var var28: Bool;
        if (this.user != null && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 4) {
            var userStory: tool.StoryManager = this.user.story;
            var var25: Null<Int> = (userStory.counters.exists("killedDookuBeast") ? userStory.counters.get("killedDookuBeast") : 0);
            var28 = var25 != 1;
        } else {
            var28 = false;
        }
        if (var28) {
            super.getId("start").npcs.push(NpcId.AlucardNpc);
            if (this.user.story.getNpcProgress(NpcId.RichterNpc) == 2) {
                super.getId("start").npcs.push(NpcId.RichterNpc);
            }
        }
    }

    public override function addTeleports(): Void {
    }
}
