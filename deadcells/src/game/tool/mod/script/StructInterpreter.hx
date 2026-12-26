// This file has been completely decompiled.
package tool.mod.script;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode as Pkg_level_RoomNode;
import level.ZDoorContentClue;
import level.struct.ModedLevel;

class StructInterpreter extends tool.mod.script.ScriptInterpreter {
    public var currentLevelName: String;
    public var shouldCallDefaultAddTeleport: Bool;
    public var shouldDoInfamousMobScaling: Bool;
    public var mobTiers: Array<Int>;

    public function new() {
        this.shouldDoInfamousMobScaling = true;
        this.shouldCallDefaultAddTeleport = false;
        this.currentLevelName = "main";
        super();
        this.exposeTypesAndFunctions();
        this.reset();
    }

    public function callBuildMainRooms(): Bool {
        if (this.active) {
            this.entryPoint = "buildMainRooms";
            return super.executeScriptImpl([]);
        }
        return false;
    }

    public function loadLevel(_levelId: String): Void {
        this.init();
    }

    public override function init(): Void {
        if (this.active) {
            super.init();
            this.reset();
            var levelName: String = ModedLevel.nextLevel;
            if (levelName == "") {
                levelName = "main";
            }
            var content: String = this.contents.get(levelName.toLowerCase());
            if (content == null) {
                if (levelName == "main") {
                    throw "file main.hx is not found in mod path, it should contain the script for the starting level";
                }
                throw "file " + levelName + ".hx not found in mod path. An exit from the previous level is refering to this custom level, a script containing its structure should exist";
            }
            this.currentLevelName = levelName;
            this.parser.line = 0;
            var program: hscript.Expr = this.parser.parseString(content, null, null);
            super.execute(program);
        }
    }

    public function reset(): Void {
        this.shouldCallDefaultAddTeleport = false;
        this.shouldDoInfamousMobScaling = true;
        this.mobTiers = [1, 1, 1, 1, 1, 1, 1];
    }

    public function doesAllowInfamousMobScaling(): Bool {
        return this.shouldDoInfamousMobScaling;
    }

    public function callBuildSecondaryRooms(): Bool {
        if (this.active) {
            this.entryPoint = "buildSecondaryRooms";
            return super.executeScriptImpl([]);
        }
        return false;
    }

    public function callBuildTriggeredDoors(_combatRooms: Array<Pkg_level_RoomNode>): Bool {
        var combatRooms: Array<tool.mod.script.RoomNode>;
        if (this.active) {
            this.entryPoint = "buildTriggeredDoors";
            combatRooms = new Array();
            var dummy: Array<tool.mod.script.RoomNode> = cast tool.mod.script.Struct.get_allRooms();
            if (dummy.length >= 2) {
                var temp: tool.mod.script.RoomNode;
                temp = dummy[0];
                dummy[0] = dummy[1];
                dummy[1] = temp;
            }
        } else {
            return false;
        }
        for (room in _combatRooms) {
            combatRooms.push(tool.mod.script.RoomNode.p_getRoomNodeFromLevelRoomNode(room));
        }
        return super.executeScriptImpl([combatRooms]);
    }

    public function callBuildTimedDoors(): Bool {
        if (this.active) {
            this.entryPoint = "buildTimedDoors";
            return super.executeScriptImpl([]);
        }
        return false;
    }

    public function callAddTeleports(): Bool {
        if (this.active) {
            this.entryPoint = "addTeleports";
            this.shouldCallDefaultAddTeleport = false;
            if (super.executeScriptImpl([])) {
                return !this.shouldCallDefaultAddTeleport;
            }
            return false;
        }
        return false;
    }

    public function callFinalize(): Bool {
        if (this.active) {
            this.entryPoint = "finalize";
            return super.executeScriptImpl([]);
        }
        return false;
    }

    public function getCustomLevelInfo(_levelInfo: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } {
        var modifiedInfo: tool.mod.script.LevelInfo = new tool.mod.script.LevelInfo(_levelInfo);
        this.entryPoint = "setLevelInfo";
        super.executeScriptImpl([modifiedInfo]);
        this.entryPoint = "setLevelProps";
        super.executeScriptImpl([modifiedInfo.props]);
        if (this.active && _levelInfo != null) {
            return cast { id: _levelInfo.id, name: modifiedInfo.name, biome: modifiedInfo.biome, transitionTo: (cast _levelInfo : Data.Level).transitionTo, worldDepth: _levelInfo.worldDepth, mobs: this.getMobRoster(), props: modifiedInfo.props, specificSubBiome: _levelInfo.specificSubBiome, baseLootLevel: modifiedInfo.baseLootLevel, cellBonus: modifiedInfo.cellBonus, tripleUps: modifiedInfo.tripleUps, doubleUps: modifiedInfo.doubleUps, mobDensity: modifiedInfo.mobDensity, eliteWanderChance: modifiedInfo.eliteWanderChance, eliteRoomChance: modifiedInfo.eliteRoomChance, flags: modifiedInfo.flags, flagsProps: _levelInfo.flagsProps, lootFlags: _levelInfo.flagsProps.lootFlags, specificLoots: _levelInfo.specificLoots, goldBonus: modifiedInfo.gold, loreDescriptions: modifiedInfo.loreDescriptions };
        }
        return cast Data.level.byId.get(modifiedInfo.id);
    }

    public function getMobRoster(): Array<{ @:optional var maxCombatRoomsBefore: Null<Int>; @:optional var maxDifficulty: Null<Int>; @:optional var maxSpawn: Null<Int>; var minCombatRoomsBefore: Int; var minDifficulty: Int; @:optional var mob: String; @:optional var packSize: Dynamic; @:optional var props: { @:optional var inDoor: Null<Bool>; @:optional var inEgg: Null<Bool>; @:optional var inStone: Null<Bool>; @:optional var minDistBetweenThem: Null<Float>; @:optional var outOfStoneInstantly: Null<Bool>; @:optional var spawnChance: Null<Float>; }; var quantityFactor: Float; @:optional var requiredDepth: Dynamic; @:optional var requiredLevel: String; var singleRoom: Bool; @:optional var singleRoomRatio: Null<Float>; @:optional var spawnWith: Array<DynElem>; }> {
        var res: Array<{ @:optional var maxCombatRoomsBefore: Null<Int>; @:optional var maxDifficulty: Null<Int>; @:optional var maxSpawn: Null<Int>; var minCombatRoomsBefore: Int; var minDifficulty: Int; @:optional var mob: String; @:optional var packSize: Dynamic; @:optional var props: { @:optional var inDoor: Null<Bool>; @:optional var inEgg: Null<Bool>; @:optional var inStone: Null<Bool>; @:optional var minDistBetweenThem: Null<Float>; @:optional var outOfStoneInstantly: Null<Bool>; @:optional var spawnChance: Null<Float>; }; var quantityFactor: Float; @:optional var requiredDepth: Dynamic; @:optional var requiredLevel: String; var singleRoom: Bool; @:optional var singleRoomRatio: Null<Float>; @:optional var spawnWith: Array<DynElem>; }> = ([] : Array<{ @:optional var maxCombatRoomsBefore: Null<Int>; @:optional var maxDifficulty: Null<Int>; @:optional var maxSpawn: Null<Int>; var minCombatRoomsBefore: Int; var minDifficulty: Int; @:optional var mob: String; @:optional var packSize: Dynamic; @:optional var props: { @:optional var inDoor: Null<Bool>; @:optional var inEgg: Null<Bool>; @:optional var inStone: Null<Bool>; @:optional var minDistBetweenThem: Null<Float>; @:optional var outOfStoneInstantly: Null<Bool>; @:optional var spawnChance: Null<Float>; }; var quantityFactor: Float; @:optional var requiredDepth: Dynamic; @:optional var requiredLevel: String; var singleRoom: Bool; @:optional var singleRoomRatio: Null<Float>; @:optional var spawnWith: Array<DynElem>; }>);
        if (this.active) {
            this.entryPoint = "buildMobRoster";
            var mobList: Array<tool.mod.script.LevelMob> = ([] : Array<tool.mod.script.LevelMob>);
            super.executeScriptImpl([mobList]);
            for (mob in mobList) {
                res.push(cast { mob: mob.mobName, quantityFactor: mob.quantityFactor, singleRoom: mob.singleRoom, singleRoomRatio: mob.singleRoomRatio, minCombatRoomBefore: mob.minCombatRoomsBefore, maxCombatRoomBefore: mob.maxCombatRoomsBefore, minDifficulty: mob.minDifficulty, maxDifficulty: mob.maxDifficulty, props: mob.props, packSize: null });
            }
        }
        return res;
    }

    public function buildMainRooms(): Void {
        if (this.active) {
            throw "function buildMainRooms should be overridden in the Scripts/Story/" + this.currentLevelName + ".hx script";
        }
    }

    public function buildMobRoster(): Void {
        if (this.active) {
            throw "function buildMobRoster should be overridden in the Scripts/Story/" + this.currentLevelName + ".hx script. If you don't want mobs in your level, just create an empty function";
        }
    }

    public function setLevelInfo(): Void {
        if (this.active) {
            throw "function setLevelInfo should be overridden in the Scripts/Story/" + this.currentLevelName + ".hx script.";
        }
    }

    public function setLevelInfoFrom(_levelName: String, _levelInfo: tool.mod.script.LevelInfo): Void {
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.resolve(_levelName, true);
        if (level_ == null) {
            throw "setLevelInfoFrom : The level \"" + _levelName + "\" from which the mob roster should be pulled does not exist.";
        }
        _levelInfo.p_CopyInfoFrom(level_);
    }

    public function setLevelPropsFrom(_levelName: String, _levelProps: tool.mod.script.LevelProps): Void {
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.resolve(_levelName, true);
        if (level_ == null) {
            throw "setLevelPropsFrom : The level \"" + _levelName + "\" from which the mob roster should be pulled does not exist.";
        }
        _levelProps.p_CopyPropsFrom(level_.props);
    }

    public function addMobRosterFrom(_levelName: String, _mobList: Array<tool.mod.script.LevelMob>): Void {
        var level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Data.Level_mobs>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.resolve(_levelName, true);
        if (level_ == null) {
            throw "addMobRosterFrom : The level \"" + _levelName + "\" from which the info should be pulled does not exist.";
        }
        var mobs: Array<Data.Level_mobs> = level_.mobs;
        var i: Int = 0;
        while (i < mobs.length) {
            var m: Data.Level_mobs = mobs[i++];
            var mob: tool.mod.script.LevelMob;
            mob = new tool.mod.script.LevelMob();
            mob.p_CopyInfoFrom(m);
            _mobList.push(mob);
        }
    }

    public function callDefaultAddTeleport(): Void {
        this.shouldCallDefaultAddTeleport = true;
    }

    public function setAutomaticMobScaling(_setting: Bool): Void {
        this.shouldDoInfamousMobScaling = _setting;
    }

    public function getMobTier(_difficulty: Int): Int {
        return this.mobTiers[_difficulty];
    }

    public function setMobTier(_level: Int): Void {
        var i: Int = 0;
        while (i < this.mobTiers.length) {
            this.mobTiers[i] = _level;
            i++;
        }
    }

    public override function exposeTypesAndFunctions(): Void {
        super.exposeTypesAndFunctions();
        this.variables.set("Room", tool.mod.script.RoomNode);
        this.variables.set("Mob", tool.mod.script.LevelMob);
        this.variables.set("LevelInfo", tool.mod.script.LevelInfo);
        this.variables.set("Struct", tool.mod.script.Struct);
        this.variables.set("Meta", tool.mod.script.Meta);
        this.variables.set("DecisionHelper", tool.DecisionHelper);
        this.variables.set("Random", tool.mod.script.SeededRandom);
        var stringMap: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap<Dynamic>();
        stringMap.set("MerchantType", MerchantType);
        stringMap.set("RoomFlag", RoomFlag);
        stringMap.set("LinkConstraint", LinkConstraint);
        stringMap.set("ZDoorContentClue", ZDoorContentClue);
        var enumsToExpose: haxe.ds.StringMap<Dynamic> = stringMap;
        var enumName: { function hasNext(): Bool; function next(): String; } = enumsToExpose.keys();
        while (enumName.hasNext()) {
            var enumName1: String = enumName.next();
            var enumType: Dynamic = enumsToExpose.get(enumName1);
            var object: Dynamic = {};
            for (valueName in Type.getEnumConstructs(enumType)) {
                Reflect.setField(object, valueName, Type.createEnum(enumType, valueName, null));
            }
            this.variables.set(enumName1, object);
        }
        this.variables.set("buildMainRooms", this.buildMainRooms);
        this.variables.set("buildMobRoster", this.buildMobRoster);
        this.variables.set("setLevelInfo", this.setLevelInfo);
        this.variables.set("setLevelInfoFrom", this.setLevelInfoFrom);
        this.variables.set("setLevelPropsFrom", this.setLevelPropsFrom);
        this.variables.set("addMobRosterFrom", this.addMobRosterFrom);
        this.variables.set("isRandomBelow", tool.mod.script.Struct.isRandomBelow);
        this.variables.set("shuffleArray", tool.mod.script.Struct.shuffleArray);
        this.variables.set("callDefaultAddTeleport", this.callDefaultAddTeleport);
        this.variables.set("setAutomaticMobScaling", this.setAutomaticMobScaling);
        this.variables.set("setMobTier", this.setMobTier);
        this.variables.set("applyDifficulty", tool.mod.script.Struct.applyDifficulty);
    }
}
