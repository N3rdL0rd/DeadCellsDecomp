// This file has been completely decompiled.
package pr;

import achievements.EAchievement;
import cine.AfterZDoor;
import level.GameplayMod;
import tool.skill.OldSkill;
import level.LevelGen;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.MobsGen.MobGenInfos;
import level.Room;
import level.RoomTemplate;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.pause.DefaultPause;
import ui.HUD;
import ui.ModalPopUp;
import ui.Pointer;
import ui.pause.RichterPause;
import tool.ScoringMode;
import libs.Process;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Cinematic;
import libs.misc.Lib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import ui.LogManager;
import ui.RewardPopup;
import ui.ScoringInfo;




class Game extends Process implements hxbit.Serializable {
    public static var ME: pr.Game;
    public static var KONAMI_CODE: Array<Int> = [10, 10, 12, 12, 11, 13, 11, 13, 1, 0];
    public static var KEYBOARD_KONAMI_CODE: Array<Int> = [38, 38, 40, 40, 37, 39, 37, 39, 66, 65];
    public static var __clid: Int = hxbit.Serializer.registerClass(pr.Game);

    public var gameSignals: tool.signals.GameSignals;
    public var user: User;
    public var data: tool.GameData;
    public var dmgTracking: haxe.ds.StringMap<Float>;
    public var hero: en.Hero;
    public var curLevel: pr.Level;
    public var subLevels: Array<pr.Level>;
    public var serverStats: { var bossRune: Int; var endKind: String; var forge: Array<Float>; var hasMods: Bool; var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>; var isCustom: Bool; var meta: Array<DynElem>; var runNum: Int; };
    public var nextTwitchGameplayMod: GameplayMod;
    public var gameplayMods: Array<GameplayMod>;
    public var outlines: Array<HSprite>;
    public var outlineColor: h3d.Vector;
    public var darkness: Array<h2d.Bitmap>;
    public var _pauseAfterFrames: Int;
    public var controller: tool.Controller.ControllerAccess;
    public var curCine: GameCinematic;
    public var konamiCodeIdx: Int;
    public var endGameLoots: Array<LootType>;
    public var ctrap: h2d.Interactive;
    public var hud: HUD;
    public var log: LogManager;
    public var twitch: tool.TwitchIrc;
    public var twitchVotes: Array<tool.Cooldown.TwitchVote>;
    public var twitchParallelSubscribers: Int;
    public var voteWinMan: ui.VoteWindowManager;
    public var twitchServerSocket: tool.twitch.CustomSocketConnection;
    public var twitchServerInterface: tool.twitch.SocketFunctionMapping;
    public var scoring: ScoringMode;
    public var training: tool.training.TrainingMode;
    public var bossRush: tool.bossRush.BossRushMode;
    public var bonusQuarterScrollLevels: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var shopTypeChance: Int;
    public var explorationBonusIncentiveLevel: String;
    public var infection: pr.Infection;
    public var cursedChestsSpawnMul: Int;
    public var cursedChestsBonusChance: Float;
    public var endGameAchievements: Array<EAchievement>;
    public var shopMimicBiomeDepth: Null<Int>;
    public var spawnMimicInNextLevel: Bool;
    public var endGamePopUps: Array<(Void -> Void)>;
    public var nextCursedLevels: Array<String>;
    public var cursedLevelsCount: Int;
    public var nextLevelOverridenExit: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var keyModdedSave: haxe.ds.StringMap<Dynamic>;
    public var lockAssistModeValues: Bool;
    public var checkedMods: Bool;
    public var wasModalPause: Bool;
    public var recentSlowMos: Int;
    public var lastVoteUpdate: Array<Dynamic>;
    public var lastChickenUpdate: String;
    public var lastBossUpdate: String;
    public var __uid: Int;

    public function new(u: User, dat: tool.GameData) {
        this.__uid = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        this.lastBossUpdate = "";
        this.lastChickenUpdate = "";
        this.lastVoteUpdate = [];
        this.recentSlowMos = 0;
        this.checkedMods = false;
        this.lockAssistModeValues = false;
        this.keyModdedSave = new haxe.ds.StringMap<Dynamic>();
        this.nextLevelOverridenExit = new haxe.ds.StringMap<Dynamic>();
        this.cursedLevelsCount = 0;
        this.nextCursedLevels = ([] : Array<String>);
        this.endGamePopUps = ([] : Array<(Void -> Void)>);
        this.cursedChestsBonusChance = 0.0;
        this.cursedChestsSpawnMul = 1;
        this.twitchParallelSubscribers = 0;
        this.konamiCodeIdx = 0;
        this.user = u;
        this.user.game = this;
        this.data = dat;
        this.initMods();
        this.dmgTracking = new haxe.ds.StringMap<Float>();
        this.subLevels = ([] : Array<pr.Level>);
        this.gameplayMods = ([] : Array<GameplayMod>);
        this.nextTwitchGameplayMod = null;
        this.hero = en.Hero.create(this, "Beheaded");
        this.endGameLoots = ([] : Array<LootType>);
        this.endGameAchievements = ([] : Array<EAchievement>);
        if (dat.mainLevel != null && (cast Data.level.byId.get(dat.mainLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }) != null && (cast Data.level.byId.get(dat.mainLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group == 4) {
            this.scoring = new ScoringMode(this);
        } else {
            if (dat.mainLevel != null && (cast Data.level.byId.get(dat.mainLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }) != null && (cast Data.level.byId.get(dat.mainLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id == "TrainingDojo") {
                this.training = new tool.training.TrainingMode(this);
            } else {
                if (dat.mainLevel != null && (cast Data.level.byId.get(dat.mainLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }) != null && (cast Data.level.byId.get(dat.mainLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id == "BossRushHUB") {
                    this.bossRush = new tool.bossRush.BossRushMode(this);
                } else {
                    this.user.mainGame = this;
                }
            }
        }
        this.twitchVotes = ([] : Array<tool.Cooldown.TwitchVote>);
        if (this.data.cgData != null) {
            this.gameplayMods = this.data.cgData.getGameplayMods();
        }
        hxd.Window.getInstance().addEventTarget(this.onEvent);
        super(Main.ME);
        this.gameGenData();
    }

    public function isScoring(): Bool {
        return this.scoring != null;
    }

    public function isTraining(): Bool {
        return this.training != null;
    }

    public function isBossRush(): Bool {
        return this.bossRush != null;
    }

    public function get_isInSubMode(): Bool {
        if (!this.isScoring() && !this.isTraining()) {
            return this.isBossRush();
        }
        return true;
    }

    public function checkModsLoading(cm: Cinematic): Void {
        var linesIgnored: Array<String> = (tool.mod.CDBManager.instance != null ? cast tool.mod.CDBManager.instance.linesIgnored : null);
        if (linesIgnored == null || linesIgnored.length == 0) {
            return;
        }
        var mapMod: haxe.ds.StringMap<tool.mod.ModManager.ModState> = new haxe.ds.StringMap<tool.mod.ModManager.ModState>();
        var userActiveMods: Array<haxe.Int64> = this.user.activeMods;
        for (activeMod in userActiveMods) {
            var modState: tool.mod.ModManager.ModState;
            modState = tool.mod.ModManager.instance.findMod(activeMod);
            if (modState == null) {
                continue;
            }
            modState.updateFileList();
            for (fileName in modState.fileList) {
                for (fileIgnored in linesIgnored) {
                    if (StringTools.endsWith(fileName, fileIgnored)) {
                        mapMod.set(fileIgnored, modState);
                    }
                }
            }
        }
        var p: ModalPopUp = new ModalPopUp();
        p.text("Some mod have not been entirely loaded because of DLC security breach. Please ask mod creators to keep the \"DLC\" column untempered.", 16711680, true);
        var text: String = "Security breached on:";
        for (name in linesIgnored) {
            var var25: String;
            var25 = text + "\n - \"" + name;
            text = var25;
            if (mapMod.exists(name)) {
                text = text + "\", from mod: \"" + mapMod.get(name).name + "\"";
            }
        }
        var var24: String;
        var24 = Std.string(text);
        p.text(var24, 16724016);
        this.checkedMods = true;
        p.onClose = function() {
        if (cm != null) {
            cm.signal("pop");
        }
    };
    }

    public function gameGenData(): Void {
        var var21: Bool;
        if (!this.get_isInSubMode()) {
            var data2: tool.GameData = this.data;
            var var5: Null<Int> = (data2.gameFlags.exists("shopMimicSpawned") ? data2.gameFlags.get("shopMimicSpawned") : 0);
            var21 = var5 == 0;
        } else {
            var21 = false;
        }
        if (var21) {
            this.spawnMimicInNextLevel = false;
            var var11: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("UsableShopMimicBiomeDepth"));
            var usableBiomeDepth: Array<Float> = (var11 == null ? null : var11.value0);
            this.shopMimicBiomeDepth = Std.int(usableBiomeDepth[Std.random(usableBiomeDepth.length)]);
        }
    }

    public function transitionToLevel(): Void {
        cine.LevelTransition.goto(this.data.mainLevel);
    }

    public function initMods(): Void {
        if (this.user.activeMods == null) {
            this.user.activeMods = ([] : Array<haxe.Int64>);
        }
        tool.mod.ModManager.instance.onSaveLoaded(cast this.user.activeMods);
    }

    public function hasGameplayMod(m: GameplayMod): Bool {
        for (e in this.gameplayMods) {
            if (e == m) {
                return true;
            }
        }
        return false;
    }

    public function onReload(): Void {
        this.initMods();
        this.init();
        var s: pr.Level = null;
        for (s_it in this.subLevels) {
            s = s_it;
            s.initReload();
        }
        var s: pr.Level = null;
        for (s_it in this.subLevels) {
            s = s_it;
            s.preDeserialize();
        }
        this.data.onReload();
        tool.atk.AttackData.initPool(200);
        var s: pr.Level = null;
        for (s_it in this.subLevels) {
            s = s_it;
            s.onReload();
        }
        if (this.hero._level == null) {
            this.hero.onReload();
        }
        for (e in this.twitchVotes) {
            e.onReload();
        }
        this.curLevel.resume();
        for (s in this.subLevels) {
            s.postDeserialize();
        }
        Main.ME.fadeOut();
        Process.resizeAll();
    }

    public function prepareSave(): Bool {
        if (this.hasCinematic()) {
            return false;
        }
        if (this.destroyed) {
            return false;
        }
        for (lvl in this.subLevels) {
            if (!lvl.prepareSave()) {
                return false;
            }
        }
        if (this.hero._level != null || this.hero.prepareSave()) {
            return true;
        }
        return false;
    }

    public override function init(): Void {
        super.init();
        Main.ME.initGlobalGameUI();
        pr.Game.ME = this;
        this.gameSignals = new tool.signals.GameSignals();
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MAIN);
        this.ctrap = new h2d.Interactive(1.0, 1.0, null, null);
        this.root.addChildAt(this.ctrap, Const.ROOT_DP_MAX);
        this.ctrap.set_cursor(null);
        this.ctrap.propagateEvents = true;
        var e: HSprite;
        this.ctrap.onMove = function(e: hxd.Event) {
        if (this.curLevel != null) {
            this.curLevel.onMouseMove(e);
        }
    };
        this.ctrap.onPush = function(e: hxd.Event) {
        if (this.curLevel != null) {
            this.curLevel.onMouseDown(e);
        }
    };
        this.ctrap.onRelease = function(e: hxd.Event) {
        if (this.curLevel != null) {
            this.curLevel.onMouseUp(e);
        }
    };
        this.ctrap.enableRightButton = true;
        Native.n34076_set_relative_mouse_mode(Main.ME.options.captureMouse);
        this.controller = Boot.ME.controller.createAccess("game", null);
        if (this.data.cgData != null) {
            this.controller.setUseCustomBindings(this.data.cgData.useCustomBindings);
        } else {
            this.controller.setUseCustomBindings(false);
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var onActPressed2: ((Null<Int>, Bool) -> Void) = this.onActPressed;
        var var27: ((Int, Bool) -> Void);
        var27 = onActPressed2;
        controller2.onActPressed = var27;
        this.log = new LogManager(Main.ME);
        this.hud = new HUD(this);
        this.voteWinMan = new ui.VoteWindowManager(this);
        if (this.hero._level == null) {
            HUD.ME.hide(true);
        }
        var var34: Array<HSprite> = ([] : Array<HSprite>);
        var34[3] = cast null;
        this.outlines = var34;
        var outlinesLength: Int = this.outlines.length;
        for (i in 0...outlinesLength) {
            e = new HSprite(Assets.gameElements, "screenOutline", 0, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.5;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this.root.addChildAt(e, Const.ROOT_DP_MAX);
            var var10: Float;
            switch (i) {
                case 0:
                case 1:
                    e.posChanged = true;
                    var10 = e.scaleX;
                    e.scaleX *= -1.0;
                    e.posChanged = true;
                    var10 = e.scaleY;
                    e.scaleY *= -1.0;
                case 2:
                    e.posChanged = true;
                    var10 = e.scaleX;
                    e.scaleX *= -1.0;
                case 3:
                    e.posChanged = true;
                    var10 = e.scaleY;
                    e.scaleY *= -1.0;
            }
            e.alpha = 0.0;
            this.outlines[i] = e;
        }
        this.outlineColor = new h3d.Vector(cast 1, cast 1, cast 1, cast 1);
        var var57: Null<Int> = 0;
        if (var57 == null) {
            var57 = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = this.outlineColor;
            var var63: Null<Float> = cast 0;
            if (var63 == null) {
                var63 = 1.0;
            }
            var var148: Int = Std.int(cast(var63, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (var148 >> 16 & 255) / 255.0;
            outlineColor2.y = (var148 >> 8 & 255) / 255.0;
            outlineColor2.z = (var148 & 255) / 255.0;
            outlineColor2.w = (var148 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = this.outlineColor;
            var var175: Null<Float> = cast 0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var var185: Int = Std.int(cast(var175, Float) * 255.0) << 24 | cast(var57, Int);
            outlineColor3.x = (var185 >> 16 & 255) / 255.0;
            outlineColor3.y = (var185 >> 8 & 255) / 255.0;
            outlineColor3.z = (var185 & 255) / 255.0;
            outlineColor3.w = (var185 >>> 24) / 255.0;
        }
        var t: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("darknessScreenEffect.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(0.5 * t.height);
        var var225: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        var225[4] = cast null;
        this.darkness = var225;
        var darknessLength: Int = this.darkness.length;
        for (i in 0...darknessLength) {
            var e1: h2d.Bitmap;
            e1 = new h2d.Bitmap(t, null);
            this.root.addChildAt(e1, Const.ROOT_DP_MAX);
            switch (i) {
                case 0:
                case 1:
                    e1.posChanged = true;
                    e1.scaleX *= -1.0;
                    e1.posChanged = true;
                    e1.scaleY *= -1.0;
                case 2:
                    e1.posChanged = true;
                    e1.scaleX *= -1.0;
                case 3:
                    e1.posChanged = true;
                    e1.scaleY *= -1.0;
            }
            var var254: Float;
            var254 = Math.random() * 6.28;
            e1.posChanged = true;
            e1.rotation = var254;
            e1.alpha = 0.6;
            e1.set_visible(false);
            this.darkness[i] = e1;
        }
        this.infection = new pr.Infection(this);
        if (this.data._twitchMode) {
            this.initTwitchConnection();
        }
        this.user.userStats.checkAchievements();
        this.user.userStats.cleanBiomesStats();
        this.user.story.cleanStoryData();
    }

    public function initTwitchConnection(): Void {
        this.twitch = new tool.TwitchIrc();
        this.twitch.onJoin = this.onTwitchJoin;
        this.twitch.onMessage = this.data.twitchNewVoteSystem ? this.refuseChatMessage : this.onTwitchMessage;
        this.twitch.onSubscribe = this.onTwitchSubscribe;
        if (this.data.twitchNewVoteSystem) {
            this.connectToTwitchExtension("twitch.dead-cells.com");
        }
    }

    public function connectToTwitchExtension(address: String): Void {
        if (this.twitchServerSocket != null && !this.twitchServerSocket.destroyed) {
            this.twitchServerSocket.destroy();
        }
        this.twitchServerSocket = new tool.twitch.CustomSocketConnection(address, null);
        if (this.twitchServerInterface != null) {
            this.twitchServerInterface.changeSocket(this.twitchServerSocket);
        } else {
            this.initExtensionBindings();
        }
    }

    public function initExtensionBindings(): Void {
        if (this.twitchServerInterface != null) {
            this.twitchServerInterface.unbindAll();
        }
        this.twitchServerInterface = new tool.twitch.SocketFunctionMapping(this.twitchServerSocket);
        this.twitchServerInterface.bind("connectionSuccessful", (_arg) -> this.updateTwitchData(true));
        this.twitchServerInterface.bind("legacyMessage", function(d: String) {
        try {
            var message: tool.TwitchMessage = tool.twitch.TwitchTools.stringToTwitchMessage(d);
            this.twitch.recentMessages.set(message.user, Sys.time());
            this.onTwitchMessage(message);
        } catch (var2:Dynamic) {
        }
    });
        this.twitchServerInterface.bind("bossAction", function(d: String) {
        try {
            var message: { var text: String; var user: String; } = tool.twitch.TwitchTools.stringToNamedMessage(d);
            if (message.user == this.data.twitchBossUser) {
                this.triggerBossAction(message.text);
            }
        } catch (var2:Dynamic) {
        }
    });
        this.twitchServerInterface.bind("chickenMessage", function(d: String): Void {
        try {
            var message = tool.twitch.TwitchTools.stringToNamedMessage(d);
            var chicken = en.tpet.CaptainChicken.getCurrent();
            if (chicken != null && {
                var messageUser = message.user;
                var current = en.tpet.CaptainChicken.getCurrent();
                current != null && current.userNick == messageUser;
            }) {
                var text = Std.string(message.text);
                chicken.say(text, null, null, null);
            }
        } catch (var1:Dynamic) {
        }
    
        });
    }

    public function disconnectTwitchExtension(): Void {
        if (this.twitchServerSocket != null && !this.twitchServerSocket.destroyed) {
            this.twitchServerSocket.sendMessage("disconnect", "");
            this.twitchServerSocket.destroy();
        }
        if (this.twitchServerInterface != null) {
            this.twitchServerInterface.unbindAll();
        }
    }

    public function sendTwitchExtensionMessage(type: String, data: String): Void {
        if (this.twitchServerSocket != null) {
            this.twitchServerSocket.sendMessage(type, data);
        }
    }

    public function onTwitchJoin(chan: String): Void {
    }

    public function refuseChatMessage(m: tool.TwitchMessage): Void {
        var isCommand: Bool;
        if (m.cmdId == null) {
            var var4: Array<tool.Cooldown.TwitchVote> = ([] : Array<tool.Cooldown.TwitchVote>);
            for (var11 in this.twitchVotes) {
                if (var11.isValidVote(m)) {
                    var4.push(var11);
                }
            }
            isCommand = var4.length > 0;
        } else {
            isCommand = true;
        }
        var var59: Bool;
        if (isCommand) {
            var heroCd: tool.Cooldown = this.hero.cd;
            var var37: Float = 30.0 * this.hero.cd.baseFps;
            var var21: Bool;
            if (heroCd.fastCheck.exists(817889280)) {
                var21 = true;
            } else {
                var var41: Float;
                heroCd._setF(817889280, var37, false);
                var21 = false;
            }
            var59 = !var21;
        } else {
            var59 = false;
        }
        if (var59) {
            var twitch2: tool.TwitchIrc = this.twitch;
            var var63: String = GetText.inlineL113(Lang.t, "Le support du chat a été désactivé par le streamer. Veuillez utiliser l'extension Twitch pour voter.", null);
            var var64: String = (twitch2.mainChannel == null ? "__main" : twitch2.mainChannel);
            twitch2.sendMessage(var64, var63);
        }
    }

    public function onTwitchMessage(m: tool.TwitchMessage): Void {
        for (e in this.twitchVotes) {
            if (!e.isSuspended()) {
                e.onTwitchMessage(m);
            }
        }
        if (m.cmdId != null) {
            var mCmdId: String = m.cmdId;
        } else {
            var var14: Bool;
            if (this.data.twitchChicken) {
                var mUser: String;
                mUser = m.user;
                var current: en.tpet.CaptainChicken;
                current = en.tpet.CaptainChicken.getCurrent();
                var14 = current != null && current.userNick == mUser;
            } else {
                var14 = false;
            }
            if (var14) {
                var chicken: en.tpet.CaptainChicken;
                chicken = en.tpet.CaptainChicken.getCurrent();
                if (Main.ME.options.twitchChickenSpeak && (m.firstWordIs(this.twitch.playerUser) || m.firstWordIs("@" + this.twitch.playerUser) || m.firstWordIs(this.twitch.playerDisplayName) || m.firstWordIs("@" + this.twitch.playerDisplayName))) {
                    var input1075 = Std.string(m.rawWithoutFirstWord());
                    chicken.say(input1075, null, null, null);
                }
                var healSkill: tool.mainSkills.Heal;
                healSkill = (cast this.hero.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal);
                var var31: Bool;
                if (!m.firstWordIs("heal") && !m.firstWordIs("potion") && !m.firstWordIs("life") || healSkill == null || !healSkill.canUse()) {
                    var31 = false;
                } else {
                    if (!Main.ME.options.twitchFreeChicken) {
                        var mainSkill: tool.mainSkills.HealCaptainChicken;
                        mainSkill = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
                        var31 = mainSkill != null && mainSkill.healCalls > 0;
                    } else {
                        var31 = true;
                    }
                }
                if (var31) {
                    this.log.twitch(GetText.inlineL113(Lang.t, "Votre Poulet ::user:: a choisi de vous soigner !", { _user: chicken.displayName }), null, 2875772, Assets.getItem("Flask1"));
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    var var101: Float;
                    heroCd._setF(819986432, 10.0 * this.hero.cd.baseFps, false);
                }
                var mainSkill3: tool.mainSkills.HealCaptainChicken;
                mainSkill3 = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
                if (mainSkill3 != null && mainSkill3.healCalls > 0 && m.firstWordIs("noheal")) {
                    this.log.twitch(GetText.inlineL113(Lang.t, "Votre Poulet ::user:: a refusé de vous soigner !", { _user: chicken.displayName }), null, 15741212, Assets.getItem("Flask1"));
                    var mainSkill2: tool.mainSkills.HealCaptainChicken;
                    mainSkill2 = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
                    if (mainSkill2 != null) {
                        mainSkill2.healCalls = 0;
                    }
                }
                if (m.firstWordIs("resign")) {
                    var twitch2: tool.TwitchIrc;
                    twitch2 = this.twitch;
                    var var152: String;
                    var152 = GetText.inlineL113(Lang.t, "::user:: a quitté le rôle de Poulet. Merci d'avoir prévenu :)", { _user: chicken.displayName });
                    var var154: String = (twitch2.mainChannel == null ? "__main" : twitch2.mainChannel);
                    twitch2.sendMessage(var154, var152);
                    this.log.twitch(GetText.inlineL113(Lang.t, "::user:: a choisi de ne plus être Poulet, un nouveau vote a été lancé.", { _user: chicken.displayName }), null, 16711680, Assets.getItem("Flask1"));
                    this.banCurrentChicken();
                }
            }
            var var46: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.curLevel.map.infos.flagsProps;
            var var178: Bool;
            if (null != null) {
                var178 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var178 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var178 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var46 != null) {
                            var178 = infosFlagsProps.metaFlags & 1 << cast(var46, Int) != 0;
                        } else {
                            var178 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var178 && m.user == this.data.twitchBossUser) {
                this.triggerBossAction(m.getFirstWord());
            }
        }
    }

    public function triggerBossAction(keyword: String): Void {
        var var25: Bool;
        if (this.cd.fastCheck.exists(251658240)) {
            var langT: GetText = Lang.t;
            var dataTwitchBossDisplayName: String = this.data.twitchBossDisplayName;
            var var12: CdInst = this.cd._getCdObject(251658240);
            var var71: Float = (((var12 == null ? 0.0 : var12.frames)) : Float) / this.cd.baseFps + 1.0;
            var var17:Int = if(var71>0.0){
                var var7 = Std.int(var71 + 0.5);
                var7<var71 ? var7+1 : var7;
            } else {
                if (var71 < 0.0) {
                    var var7 = Std.int(var71 - 0.5);
                    var7<var71 ? var7+1 : var7;
                } else {
                    0;
                }
            };
            var errorMessage: String = GetText.inlineL113(langT, "::user:: Attendez ::t:: sec avant de lancer une nouvelle attaque de boss", { _user: dataTwitchBossDisplayName, _t: var17 });
            if (this.data.twitchNewVoteSystem) {
                this.sendTwitchExtensionMessage("bossError", errorMessage);
            } else {
                var cd2: Cooldown;
                cd2 = this.cd;
                var var86: Float;
                var86 = 5.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(255852544)) {
                    var25 = true;
                } else {
                    var var91: Float;
                    cd2._setCd(255852544, var86, false, null);
                    var25 = false;
                }
                if (!var25) {
                    var twitch2: tool.TwitchIrc;
                    twitch2 = this.twitch;
                    var var116: String = (twitch2.mainChannel == null ? "__main" : twitch2.mainChannel);
                    twitch2.sendMessage(var116, errorMessage);
                }
            }
        } else {
            var boss: en.mob.Boss = (pr.Level.inlineL41(this.curLevel.entitiesByClass, 44161) : Array<en.mob.Boss>)[0];
            var hero2: en.Hero;
            var var128: Bool;
            if (boss != null && boss.life > 0 && !boss.destroyed && this.hero != null) {
                hero2 = this.hero;
                var128 = hero2.life > 0 && !hero2.destroyed;
            } else {
                var128 = false;
            }
            if (var128) {
                var keywordIsValid: Bool;
                keywordIsValid = true;
                var i: Int;
                var curLevelMap: LevelMap;
                var e: en.Mob;
                var n: Int;
                var wid: Float;
                var var56: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                var mobDmgTier3: Int;
                var a: tool.atk.AttackData;
                switch (keyword) {
                    case "bombs":
                        for (_ in 0...10) {
                            var r: Int;
                            r = 3;
                            var g: en.gr.TwitchEnemyGrenade;
                            g = new en.gr.TwitchEnemyGrenade(boss);
                            g.init();
                            var dx=(0.2 + Math.random() * 0.49999999999999994) * (Std.random(2) * 2 - 1);var dy=0.3+Math.random()*0.39999999999999997;g.throwFree(dx,-dy);
                            var var167: Float;
                            var167 = 3.0 + Math.random() * 0.5;
                            var gCd: tool.Cooldown;
                            gCd = g.cd;
                            var var173 = Math.ffloor(var167 * g.cd.baseFps * 1000.0) / 1000.0; var var47 = (cast gCd.fastCheck:haxe.ds.IntMap<tool.Cooldown.CdInst>).get(369098752);
                            var cdInst: tool.Cooldown.CdInst;
                            if (var47 != null && var173 < var47.frames && false) {
                            } else {
                                if (var173 <= 0.0 && var47 != null) {
                                    if (var47 != null) {
                                        gCd.cdList.remove(var47);
                                        var47.frames = 0.0;
                                        gCd.fastCheck.remove(var47.k);
                                    }
                                } else {
                                    if (var47 != null) {
                                        var47.frames = var173;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(369098752, var173);
                                        gCd.fastCheck.set(369098752, cdInst);
                                        gCd.cdList.push(cdInst);
                                    }
                                }
                            }
                            var var191: (Void -> Void);
                            var191 = () -> this.curLevel.fx.warnCircle((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24, 0.5, 16711680);
                            g.onAboutToExplode = var191;
                            g.onTrigger = () -> {
                                var e: tool.Team.TeamIterator;
                                var var109:Float;
                                var var142: Float;
                                var var25: Bool;
                                var var192:Bool;var var786:Bool;var var820:Float;var var822:Float;var intensityFromDist:Float;var var864:Float;var var866:Bool;
                                var parent2: Entity;
                                this.curLevel.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24, 16711680, 2154421);
                                if (boss._team == null) {
                                    e = null;
                                } else {
                                    var var103: tool.Team = boss._team;
                                    e = var103.opponentsIterator.reset(var103);
                                }
                                while (e.hasNext()) {
                                    var e1: Entity = e.next();
                                    if (e1.canBeHitBy(g)) {
                                        if (e1 == null) {
                                            var109 = 99999.0;
                                        } else {
                                            var gx=(g.cx+g.xr)*24.0;
                                            var gy=(g.cy+g.yr)*24.0-g.hei*0.5;
                                            var ex=(e1.cx+e1.xr)*24.0;
                                            var ey=(e1.cy+e1.yr)*24.0-e1.hei*0.5;
                                            var109=Math.sqrt((gx-ex)*(gx-ex)+(gy-ey)*(gy-ey));
                                        }
                                        var25 = var109 <= e1.radius + r * 24;
                                    } else {
                                        var25 = false;
                                    }
                                    if (var25) {
                                        var tr0_var9: level.LevelMap;
                                        var tr0_var129: level.LevelMap;
                                        var tr0_var16: level.LevelMap;
                                        var tr0_var215: level.LevelMap;
                                        var tr0_var41: level.LevelTypes.SpotFlags;
                                        var tr0_var231: level.LevelMap;
                                        var tr0_var35: level.LevelMap;
                                        var tr0_var322: level.LevelMap;
                                        var tr0_var332: level.LevelTypes.SpotFlags;
                                        var tr0_var354: Int;
                                        var tr0_var364: level.LevelMap;
                                        var tr0_var397: level.LevelMap;
                                        var tr0_var451: level.LevelMap;
                                        var tr0_var461: level.LevelTypes.SpotFlags;
                                        var tr0_var480: level.LevelMap;
                                        var tr0_var516: level.LevelMap;
                                        var tr0_var573: level.LevelMap;
                                        var tr0_var584: level.LevelTypes.SpotFlags;
                                        var tr0_var615: Int;
                                        var tr0_rtFlag0:Bool = false;
                                        var tr0_rtLimit0:Null<Int> = null;
                                        var tr0_rtOwner0:Entity = g;
                                        var tr0_var13: Bool;
                                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                            if (g._level == null) {
                                                tr0_var9 = null;
                                            } else {
                                                tr0_var9 = g._level.map;
                                            }
                                            var tr0_eCx: Int = e1.cx;
                                            var tr0_eCy: Int = e1.cy;
                                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                                        } else {
                                            tr0_var13 = false;
                                        }
                                        if (tr0_var13) {
                                            var192 = g.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                                        } else {
                                            var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                                            var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                                            var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                            var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                            if (tr0_rtLimit0 != null) {
                                                var tr0_var127: Int = tr0_var95;
                                                var tr0_var29: Int = tr0_var106;
                                                var tr0_var30: Int = tr0_var115;
                                                var tr0_var31: Int = tr0_var126;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var129 = null;
                                                } else {
                                                    tr0_var129 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var37: Bool;
                                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                                    if (tr0_rtFlag0) {
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var16 = null;
                                                        } else {
                                                            tr0_var16 = tr0_rtOwner0._level.map;
                                                        }
                                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                                } else {
                                                                    tr0_var37 = true;
                                                                }
                                                            } else {
                                                                tr0_var37 = false;
                                                            }
                                                        } else {
                                                            tr0_var37 = false;
                                                        }
                                                    } else {
                                                        tr0_var37 = false;
                                                    }
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                                var tr0_var40: Bool;
                                                if (!tr0_var37) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var215 = null;
                                                    } else {
                                                        tr0_var215 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                                        tr0_var40 = false;
                                                    } else {
                                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                                    }
                                                } else {
                                                    tr0_var40 = true;
                                                }
                                                var tr0_var341: Bool;
                                                if (tr0_var40) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var231 = null;
                                                    } else {
                                                        tr0_var231 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var44: Bool;
                                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                                        if (tr0_rtFlag0) {
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var35 = null;
                                                            } else {
                                                                tr0_var35 = tr0_rtOwner0._level.map;
                                                            }
                                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                                    } else {
                                                                        tr0_var44 = true;
                                                                    }
                                                                } else {
                                                                    tr0_var44 = false;
                                                                }
                                                            } else {
                                                                tr0_var44 = false;
                                                            }
                                                        } else {
                                                            tr0_var44 = false;
                                                        }
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                    var tr0_var45: Bool;
                                                    if (!tr0_var44) {
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var322 = null;
                                                        } else {
                                                            tr0_var322 = tr0_rtOwner0._level.map;
                                                        }
                                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                                            tr0_var45 = false;
                                                        } else {
                                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                                        }
                                                    } else {
                                                        tr0_var45 = true;
                                                    }
                                                    tr0_var341 = !tr0_var45;
                                                } else {
                                                    tr0_var341 = true;
                                                }
                                                if (tr0_var341) {
                                                    var192 = false;
                                                } else {
                                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                                    if (tr0_var350) {
                                                        tr0_var127 = tr0_var106;
                                                        tr0_var29 = tr0_var95;
                                                        tr0_var30 = tr0_var126;
                                                        tr0_var31 = tr0_var115;
                                                    }
                                                    if (tr0_var30 < tr0_var127) {
                                                        var tr0_var351: Int = tr0_var127;
                                                        tr0_var127 = tr0_var30;
                                                        tr0_var30 = tr0_var351;
                                                        var tr0_var352: Int = tr0_var29;
                                                        tr0_var29 = tr0_var31;
                                                        tr0_var31 = tr0_var352;
                                                    }
                                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                                    var tr0_var49: Int = tr0_var29;
                                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                                    var tr0_var361: Bool = true;
                                                    if (tr0_var350) {
                                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var364 = null;
                                                            } else {
                                                                tr0_var364 = tr0_rtOwner0._level.map;
                                                            }
                                                            var tr0_var58: Bool;
                                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                                if (tr0_rtFlag0) {
                                                                    if (tr0_rtOwner0._level == null) {
                                                                        tr0_var397 = null;
                                                                    } else {
                                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                                    }
                                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                                            } else {
                                                                                tr0_var58 = true;
                                                                            }
                                                                        } else {
                                                                            tr0_var58 = false;
                                                                        }
                                                                    } else {
                                                                        tr0_var58 = false;
                                                                    }
                                                                } else {
                                                                    tr0_var58 = false;
                                                                }
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                            var tr0_var60: Bool;
                                                            if (!tr0_var58) {
                                                                if (tr0_rtOwner0._level == null) {
                                                                    tr0_var451 = null;
                                                                } else {
                                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                                }
                                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                                    tr0_var60 = false;
                                                                } else {
                                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                                }
                                                            } else {
                                                                tr0_var60 = true;
                                                            }
                                                            if (!tr0_var60) {
                                                                tr0_var361 = false;
                                                                break;
                                                            }
                                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                                            tr0_var360 = tr0_var471;
                                                            if (tr0_var471 < 0) {
                                                                tr0_var49 += tr0_var50;
                                                                tr0_var360 += tr0_var353;
                                                            }
                                                        }
                                                    } else {
                                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var480 = null;
                                                            } else {
                                                                tr0_var480 = tr0_rtOwner0._level.map;
                                                            }
                                                            var tr0_var571: Bool;
                                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                                if (tr0_rtFlag0) {
                                                                    if (tr0_rtOwner0._level == null) {
                                                                        tr0_var516 = null;
                                                                    } else {
                                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                                    }
                                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                                            } else {
                                                                                tr0_var571 = true;
                                                                            }
                                                                        } else {
                                                                            tr0_var571 = false;
                                                                        }
                                                                    } else {
                                                                        tr0_var571 = false;
                                                                    }
                                                                } else {
                                                                    tr0_var571 = false;
                                                                }
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                            var tr0_var581: Bool;
                                                            if (!tr0_var571) {
                                                                if (tr0_rtOwner0._level == null) {
                                                                    tr0_var573 = null;
                                                                } else {
                                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                                }
                                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                                    tr0_var581 = false;
                                                                } else {
                                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                                }
                                                            } else {
                                                                tr0_var581 = true;
                                                            }
                                                            if (!tr0_var581) {
                                                                tr0_var361 = false;
                                                                break;
                                                            }
                                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                                            tr0_var360 = tr0_var594;
                                                            if (tr0_var594 < 0) {
                                                                tr0_var49 += tr0_var50;
                                                                tr0_var360 += tr0_var353;
                                                            }
                                                        }
                                                    }
                                                    var192 = tr0_var361;
                                                }
                                            } else {
                                                var tr0_var598: Int = tr0_var95;
                                                var tr0_var599: Int = tr0_var106;
                                                var tr0_var600: Int = tr0_var115;
                                                var tr0_var601: Int = tr0_var126;
                                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                                    var192 = false;
                                                } else {
                                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                                    if (tr0_var611) {
                                                        tr0_var598 = tr0_var106;
                                                        tr0_var599 = tr0_var95;
                                                        tr0_var600 = tr0_var126;
                                                        tr0_var601 = tr0_var115;
                                                    }
                                                    if (tr0_var600 < tr0_var598) {
                                                        var tr0_var612: Int = tr0_var598;
                                                        tr0_var598 = tr0_var600;
                                                        tr0_var600 = tr0_var612;
                                                        var tr0_var613: Int = tr0_var599;
                                                        tr0_var599 = tr0_var601;
                                                        tr0_var601 = tr0_var613;
                                                    }
                                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                                    var tr0_var624: Int = tr0_var599;
                                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                                    var tr0_var626: Bool = true;
                                                    if (tr0_var611) {
                                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                                tr0_var626 = false;
                                                                break;
                                                            }
                                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                                            tr0_var623 = tr0_var633;
                                                            if (tr0_var633 < 0) {
                                                                tr0_var624 += tr0_var625;
                                                                tr0_var623 += tr0_var614;
                                                            }
                                                        }
                                                    } else {
                                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                                tr0_var626 = false;
                                                                break;
                                                            }
                                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                                            tr0_var623 = tr0_var643;
                                                            if (tr0_var643 < 0) {
                                                                tr0_var624 += tr0_var625;
                                                                tr0_var623 += tr0_var614;
                                                            }
                                                        }
                                                    }
                                                    var192 = tr0_var626;
                                                }
                                            }
                                        }
                                    } else {
                                        var192 = false;
                                    }
                                    if (var192) {
                                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(boss, 8, null);
                                        tool.atk.AttackUtils.hit(a, e1);
                                        if (a.isSuccess()) {
                                            e1.bump(0.0, -0.2, null);
                                        }
                                    }
                                }
                                if (g._level != null) {
                                    var gen:Null<Int> = null; var loot:Null<Int>=null;        var var75: Null<Int> = 5;var meta:Null<Int>=null;var visual:Null<Int>=null;
                                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
                                    if (gen != null) {
                                        var786 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
                                    } else {
                                        if (loot != null) {
                                            var786 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                                        } else {
                                            if (var75 != null) {
                                                var786 = infosFlagsProps.gameplayFlags & 1 << cast(var75, Int) != 0;
                                            } else {
                                                if (meta != null) {
                                                    var786 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                                                } else {
                                                    if(visual!=null) var786=infosFlagsProps.visualFlags & 1 << cast(visual,Int) != 0; else var786=true;
                                                }
                                            }
                                        }
                                    }
                                    if (var786) {
                                        for (var19 in g._level.listCurrentQuadElements) {
                                            if (var19 == null) {
                                                var820 = 99999.0;
                                            } else {
                                                if (var19 == null) {
                                                    var822 = 99999.0;
                                                } else {
                                                    var h=0.020833333333333332;var dx=g.cx+g.xr-(var19.cx+var19.xr);
                                                    var dy=g.cy+g.yr-h*g.hei-(var19.cy+var19.yr-h*var19.hei);var822=dx*dx+dy*dy;
                                                }
                                                var820 = Math.sqrt(var822);
                                            }
                                            if (var820 < r) {
                                                var var864 = 8.0 * g.getIntensityFromDist(var19,r);
                                                if(var864 <= 0.0){
                                                    continue;
                                                }
                                                var var866=true;
                                                if (g.parent != null) {
                                                    var parent:Entity=g.parent;var866=Std.is(parent,en.Hero);
                                                }
                                                if (var866) {
                                                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var864, null, var19);
                                                } else {
                                                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, var864, null, var19);
                                                }
                                            }
                                        }
                                    }
                                }
                                return;
                            };
                        }
                    case "flies":
                        for(_ in 0...8){
                            e = en.Mob.create("Fly", this.curLevel, boss.cx, boss.cy, this.curLevel.map.mobDmgTier);
                            e.bump((0.3 + Math.random() * 0.5) * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.2), null);
                            e.setAffectS(63, 3.0);
                            e.setAffectS(8, 0.7 + Math.random() * 0.8);
                            e.setNemesisTarget(this.hero);
                        }
                    case "rain":
                        var n = Std.int(cast 25);
                        var wid = 24.0 * (cast 20);
                        for (i in 0...n) {
                            if (Data.truelle == null) {
                                var56 = null;
                            } else {
                                var56 = Data.truelle.byId.get("TwitchBossRainDmg");
                            }
                            a = tool.atk.AttackUtils.createFromMob(null, ((var56==null ? null : var56.value0):Array<Float>), this.curLevel.map.mobDmgTier);
                            var ang: Float;
                            ang = 1.37;
                            var b: en.bu.MagicBall;
                            b = new en.bu.MagicBall(boss, a, ang, 0.15 + Math.random() * 0.15, 8408543);
                            b.init();
                            b.initOrigin((boss.cx + boss.xr) * 24.0 - 120.0 - wid * 0.5 + i / (n - 1) * wid + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5 - 360.0);
                            b.ignoreWalls = true;
                            b.maxDist = (cast 11) * 4.0 * 24.0;
                            var var301: Float;
                            var amount:Float=cast 3;var301=Math.random()*amount;
                            b.bulletDelayF = (var301 <= 0.0 ? 0.0 : 60.0 * var301);
                        }
                    case "zombies":
                        for(_ in 0...8){
                            e = en.Mob.create("Zombie", this.curLevel, boss.cx, boss.cy, this.curLevel.map.mobDmgTier);
                            e.bump((0.3 + Math.random() * 0.5) * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.2), null);
                            e.setAffectS(63, 3.0);
                            e.setAffectS(8, 0.7 + Math.random() * 0.8);
                            e.setNemesisTarget(this.hero);
                        }
                    default:
                        keywordIsValid = false;
                }
                if (keywordIsValid) {
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var var357: Float;
                    cd3._setCd(251658240, (cast 20) * this.cd.baseFps, false, null);
                }
                if (this.cd.fastCheck.exists(251658240)) {
                    var var393: CdInst;
                    var393 = this.cd._getCdObject(251658240);
                    if (var393 == null) {
                        throw 'cannot bind onComplete(${251658240}): cooldown ${251658240} isn\'t running';
                    }
                    var393.cb = function() {
                        var var28: String;
                        if (this.data.twitchNewVoteSystem) {
                            this.sendTwitchExtensionMessage("bossSkills", haxe.format.JsonPrinter.print({ options: tool.vote.BecomeBoss.ALL_COMMANDS }, null, null));
                        } else {
                            var arg0Twitch: tool.TwitchIrc = this.twitch;
                            var var26: String = GetText.inlineL113(Lang.t, "::user:: Attaques de boss disponibles : ::cmds::", { _user: this.data.twitchBossDisplayName, _cmds: "\"" + tool.vote.BecomeBoss.ALL_COMMANDS.join("\", \"") + "\"" });
                            if (arg0Twitch.mainChannel == null) {
                                var28 = "__main";
                            } else {
                                var28 = arg0Twitch.mainChannel;
                            }
                            arg0Twitch.sendMessage(var28, var26);
                        }
                    };
                }
            }
        }
    }

    public function onTwitchSubscribe(msgId: String, subscriber: String, giftSentBy: String): Void {
        var log2: LogManager = this.log;
        var var43: String = GetText.inlineL113(Lang.t, "Nouvel abonné : ::user::", { _user: "@" + subscriber });
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("NewSubscriber");
        log2.twitch(var43, null, 9203936, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
        if (this.hero.cd.fastCheck.exists(824180736)) {
            this.twitchParallelSubscribers++;
        } else {
            this.twitchParallelSubscribers--;
        }
        var twitchParallelSubscribers2: Int = this.twitchParallelSubscribers;
        var var63: Int = Std.int(cast 6);
        var var65: Int;
        if (twitchParallelSubscribers2 < 0) {
            var65 = 0;
        } else {
            if (var63 < twitchParallelSubscribers2) {
                var65 = var63;
            } else {
                var65 = twitchParallelSubscribers2;
            }
        }
        this.twitchParallelSubscribers = var65;
        var min: Float = cast 5;
        var max: Float = cast 30;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(826277888, (max - (max - min) * this.twitchParallelSubscribers / Std.int(cast 6)) * this.hero.cd.baseFps, false);
        var heroCd2: tool.Cooldown = this.hero.cd;
        var heroCd3: tool.Cooldown = this.hero.cd;
        var get4: tool.Cooldown.CdInst = this.hero.cd.fastCheck.get(826277888);
        var var110: Float = (get4 == null ? 0.0 : get4.frames);
        heroCd2._setF(824180736, (var110 / this.hero.cd.baseFps + 10.0) * heroCd3.baseFps, false);
    }

    public function launchChickenVote(): Void {
        for (e in (cast pr.Level.inlineL41(this.curLevel.entitiesByClass, 26113) : Array<en.tpet.CaptainChicken>)) {
            if (e.life > 0 && !e.destroyed) {
                e.depop();
            }
        }
        new tool.vote.BecomeChicken();
    }

    public function banCurrentChicken(): Void {
        var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var user: String = (current == null ? null : current.userNick);
        var current2: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var var5: String = (current2 == null ? null : current2.userNick);
        if (var5 == null) {
            return;
        }
        this.data.twitchBans.set(user, true);
        var mainSkill: tool.mainSkills.HealCaptainChicken = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
        if (mainSkill != null) {
            mainSkill.healCalls = 0;
        }
        this.launchChickenVote();
    }

    public function killTwitchVotes(c: Class<Dynamic>): Void {
        for (v in this.twitchVotes) {
            if (c != null && !Std.is(v, c)) {
                continue;
            }
            v.destroy();
        }
    }

    public function getUniqId(): Int {
        return this.data.uniq++;
    }

    public function unlockVortexBadSeedHead(): Void {
        var badSeedHeadItem: String = "VortexBadSeed";
        if (this.user.itemMeta.hasUnlockedItem(badSeedHeadItem)) {
            return;
        }
        this.user.itemMeta.unlockItem(badSeedHeadItem);
        this.delayer.addS(null, () -> this.log.head(badSeedHeadItem), 2.0);
    }

    public function genSecretLevel(refLevel: pr.Level, item: tool.InventItem): LevelMap {
        var lvlDat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get("Challenge");
        var lgen: LevelGen = new LevelGen(Boot.tryRender);
        var lvlSeed: Int = this.data.gameSeed + this.getUniqId();
        var maps: Array<LevelMap> = lgen.generate(this.user, lvlSeed, lvlDat);
        for (map in maps) {
            map.mobDmgTier = refLevel.map.mobDmgTier;
            map.lootLevel = refLevel.map.lootLevel;
        }
        var levels: Array<pr.Level> = ([] : Array<pr.Level>);
        for (map in maps) {
            var lvl: pr.Level;
            lvl = new pr.Level(this, map, refLevel, true, (null : cine.LevelTransition));
            var tc: en.inter.TreasureChest;
            tc = (pr.Level.inlineL41(lvl.entitiesByClass, 5789) : Array<en.inter.TreasureChest>)[0];
            tc.addContent(item);
            var i: Int;
            i = 0;
            var var58: Int;
            var58 = Std.int(cast 8);
            var var59: Int;
            var59 = var58 * lvl.map.lootLevel;
            while (i < var59) {
                i++;
                tc.addContent(tool.InventItem.fromItem("Cell", null));
            }
            if ((cast 1) != 0.0) {
                tc.addContent(tool.InventItem.fromItem((this.data._twitchMode && this.data.twitchCommunityScroll ? "TwitchAnyUp" : "AnyUp"), null));
            }
            if (!this.user.itemMeta.hasRevealedItem("P_Caltrops")) {
                tc.addBlueprint("P_Caltrops");
            }
            lvl.finalizeCreation();
            levels.push(lvl);
        }
        return levels[0].map;
    }

    public function hasRevealedAllFriendsSkin(): Bool {
        if (!this.user.itemMeta.hasRevealedItem("Blasphemous") && !this.hero.hasBlueprint("Blasphemous") || !this.user.itemMeta.hasRevealedItem("HyperLightDrifter") && !this.hero.hasBlueprint("HyperLightDrifter") || !this.user.itemMeta.hasRevealedItem("HollowKnight") && !this.hero.hasBlueprint("HollowKnight") || !this.user.itemMeta.hasRevealedItem("Guacamelee") && !this.hero.hasBlueprint("Guacamelee") || !this.user.itemMeta.hasRevealedItem("CurseofTheDeadGods") && !this.hero.hasBlueprint("CurseofTheDeadGods") || !this.user.itemMeta.hasRevealedItem("Skul") && !this.hero.hasBlueprint("Skul") || !this.user.itemMeta.hasRevealedItem("ShovelKnight") && !this.hero.hasBlueprint("ShovelKnight") || !this.user.itemMeta.hasRevealedItem("HotlineMiamiChicken") && !this.hero.hasBlueprint("HotlineMiamiChicken") || !this.user.itemMeta.hasRevealedItem("KatanaZero") && !this.hero.hasBlueprint("KatanaZero") || !this.user.itemMeta.hasRevealedItem("RiskOfRain") && !this.hero.hasBlueprint("RiskOfRain") || !this.user.itemMeta.hasRevealedItem("Terraria") && !this.hero.hasBlueprint("Terraria") || !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.hero.hasBlueprint("SlayTheSpire")) {
            return false;
        }
        return true;
    }

    public function canSpawnEvents(): Bool {
        if (this.user.userStats.runs >= Std.int(cast 6)) {
            return !this.get_isInSubMode();
        }
        return false;
    }

    public function isCompatibleHead(headId: String): Bool {
        var heroSkin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = this.user.getHeroSkinInfos();
        if (heroSkin == null) {
            return false;
        }
        if (heroSkin.onlyDefaultHead && headId != "BaseFlame") {
            return false;
        }
        var heroSkinIncompatibleHeads: Array<{ var head: String; }> = heroSkin.incompatibleHeads;
        var heroSkinIncompatibleHeadsIndex: Int = 0;
        while (heroSkinIncompatibleHeadsIndex < heroSkinIncompatibleHeads.length) {
            var item = heroSkinIncompatibleHeads[heroSkinIncompatibleHeadsIndex++];
            if (item.head == headId) {
                return false;
            }
        }
        return heroSkin.head;
    }

    public function loadMainLevel(cine_: cine.LevelTransition, id: String, activate: Bool = false, forcedSeed: Null<Int>): Void {
        var self=this;
        var var1015: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var refreshWeapon2: ((Int, tool.InventItem, tool.InventItem) -> Void);
        var var1100: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var187: ((Float) -> Void);
        tool.log.LogUtils.logInformation("Loading level " + id, cast { fileName: "src/pr/Game.hx", lineNumber: 805, className: "pr.Game", methodName: "loadMainLevel" });
        var var12: Dynamic = Data.level.byId.get(id);
        var levelInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = var12;
        var isInRichterMode: Bool = Std.is(this.hero, en.hero.Richter) || id == "RichterCastle";
        if (!this.get_isInSubMode()) {
            if (id == "PrisonStart") {
                this.serverStats = { runNum:this.user.userStats.runs,isCustom:this.data.cgData!=null,hasMods:this.user.activeMods!=null&&this.user.activeMods.length>0,bossRune:this.user.br_numActivated(),endKind:null,meta:(cast this.user.itemMeta.getAllMetaUnlocked()),forge:[for(i in 1...this.user.itemMeta.f_getMaxUpgradeLevel()+1)this.user.itemMeta.f_getRawInvestedRatio(i)],history:[]};
            }
            if (this.data.cgData != null && this.data.cgData.randomSkin && (id == "PrisonStart" || this.data.cgData.randomSkinEveryLevel && levelInfos.group == 0)) {
                var availableSkins: Array<String> = this.user.itemMeta.listSkinAvailable();
                var availableSkins1:Array<String>=[];var skinIndex=0;var skinList=(cast availableSkins:Array<String>);while(skinIndex<skinList.length){var el=skinList[skinIndex];skinIndex++;if(self.data.cgData.skinsLocked.indexOf(el,null)==-1)availableSkins1.push(el);}
                if(availableSkins1.length>0){
                    var skinMax=availableSkins1.length-1;var newSkin=availableSkins1[Std.random(skinMax+1)];
                    if (!this.hero.initDone) {
                        var user3: User = this.user;
                        var var238: String = newSkin;
                        if (newSkin == null) {
                            var238 = "PrisonerDefault";
                        }
                        try {
                            var itemCheck:Data.Item=Data.item.byId.get(var238);if(itemCheck==null){
                                var238 = "PrisonerDefault";
                            }
                        } catch (var12:Dynamic) {
                            var238 = "PrisonerDefault";
                        }
                        if ((cast Data.item.byId.get(var238) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group != 13) {
                            throw var238 + " is not a Skin ID !";
                        }
                        @:privateAccess user3.heroSkin=var238;
                    } else {
                        this.hero.applySkin(newSkin);
                    }
                }
            } else {
                if (levelInfos.group == 0 && this.user.getHeroSkinInfos().consoleCmdId == "hotlineMiami") {
                    var user4: User = this.user;
                    var var260 = ([] : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
                    for (var264 in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>)) {
                        if (var264.consoleCmdId == "hotlineMiami" && var264.item != self.user.getHeroSkinInfos().item) {
                            var260.push(var264);
                        }
                    }
                    var var276: String = var260[Std.random(2)].item;
                    if (var276 == null) {
                        var276 = "PrisonerDefault";
                    }
                    try {
                        var itemCheck:Data.Item=Data.item.byId.get(var276);if(itemCheck==null){
                            var276 = "PrisonerDefault";
                        }
                    } catch (var12:Dynamic) {
                        var276 = "PrisonerDefault";
                    }
                    if ((cast Data.item.byId.get(var276) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group != 13) {
                        throw var276 + " is not a Skin ID !";
                    }
                    user4.heroSkin = var276;
                }
            }
            if (this.data.cgData != null && this.data.cgData.randomHead && (id == "PrisonStart" || this.data.cgData.randomHeadEveryLevel && levelInfos.group == 0)) {
                var availableHeads=[for(el in this.user.itemMeta.listHeadsAvailable())if(self.data.cgData.headsLocked.indexOf(el,null)==-1 && self.isCompatibleHead(el))el];
                if (availableHeads.length > 0) {
                    var user5: User = this.user;
                    var headMax=availableHeads.length-1;var var324=availableHeads[Std.random(headMax+1)];
                    if (var324 == null) {
                        var324 = "BaseFlame";
                    }
                    try {
                        var itemCheck:Data.Item=Data.item.byId.get(var324);if(itemCheck==null){
                            var324 = "BaseFlame";
                        }
                    } catch (var12:Dynamic) {
                        var324 = "BaseFlame";
                    }
                    if ((cast Data.item.byId.get(var324) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group != 14) {
                        throw var324 + " is not a Skin ID !";
                    }
                    user5.heroHeadSkin = var324;
                }
            }
            if (this.serverStats != null) {
                this.updateServerStatsHistory();
                this.serverStats.history.push({ level: id, brut: -1, surv: -1, tact: -1, cellsEarned: 0, time: -1 });
            }
        }
        if (this.hero != null) {
            this.hero.clean();
        }
        Assets.lib.resetUsed();
        if (!isInRichterMode) {
            this.data.sync(this, id);
            if (!this.get_isInSubMode()) {
                tool.Save.syncGameData(this.user, this.data, this);
            }
        }
        Boot.tryRender();
        if (id == "RichterCastle") {
            if (!Std.is(this.hero, en.hero.Richter)) {
                this.hero = en.Hero.create(this, "Richter");
            }
            if (this.curLevel != null) {
                for (power in this.curLevel.powers) {
                    if (!power.destroyed) {
                        power.destroyed = true;
                        if (!power.owner.destroyed && power.owner._level != null) {
                            power.onEnd();
                        }
                    }
                    power.onDispose();
                }
                var curLevelPowers: Array<Power> = cast this.curLevel.powers;
                curLevelPowers.splice(0, curLevelPowers.length);
            }
        } else {
            if (Std.is(this.hero, en.hero.Richter)) {
                this.hero = en.Hero.create(this, "Beheaded");
            }
        }
        var cache: haxe.ds.StringMap<Dynamic> = hxd.res.Loader.currentInstance.cache;
        var r: { function hasNext(): Bool; function next(): Dynamic; } = cache.iterator();
        while (r.hasNext()) {
            var12 = r.next();
            var r1: hxd.res.Resource = var12;
            var res=Std.downcast(r1,hxd.res.Resource);
            if(res==null)continue;
            if(res.entry.get_path().substr(0,5)=="music" && Assets.PRELOAD_SUB_MUSICS.indexOf(res.entry.get_path(),null)<0)cache.remove(res.entry.get_path());
        }
        this.user.story.onLoadMainLevel(this, id);
        tool.atk.AttackData.initPool(200);
        if (this.hero != null) {
            this.hero.activeSkillsManager.clearSavedItemCooldowns();
            this.hero.cleanDOT();
            if(levelInfos.group==1||levelInfos.id=="BossRushHUB"||this.isBossRush()){            this.user.deathCells = 0;
                this.hero.restoreDepletedItems();
                if (this.curLevel != null && this.curLevel.map.id == "Distillery" && this.hero.cd.fastCheck.exists(775946240)) {
                    Achievements.setAchievement(EAchievement.FEAT_FINISHLEVEL_NOLAUNCHER);
                }
                if (!this.get_isInSubMode() && this.curLevel != null && this.curLevel.map.id != "PrisonStart") {
                    var data4: tool.GameData = this.data;
                    var var417: Null<Int>;
                    if (data4.gameFlags.exists("FlawlessBiome")) {
                        var417 = data4.gameFlags.get("FlawlessBiome");
                    } else {
                        var417 = 0;
                    }
                    if (cast(var417, Int) > 0) {
                        this.unlockVortexBadSeedHead();
                    }
                }
                if (this.curLevel != null && this.curLevel.map.id == "Greenhouse" && (this.hero.inventory.hasItem("SpawnFriendlyHardy") || this.hero.inventory.hasItem("ExplodeFriendlyHardy")) && !this.hero.cd.fastCheck.exists(778043392) && tool.HeadCheckHelper.unlockHead("MushroomBoi")) {
                    this.delayer.addS(null, () -> self.log.head("MushroomBoi"), 2.0);
                }}else{            this.data.killCount = 0;
                this.data.maxKillCount = 0;
                if (!this.get_isInSubMode() && id != "PrisonStart") {
                    this.data.gameFlags.set("FlawlessBiome", 1);
                }
                var var80: HUD = HUD.ME;
                var80.killCount.setIcon(Assets.fx.getTile("iconPerfect"));
                var80.killCount.setValue(0, false);
                var80.killCount.onResize();}
        }
        var powers: Array<Power> = null;
        if (this.curLevel != null) {
            this.data.saveLevelGameTime(this.curLevel.map.id);
            if (Main.ME.options.speedrunMode && !activate) {
                this.user.userStats.speedrunData.onLevelSaveGameTime(this.curLevel.map.id);
            }
            powers = cast this.curLevel.powers;
        }
        if (Main.ME.options.speedrunMode) {
            HUD.ME.initSpeedrunPanel();
        }
        for (e in this.twitchVotes) {
            e.initGfx();
        }
        for(lvl in this.subLevels){
            if (lvl.root != null) {
                var lvlRoot: h2d.Layers = lvl.root;
                if (lvlRoot != null && lvlRoot.parent != null) {
                    lvlRoot.parent.removeChild(lvlRoot);
                }
            }
            lvl.disposeImmediately();
        }
        this.subLevels = ([] : Array<pr.Level>);
        this.curLevel = null;
        var lInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = null;
        tool.mod.script.ScriptManager.get_instance().loadLevel(id);
        lInfos = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(levelInfos);
        var var490: Array<GameplayMod>;
        if (this.data.cgData != null && !isInRichterMode) {
            var490 = this.data.cgData.getGameplayMods();
        } else {
            var490 = ([] : Array<GameplayMod>);
        }
        this.gameplayMods = var490;
        if (this.data._twitchMode && this.nextTwitchGameplayMod != null) {
            var gameplayMods2: Array<GameplayMod> = cast this.gameplayMods;
            this.gameplayMods = gameplayMods2.concat([this.nextTwitchGameplayMod]);
        }
        if (id == "PrisonStart" && !this.isScoring() && this.user.br_getDifficulty() >= 3) {
            var var512: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = ([] : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>);
            for (var518 in (cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
                if(var518.group==0 && !{var gen:Null<Int>=16;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=null;var visual:Null<Int>=null;
                    var fp=var518.flagsProps;
                    if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;}){
                    var512.push(var518);
                }
            }
            var validLevels: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = var512;
            var scrollCount: Int = Std.random(4);
            var stringMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
            var allLevels=(cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>);var idx=0;while(idx<allLevels.length){var l=allLevels[idx++];
                stringMap.set(l.id, false);
            }
            this.bonusQuarterScrollLevels = stringMap;
            for(_ in 0...scrollCount){
                var validLevelsLength: Int = validLevels.length;
                var random2: Int = Std.random(validLevelsLength - 1 + 1);
                var l = validLevels[random2];
                validLevels.remove(l);
                this.bonusQuarterScrollLevels.set(l.id, true);
            }
        }
        var hasExplorationBonusIncentive: Bool = false;
        var isCursedLevel: Bool = false;
        this.cursedChestsBonusChance = 0.0;
        if (!this.get_isInSubMode()) {
            if (id == this.data.currentIncentivizedLevel) {
                hasExplorationBonusIncentive = true;
            }
            this.chooseNextIncentiveLevel(lInfos);
            if (this.nextCursedLevels.indexOf(id, null) != -1 || ui.Console.ME.flags.exists("allCursedLevels")) {
                this.data.currentCursedLevel = id;
                this.cursedLevelsCount++;
                this.cursedChestsBonusChance = 0.1;
            }
            if (this.data.currentCursedLevel == id) {
                isCursedLevel = true;
            }
            this.chooseNextCursedLevels(lInfos);
        }
        if (id == "PrisonStart" && !this.isScoring()) {
            this.shopTypeChance = 0;
        }
        if (this.spawnMimicInNextLevel) {
            tool.log.LogUtils.logWarning("Failed to spawn random shop mimic in last level. Current Level = " + id, cast { fileName: "src/pr/Game.hx", lineNumber: 1048, className: "pr.Game", methodName: "loadMainLevel" });
        }
        if(tool.utils.GameUtils.haveVisitedBiome("Bank")||Main.ME.options.assistMode.lockMimicSpawn){        this.shopMimicBiomeDepth = null;
            this.spawnMimicInNextLevel = false;
            this.data.gameFlags.set("shopMimicSpawned", 1);}else         if (this.shopMimicBiomeDepth != null && lInfos.worldDepth >= cast(this.shopMimicBiomeDepth, Int) && !this.get_isInSubMode() && this.user.userStats.hasSeenMob("ShopMimic") && this.user.br_getDifficulty() > 0) {
            this.shopMimicBiomeDepth = null;
            this.spawnMimicInNextLevel = true;
            this.data.gameFlags.set("shopMimicSpawned", 1);
        }
        var lgen: LevelGen = new LevelGen(Boot.tryRender);
        var var616: Int = this.data.gameSeed + this.getUniqId();
        if(forcedSeed!=null)var616=cast(forcedSeed,Int);
        var maps: Array<LevelMap> = lgen.generate(this.user, var616, lInfos);
        var extras: Array<MobGenInfos> = ([] : Array<MobGenInfos>);
        var bonusTotalMobCount: Int = 0;
        var m: MobGenInfos;
        if (this.hasGameplayMod(GameplayMod.ExtraFlyingBois)) {
            m = new MobGenInfos("BatKamikaze", cast 3);
            extras.push(m);
            m = new MobGenInfos("Fly", cast 5);
            m.setPack(2, 3);
            extras.push(m);
        }
        var m1: MobGenInfos;
        if (this.hasGameplayMod(GameplayMod.InvisibleMobs)) {
            m1 = new MobGenInfos("Fogger", cast 6);
            extras.push(m1);
        }
        if (this.hasGameplayMod(GameplayMod.SpikedMushrooms)) {
            m1 = new MobGenInfos("Spiker", cast 3);
            extras.push(m1);
        }
        if (this.hasGameplayMod(GameplayMod.BulletHell)) {
            m1 = new MobGenInfos("Mage360", cast 6);
            m1.setPack(2, null);
            extras.push(m1);
        }
        if (isCursedLevel) {
            var var645: Array<{ var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = ([] : Array<{ var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>);
            for (var122 in (cast (cast (Data.mob.all)) : Array<{ var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>)) {
                if (MobTools.hasTag(var122, "Cursed")) {
                    var645.push(var122);
                }
            }
            var cursedMobs: Array<{ var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = var645;
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            var count: Int = Std.int(cast 9);
            var maxVariation: Int = Std.int(cast 2);
            var var659: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var659;
            count += ((Std.int(var659) & 1073741823) : Int) % ((maxVariation + 1) : Int);
            for(_ in 0...count){
                var chosenMob: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }=rseed.arrayPick((cast cursedMobs : Array<Dynamic>));
                var addedToExistingExtra: Bool = false;
                for (extra in extras) {
                    if (extra.mobId == chosenMob.id) {
                        var extraMaxSpawn: Null<Int> = extra.maxSpawn;
                        extra.setMaxSpawn(cast(extraMaxSpawn, Int) + 1);
                        addedToExistingExtra = true;
                    }
                }
                if (addedToExistingExtra) {
                    continue;
                }
                m=new MobGenInfos(chosenMob.id);
                m.setMaxSpawn(1);
                extras.push(m);
            }
            bonusTotalMobCount += count;
        }
        lgen.genMobs(this.user, maps, extras, bonusTotalMobCount);
        Boot.tryRender();
        var isSecret: Bool = false;
        for (i in 0...maps.length) {
            new pr.Level(this, maps[i], null, isSecret, i > 0, cine_);
            Boot.tryRender();
        }
        if (isCursedLevel) {
            var lootBonus: Int = Std.int(cast 1);
            for (map in maps) {
                map.lootLevel += lootBonus;
            }
            for (level_ in this.subLevels) {
                level_.isCursed = true;
            }
        }
        var user6: User = this.user;
        var var704: Array<pr.Level> = ([] : Array<pr.Level>);
        for (var708 in this.subLevels) {
            if (!var708.isSecret) {
                var704.push(var708);
            }
        }
        var var713=[for(el in (cast var704:Array<pr.Level>))el.map];
        var lootGen: level.LootGen = new level.LootGen(user6, var713, maps[0].seed, this.data.tierDistribution, this.hero, hasExplorationBonusIncentive);
        Boot.tryRender();
        for (lvl in this.subLevels) {
            lvl.finalizeCreation();
            Boot.tryRender();
        }
        if (id == "PrisonStart" && this.isScoring()) {
            this.hero.awake = false;
        }
        this.activateSubLevel(maps[0], null, false);
        if (powers != null && this.curLevel != null) {
            this.curLevel.powers = powers;
        }
        Boot.tryRender();
        if (this.isBossRush()) {
            this.bossRush.onLevelActivated();
        }
        if (this.gameplayMods.length > 0) {
            for (i in 0...this.gameplayMods.length) {
                if(this.gameplayMods[i]==this.nextTwitchGameplayMod||id=="PrisonStart"){
                    this.delayer.addS(null, function(): Void {
                        var log2: LogManager = self.log;
                        var gPModeDesc: String = Lang.getGPModeDesc(self.gameplayMods[i]);
                        var var33: GameplayMod = self.gameplayMods[i];
                        var var38: String = (var33 == self.nextTwitchGameplayMod ? GetText.inlineL113(Lang.t, "Modification votée par vos spectateurs", null) : null);
                        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("TwitchGameplayMod");
                        log2.twitch(gPModeDesc, var38, 8507318, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
                    }, 1.5 + 2 * i);}
            }
        }
        var achievementDelayTime: Float = 1.0;
        if (lInfos.dlc == "Purple" && lInfos.group != 1) {
            achievementDelayTime = 3.5;
        }
        var byId2: haxe.ds.StringMap<Dynamic>;
        if (!this.isBossRush()) {
            this.delayer.addS(null, function(): Void {
                var group2: Int;
                var byId2: haxe.ds.StringMap<Dynamic>;
                if (lInfos.name != null) {
                    var nameLength: Int = lInfos.name.length;
                    if (nameLength > 0 && !isSecret) {
                        group2 = lInfos.group;
                        if (group2 == 0) {
                            var lastid: String = null;
                            if (id != "PrisonStart") {
                                var mainPath = ([] : Array<{ var id: String; var t: Float; }>);
                                for (var16 in self.data.gameTimePerLevel) {
                                    var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
                                    if ((cast dataLevel.byId.get(var16.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group == 0) {
                                        mainPath.push(var16);
                                    }
                                }
                                var var60: String;
                                if (mainPath.length > 0) {
                                    var60 = mainPath[mainPath.length - 1].id;
                                } else {
                                    var60 = null;
                                }
                                lastid = var60;
                            }
                            self.user.userStats.reachBiome(id, lastid);
                        } else {
                            self.user.userStats.reachBiome(id, null);
                        }
                        if (self.isScoring()) {
                            self.log.textWithTitle(GetText.inlineL113(Lang.t, "Défi Quotidien", null), Lang.t.get(lInfos.name, null), null, null);
                            var audioTmp1 = Audio.ME;
                            var loaderTmp1 = hxd.Res.get_loader();
                            audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/gpfeedback/gong.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        }
                        if (hasExplorationBonusIncentive) {
                            self.log.textWithTitle(GetText.inlineL113(Lang.t, "Incentivized biomes || Incentive popup on enter level", null), GetText.inlineL113(Lang.t, "Mobs will drop more cells and gold here.", null), null, null);
                            var audioTmp2 = Audio.ME;
                            var loaderTmp2 = hxd.Res.get_loader();
                            audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/gpfeedback/gong.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        }
                    }
                }
            }, achievementDelayTime);
        }
        if (lInfos.id == "PrisonStart" && !this.isScoring()) {
            var userStory3: tool.StoryManager = this.user.story;
            if (userStory3.counters.exists("newGame")) {
                userStory3.counters.set("newGame", cast(userStory3.counters.get("newGame"), Int) + 1);
            } else {
                userStory3.counters.set("newGame", 1);
            }
            var userStory4: tool.StoryManager = this.user.story;
            var var783: Null<Int>;
            if (userStory4.counters.exists("BankUnlockPopUp")) {
                var783 = userStory4.counters.get("BankUnlockPopUp");
            } else {
                var783 = 0;
            }
            if (var783 != 1 && (cast(this.getBiomeVisitCount("Throne"), Int) > 0 || cast(this.getBiomeVisitCount("QueenArena"), Int) > 0)) {
                this.endGamePopUps.push(function() {
                    new RewardPopup(Data.item.byId.get("BankUnlock"), () -> self.checkForNextPopUp(), true);
                    self.user.story.counters.set("BankUnlockPopUp", 1);
                });
            }
            var userStory: tool.StoryManager = this.user.story;
            var var798: Null<Int>;
            if (userStory.counters.exists("BRUnlockPopUp")) {
                var798 = userStory.counters.get("BRUnlockPopUp");
            } else {
                var798 = 0;
            }
            if (var798 != 1 && (cast(this.getBiomeVisitCount("Throne"), Int) > 0 || cast(this.getBiomeVisitCount("QueenArena"), Int) > 0)) {
                this.endGamePopUps.push(function() {
                    var p: RewardPopup = new RewardPopup(Data.item.byId.get("BossRushUnlock"), () -> self.checkForNextPopUp(), true);
                    self.user.story.counters.set("BRUnlockPopUp", 1);
                });
            }
            var userStory2: tool.StoryManager = this.user.story;
            var var813: Null<Int>;
            if (userStory2.counters.exists("1BCPopUp")) {
                var813 = userStory2.counters.get("1BCPopUp");
            } else {
                var813 = 0;
            }
            if (var813 == 1) {
                this.endGamePopUps.push(function() {
                    var p: ModalPopUp = new ModalPopUp(false, null);
                    p.onClose = () -> self.checkForNextPopUp();
                    p.text(GetText.inlineL113(Lang.t, "U30_FIRST_BC_UNLOCKED_POPUP", null), null, true);
                });
            }
            if (this.endGamePopUps.length > 0) {
                this.endGamePopUps[0]();
            }
        }
        if (this.isScoring()) {
            this.scoring.initScore();
        }
        if (this.infection != null && this.user.br_hasInfection()) {
            this.infection.loadMobAtlas();
        }
        Assets.lib.flushCache();
        Boot.tryRender();
        if(this.data._twitchMode){
            this.data.twitchBossUser = null;
            this.data.twitchBossDisplayName = null;
            if (Main.ME.cd.fastCheck.exists(243269632)) {
                var cd2: Cooldown = Main.ME.cd;
                for (var147 in cd2.cdList) {
                    if (var147.k == 243269632) {
                        cd2.cdList.remove(var147);
                        var147.frames = 0.0;
                        var147.cb = null;
                        cd2.fastCheck.remove(var147.k);
                        break;
                    }
                }
                if (Main.ME.options.twitchCommentary) {
                    new tool.vote.DeathTaunt(GetText.inlineL113(Lang.t, "Notre héros est mort(e) !", null));
                }
            }
            for (v in this.twitchVotes) {
                if (!v.keepOnNextLevel) {
                    v.destroy();
                }
            }
            if (this.curLevel.map.infos.group == 1) {
                if (this.data.twitchLevelsMods && Std.int(cast 3) > 0) {
                    var var152:Bool;                if (this.curLevel.map.infos.transitionTo != null) {
                        var152=!{var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=0;var visual:Null<Int>=null;
                            var fp=(this.curLevel.map.infos:Data.Level).transitionTo.flagsProps;
                            if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;};
                    } else {
                        var152 = true;
                    }
                    if (var152) {
                        new tool.vote.ChooseNextGameplay();
                    }
                }
                if (this.data.twitchTalismanAffix && Std.int(cast 0) > 0 && this.curLevel.map.id != "PrisonDepths") {
                    new tool.vote.ChooseTalismanAffix(this.curLevel.map.infos.worldDepth%2==0?tool.vote.VoteAffixType.Affix:tool.vote.VoteAffixType.Tier);
                }
            } else {
                if(this.data.twitchChicken){
                    this.launchChickenVote();
                }
                new tool.vote.SecretTip();
                if({var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=0;var visual:Null<Int>=null;
                    var fp=this.curLevel.map.infos.flagsProps;
                    if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;}){
                    if (this.data.twitchBoss) {
                        new tool.vote.BecomeBoss();
                    }
                    if (Main.ME.options.twitchCommentary) {
                        new tool.vote.Encourage(GetText.inlineL113(Lang.t, "Boss droit devant", null));
                    }
                }
            }
            if (tool.vote.NextLevel.countExits(this.curLevel) > 1 && Main.ME.options.twitchLevelSuggestion) {
                new tool.vote.NextLevel();
            }
        }
        RoomTemplate.ALL = null;
        Data.room = null;
        if (this.hasGameplayMod(GameplayMod.BloodThirst)) {
            for (e1 in (cast pr.Level.inlineL41(this.curLevel.entitiesByClass, 60929) : Array<en.Hero>)) {
                var e1Cd2: tool.Cooldown = e1.cd;
                var e1Cd: tool.Cooldown = e1Cd2;
                var var970: Float = ((Math.ffloor(10.0 * e1.cd.baseFps * 1000.0)) : Float) / 1000.0;
                var var164:tool.Cooldown.CdInst=e1Cd2.fastCheck.get(673185792);if(!(var164!=null && var970<var164.frames)){
                    if (var970 <= 0.0 && var164 != null) {
                        if (var164 != null) {
                            e1Cd2.cdList.remove(var164);
                            var164.frames = 0.0;
                            e1Cd2.fastCheck.remove(var164.k);
                        }
                    } else {
                        if (var164 != null) {
                            var164.frames = var970;
                        } else {
                            var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(673185792, var970);
                            var fastCheck3: haxe.ds.IntMap<Dynamic> = e1Cd2.fastCheck;
                            fastCheck3.set(673185792, cdInst);
                            e1Cd2.cdList.push(cdInst);
                        }
                    }}
            }
        }
        if (this.hero != null && this.hero.awake && this.curLevel != null && levelInfos.group == 1 && this.hasGameplayMod(GameplayMod.RandomEquipment)) {
            var mainTier: String = this.hero.inventory.getMainTier(false);
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var newIiKind: tool.InventItemKind;
            var refreshWeapon: ((Int, tool.InventItem) -> tool.InventItem) = function(lg: Int, mainTier_p: tool.InventItem): tool.InventItem {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                var newIiKind: tool.InventItemKind;
                var var15:String;
                var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (mainTier_p != null) {
                    var newIi = lootGen.getNewRandItemInGroup(mainTier_p, mainTier);
                    if (newIi != null) {
                        self.hero.dropAndUpdateItem(mainTier_p);
                        self.hero.inventory.add(newIi);
                        newIi.posID = lg;
                        if (newIi._itemData == null) {
                            dataItem = Data.item;
                            newIiKind = newIi.kind;
                            switch (newIiKind) {
                                case Weapon(enumParam62):
                                    var15 = enumParam62;
                                case Active(enumParam63):
                                    var15 = enumParam63;
                                case Talisman(enumParam64):
                                    var15 = enumParam64;
                                case BagItem(enumParam65):
                                    var15 = enumParam65;
                                case __D_Passive:
                                    var15 = null;
                                case Consumable(enumParam66):
                                    var15 = enumParam66;
                                case PreciousLoot(enumParam67):
                                    var15 = enumParam67;
                                case Meta(enumParam68):
                                    var15 = enumParam68;
                                case Perk(enumParam69):
                                    var15 = enumParam69;
                                case Skin(enumParam70):
                                    var15 = enumParam70;
                                case Head(enumParam71):
                                    var15 = enumParam71;
                                case Aspect(enumParam72):
                                    var15 = enumParam72;
                                case BossRushStatueUnlock(enumParam73):
                                    var15 = enumParam73;
                            }
                            newIi._itemData = dataItem.byId.get(var15);
                        }
                        var38 = (cast newIi._itemData);
                        if ((var38.group == 4 || var38.group == 5 || var38.group == 6) && (newIi.hasTag("DualWeaponBase") || newIi.hasTag("DualWeaponOffhand"))) {
                            var otherPosId: Int = (lg == 0 ? 1 : 0);
                            var otherIi: tool.InventItem = self.hero.inventory.getEquippedWeaponOn(otherPosId);
                            if (otherIi != null) {
                                self.hero.dropAndUpdateItem(otherIi);
                            }
                            self.hero.inventory.add(newIi.get_pairedItem());
                            newIi.get_pairedItem().posID = otherPosId;
                        }
                    }
                    return newIi;}else return null;
            };
            var var47:String;        for (i1 in 0...this.hero.inventory.nbWeapons) {
                var newIi=refreshWeapon(i1,this.hero.inventory.getEquippedWeaponOn(i1));
                var var152:Bool;
                if (newIi != null) {
                    if (newIi._itemData == null) {
                        dataItem = Data.item;
                        newIiKind = newIi.kind;
                        switch (newIiKind) {
                            case Weapon(enumParam1287):
                                var47 = enumParam1287;
                            case Active(enumParam1288):
                                var47 = enumParam1288;
                            case Talisman(enumParam1289):
                                var47 = enumParam1289;
                            case BagItem(enumParam1290):
                                var47 = enumParam1290;
                            case __D_Passive:
                                var47 = null;
                            case Consumable(enumParam1291):
                                var47 = enumParam1291;
                            case PreciousLoot(enumParam1292):
                                var47 = enumParam1292;
                            case Meta(enumParam1293):
                                var47 = enumParam1293;
                            case Perk(enumParam1294):
                                var47 = enumParam1294;
                            case Skin(enumParam1295):
                                var47 = enumParam1295;
                            case Head(enumParam1296):
                                var47 = enumParam1296;
                            case Aspect(enumParam1297):
                                var47 = enumParam1297;
                            case BossRushStatueUnlock(enumParam1298):
                                var47 = enumParam1298;
                        }
                        byId2 = dataItem.byId;
                        newIi._itemData = byId2.get(var47);
                    }
                    var1015 = (cast newIi._itemData);
                    var152 = (var1015.group == 4 || var1015.group == 5 || var1015.group == 6) && (newIi.hasTag("DualWeaponBase") || newIi.hasTag("DualWeaponOffhand"));
                } else {
                    var152 = false;
                }
                if(var152){
                    break;
                }
            }
            for (i1 in 0...this.hero.inventory.nbActives) {
                refreshWeapon(i1, this.hero.inventory.getActiveOn(i1));
            }
            this.hero.onEquipedItemsChange(true, true);
        }
        if (this.hero != null && this.hero.awake && this.curLevel != null && levelInfos.group == 1 && this.data.cgData != null && this.data.cgData.getPreset() == CGPreset.GlassNinja) {
            var mainTier1: String = this.hero.inventory.getMainTier(false);
            var refreshWeapon1: ((Int, tool.InventItem) -> Void) = (lg, mainTier) -> {
                if (mainTier != null) {
                    var newIi: tool.InventItem = lootGen.updateGlassNinjaItem(mainTier, mainTier1);
                    if (newIi != null) {
                        self.hero.dropAndUpdateItem(mainTier);
                        self.hero.inventory.add(newIi);
                        newIi.posID = lg;
                    }
                }
                return;
            };
            for (i2 in 0...this.hero.inventory.nbWeapons) {
                refreshWeapon1(i2, this.hero.inventory.getEquippedWeaponOn(i2));
            }
            for (i2 in 0...this.hero.inventory.nbActives) {
                refreshWeapon1(i2, this.hero.inventory.getActiveOn(i2));
            }
            this.hero.onEquipedItemsChange(true, true);
        }
        if (this.hero != null && !this.hero.awake) {
            var var1062:String;
            if (lInfos.id == "PrisonStart" && this.data.cgData != null && this.data.cgData.hasCustomStartEquipment()) {
                refreshWeapon2 = function(posId: Int, ii: tool.InventItem, newIi: tool.InventItem) {
                    if (newIi != null) {
                        if (ii != null) {
                            self.hero.inventory.remove(ii);
                        }
                        self.hero.inventory.add(newIi);
                        newIi.posID = posId;
                    }
                };
                var dualWeaponChosen: Bool = false;
                if (this.data.cgData.forcedLeftWeapon != null) {
                    var leftItem: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedLeftWeapon.id, this.data.cgData.forcedLeftWeapon.forgeLevel, null);
                    refreshWeapon2(0, this.hero.inventory.getEquippedWeaponOn(0), leftItem);
                    if (leftItem._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var leftItemKind: tool.InventItemKind = leftItem.kind;
                        switch (leftItemKind) {
                            case Weapon(enumParam1299):
                                var1062 = enumParam1299;
                            case Active(enumParam1300):
                                var1062 = enumParam1300;
                            case Talisman(enumParam1301):
                                var1062 = enumParam1301;
                            case BagItem(enumParam1302):
                                var1062 = enumParam1302;
                            case __D_Passive:
                                var1062 = null;
                            case Consumable(enumParam1303):
                                var1062 = enumParam1303;
                            case PreciousLoot(enumParam1304):
                                var1062 = enumParam1304;
                            case Meta(enumParam1305):
                                var1062 = enumParam1305;
                            case Perk(enumParam1306):
                                var1062 = enumParam1306;
                            case Skin(enumParam1307):
                                var1062 = enumParam1307;
                            case Head(enumParam1308):
                                var1062 = enumParam1308;
                            case Aspect(enumParam1309):
                                var1062 = enumParam1309;
                            case BossRushStatueUnlock(enumParam1310):
                                var1062 = enumParam1310;
                        }
                        leftItem._itemData = dataItem2.byId.get(var1062);
                    }
                    var1100 = (cast leftItem._itemData);
                    if ((var1100.group == 4 || var1100.group == 5 || var1100.group == 6) && (leftItem.hasTag("DualWeaponBase") || leftItem.hasTag("DualWeaponOffhand")) && leftItem.get_pairedItem() != null) {
                        refreshWeapon2(1, this.hero.inventory.getEquippedWeaponOn(1), leftItem.get_pairedItem());
                        dualWeaponChosen = true;
                    }
                }
                if (this.data.cgData.forcedRightWeapon != null && !dualWeaponChosen) {
                    var rightItem: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedRightWeapon.id, this.data.cgData.forcedRightWeapon.forgeLevel, null);
                    refreshWeapon2(1, this.hero.inventory.getEquippedWeaponOn(1), rightItem);
                }
                if (this.data.cgData.forcedRightSkill != null) {
                    var rightSkill: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedRightSkill.id, this.data.cgData.forcedRightSkill.forgeLevel, null);
                    refreshWeapon2(0, this.hero.inventory.getActiveOn(0), rightSkill);
                }
                if (this.data.cgData.forcedLeftSkill != null) {
                    var leftSkill: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedLeftSkill.id, this.data.cgData.forcedLeftSkill.forgeLevel, null);
                    refreshWeapon2(1, this.hero.inventory.getActiveOn(1), leftSkill);
                }
            }
        }
        var var1168: Bool;
        if (!this.isScoring()) {
            var userStory5: tool.StoryManager = this.user.story;
            var var1166: Null<Int>;
            if (userStory5.counters.exists("kickedBackByBerserk")) {
                var1166 = userStory5.counters.get("kickedBackByBerserk");
            } else {
                var1166 = 0;
            }
            var1168 = var1166 == 1;
        } else {
            var1168 = false;
        }
        if (var1168) {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return self.curLevel.scroller.glitchAmount; }, function(_setV: Dynamic): Void { self.curLevel.scroller.glitchAmount = cast(_setV, Float); }, cast 0, 1.0, TType.TLoop, 1500.0);
        }
        if (this.hero != null) {
            if (this.hero.hasSkin(null, "KatanaZero")) {
                var cd3: Cooldown = this.cd;
                cd3._setCd(247463936, 0.65 * this.cd.baseFps, false, null);
                var var1216: CdInst = this.cd._getCdObject(247463936);
                if (var1216 == null) {
                    throw 'cannot bind onComplete(${247463936}): cooldown ${247463936} isn\'t running';
                }
                var1216.cb=function(): Tween {
                    var arg0Tw: Tweenie = self.tw;
                    var _tween: Tween = arg0Tw.create_(function(): Dynamic { return self.curLevel.scroller.vhsHShift; }, function(_setV: Dynamic): Void { self.curLevel.scroller.vhsHShift = cast(_setV, Float); }, 0.8, 0.0, null, 350.0);
                    return _tween;
                };
            }
            this.hero.activeSkillsManager.resetPetItems();
        }
        if (this.user.br_hasInfection()) {
            this.infection.resetIsLessThanTenPrctMobsLeft();
        }
        if (Main.ME.options.assistMode.continueEnabled) {
            Main.ME.writeSave();
        }
    }

    public function chooseNextIncentiveLevel(lInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): Void {
        if (lInfos.group != 0) {
            return;
        }
        var nextLevels: Array<String> = ([] : Array<String>);
        if (lInfos.nextLevels != null) {
            for (levelTransition in lInfos.nextLevels) {
                if ((cast levelTransition : Data.Level_nextLevels).level.nextLevels == null) {
                    continue;
                }
                for (l in ({
                var var61: Array<{ var gates: Int; var level: String; }> = ([] : Array<{ var gates: Int; var level: String; }>);
                for (var15 in (cast levelTransition : Data.Level_nextLevels).level.nextLevels) {
                    var aG: Null<Int> = 16;
                    var aL: Null<Int> = null;
                    var aP: Null<Int> = null;
                    var aM: Null<Int> = null;
                    var aV: Null<Int> = null;
                    var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = (cast var15 : Data.Level_nextLevels).level.flagsProps;
                    var var25: Bool;
                    if (aG != null) {
                        var25 = flagsProps2.genFlags & 1 << cast(aG, Int) != 0;
                    } else if (aL != null) {
                        var25 = flagsProps2.lootFlags & 1 << cast(aL, Int) != 0;
                    } else if (aP != null) {
                        var25 = flagsProps2.gameplayFlags & 1 << cast(aP, Int) != 0;
                    } else if (aM != null) {
                        var25 = flagsProps2.metaFlags & 1 << cast(aM, Int) != 0;
                    } else {
                        var25 = aV == null || flagsProps2.visualFlags & 1 << cast(aV, Int) != 0;
                    }
                    var var129: Bool;
                    if (!var25) {
                    var bG: Null<Int> = null;
                    var bL: Null<Int> = null;
                    var bP: Null<Int> = null;
                    var bM: Null<Int> = 0;
                    var bV: Null<Int> = null;
                    var flagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = (cast var15 : Data.Level_nextLevels).level.flagsProps;
                    var var33: Bool;
                    if (bG != null) {
                        var33 = flagsProps3.genFlags & 1 << cast(bG, Int) != 0;
                    } else if (bL != null) {
                        var33 = flagsProps3.lootFlags & 1 << cast(bL, Int) != 0;
                    } else if (bP != null) {
                        var33 = flagsProps3.gameplayFlags & 1 << cast(bP, Int) != 0;
                    } else if (bM != null) {
                        var33 = flagsProps3.metaFlags & 1 << cast(bM, Int) != 0;
                    } else {
                        var33 = bV == null || flagsProps3.visualFlags & 1 << cast(bV, Int) != 0;
                    }
                        var129 = !var33;
                    } else {
                        var129 = false;
                    }
                    if (var129) {
                        var61.push(var15);
                    }
                }
                var61;
                } : Array<{ var gates: Int; var level: String; }>)) {
                    nextLevels.push(l.level);
                }
            }
        }
        if (nextLevels.length <= 1) {
            return;
        }
        var dh: tool.DecisionHelper<String> = new tool.DecisionHelper<String>((cast nextLevels : Array<String>));
        var maxReached: Int = 0;
        var maxDelta: Float = 0.0;
        for (lvl in nextLevels) {
            var userUserStats: UserStats = this.user.userStats;
            var delta: Float = Math.abs((cast userUserStats.incentivizedBiomesStats : haxe.Constraints.IMap<String, Float>).get(lvl) - 0.5);
            if (maxDelta < delta) {
                maxDelta = delta;
            }
            if (maxReached < this.user.userStats.getReachedBiomeCount(lvl)) {
                maxReached = this.user.userStats.getReachedBiomeCount(lvl);
            }
        }
        if (maxReached > 10 && maxDelta > 0.15) {
            dh.score(function(element1) return 1.0 - (cast this.user.userStats.incentivizedBiomesStats : haxe.Constraints.IMap<String, Float>).get(element1));
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            dh.score(function(element2) {
                element2;
                var var210: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var210;
                return ((Std.int(var210) & 1073741823) : Int) % 10007 / 10007.0 * 0.1;
            });
            var chosen: String = dh.getBest();
            this.data.currentIncentivizedLevel = (chosen == null ? null : chosen);
        }
    }

    public function chooseNextCursedLevels(lInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): Void {
        var globalMaxCursedLevelsCount: Int = this.user.br_getMaxLevelsWithCursedMobs();
        if (globalMaxCursedLevelsCount > 0 && this.cursedLevelsCount < globalMaxCursedLevelsCount) {
            if (lInfos.nextLevels == null) {
                this.nextCursedLevels = ([] : Array<String>);
                return;
            }
            if (lInfos.nextLevels.length <= 1) {
                if (lInfos.group != 1) {
                    this.nextCursedLevels = ([] : Array<String>);
                }
                return;
            }
            this.nextCursedLevels = ([] : Array<String>);
            var nextPossibleLevels: Array<String> = ([] : Array<String>);
            var nextLevelsList: Array<Data.Level_nextLevels> = cast lInfos.nextLevels;
            for (nextLevel in nextLevelsList) {
                var nextLevelData: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                nextLevelData = cast nextLevel.level;
                if (!this.areGatesUnlocked(nextLevel)) {
                    continue;
                }
                if (nextLevelData.group == 1 && nextLevelData.nextLevels.length == 1) {
                    var levelAfterTransition: Data.Level_nextLevels = cast nextLevelData.nextLevels[0];
                    if (levelAfterTransition == null) {
                        continue;
                    }
                    nextLevelData = cast levelAfterTransition.level;
                }
                var var19: Null<Int>;
                var19 = 16;
                var nextLevelDataFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                nextLevelDataFlagsProps = nextLevelData.flagsProps;
                var var82: Bool;
                if (var19 != null) {
                    var82 = nextLevelDataFlagsProps.genFlags & 1 << cast(var19, Int) != 0;
                } else {
                    var omitted7993: Null<Int> = null;
                    if (omitted7993 != null) {
                        var82 = nextLevelDataFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var omitted8219: Null<Int> = null;
                        if (omitted8219 != null) {
                            var82 = nextLevelDataFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var omitted8465: Entity = null;
                            if (omitted8465 != null) {
                                var82 = nextLevelDataFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var omitted8720: Null<Int> = null;
                                var82 = omitted8720 == null || nextLevelDataFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                var var32: Bool;
                if (!var82) {
                    var var30: Null<Int>;
                    var30 = 0;
                    var nextLevelDataFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    nextLevelDataFlagsProps2 = nextLevelData.flagsProps;
                    if (null != null) {
                        var32 = nextLevelDataFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var32 = nextLevelDataFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var32 = nextLevelDataFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (var30 != null) {
                                    var32 = nextLevelDataFlagsProps2.metaFlags & 1 << cast(var30, Int) != 0;
                                } else {
                                    var32 = null == null || nextLevelDataFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                } else {
                    var32 = true;
                }
                var var33: Bool;
                if (!var32) {
                    var var139: Null<Int>;
                    var139 = 17;
                    var nextLevelDataFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    nextLevelDataFlagsProps3 = nextLevelData.flagsProps;
                    if (var139 != null) {
                        var33 = nextLevelDataFlagsProps3.genFlags & 1 << cast(var139, Int) != 0;
                    } else {
                        if (null != null) {
                            var33 = nextLevelDataFlagsProps3.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var33 = nextLevelDataFlagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var33 = nextLevelDataFlagsProps3.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var33 = null == null || nextLevelDataFlagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                } else {
                    var33 = true;
                }
                if (var33 || !this.user.userStats.hasSeenLevel(nextLevelData.id)) {
                    continue;
                }
                nextPossibleLevels.push(nextLevelData.id);
            }
            if (nextPossibleLevels.length <= 1) {
                return;
            }
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            var chanceToCurse: Float = 0.25;
            var localMaxCursedLevelsCount: Int = nextPossibleLevels.length - 1;
            Lib.shuffleArray((cast nextPossibleLevels : Array<Dynamic>), rseed.random);
            for (nextPossibleLevel in nextPossibleLevels) {
                var var193: Float;
                var193 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var193;
                var pct: Float;
                pct = ((Std.int(var193) & 1073741823) : Int) % 10007 / 10007.0;
                if (chanceToCurse >= pct && nextPossibleLevel != this.data.currentIncentivizedLevel) {
                    this.nextCursedLevels.push(nextPossibleLevel);
                }
                if (this.nextCursedLevels.length >= localMaxCursedLevelsCount) {
                    break;
                }
            }
            return;
        }
    }

    public function areGatesUnlocked(nextLevel: { var gates: Int; var level: String; }): Bool {
        var gates: Int = nextLevel.gates;
        var unlocked: Bool = true;
        if (gates & 1 << 0 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("LadderKey");
        }
        if (gates & 1 << 1 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("TeleportKey");
        }
        if (gates & 1 << 2 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("BreakableGroundKey");
        }
        if (gates & 1 << 3 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("WallJumpKey");
        }
        if (gates & 1 << 4 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 1;
        }
        if (gates & 1 << 5 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 2;
        }
        if (gates & 1 << 6 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 3;
        }
        if (gates & 1 << 7 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 4;
        }
        if (gates & 1 << 8 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 5;
        }
        if (gates & 1 << 9 != 0) {
            unlocked = unlocked && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2;
        }
        if (gates & 1 << 10 != 0) {
            if (unlocked) {
                var userStory: tool.StoryManager;
                userStory = this.user.story;
                var var115: Null<Int> = (userStory.counters.exists("killedDookuBeast") ? userStory.counters.get("killedDookuBeast") : 0);
                unlocked = var115 == 1;
            } else {
                unlocked = false;
            }
        }
        return unlocked;
    }

    public function checkForNextPopUp(): Void {
        this.endGamePopUps.shift();
        if (this.endGamePopUps.length > 0) {
            this.endGamePopUps[0]();
        } else {
            this.resume();
        }
    }

    public function saveHeroPetStates(): Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }> {
        var item: tool.InventItem;
        var skill: OldSkill;
        var buffed: Float;
        var oldCd: Float;
        var savedStates: Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }> = ([] : Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }>);
        if (this.hero._level == null) {
            return savedStates;
        }
        var levelPets: Array<Entity> = ([] : Array<Entity>);
        var allPets: Array<en.Pet> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 48197);
        var allMobPets: Array<en.pet.PetMob> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 35936);
        for (pet in allPets) {
            levelPets.push(pet);
        }
        for (pet1 in allMobPets) {
            levelPets.push(pet1);
        }
        for (pet2 in levelPets) {
            if (Std.is(pet2, en.Pet)) {
                item = (cast pet2 : en.Pet).item;
            } else {
                if (Std.is(pet2, en.pet.PetMob)) {
                    item = (cast pet2 : en.pet.PetMob).item;
                } else {
                    item = null;
                }
            }
            if (item == null) {
                continue;
            }
            var filteredItems: Array<tool.InventItem>;
            filteredItems = ([] : Array<tool.InventItem>);
            for (var23 in this.hero.inventory.items) {
                if (item.permanentId == var23.permanentId) {
                    filteredItems.push(var23);
                }
            }
            if (filteredItems.length != 1) {
                continue;
            }
            item = filteredItems[0];
            skill = this.hero.activeSkillsManager.getOldSkill(item);
            if (skill == null) {
                continue;
            }
            var get2: tool.Cooldown.CdInst;
            get2 = pet2.cd.fastCheck.get(230686720);
            var var31: Float = (get2 == null ? 0.0 : get2.frames);
            buffed = var31 / pet2.cd.baseFps;
            oldCd = skill.framesToSec(skill.coolDownF);
            savedStates.push({ skill: skill, item: item, buffed: buffed, oldCd: oldCd });
            if (Std.is(pet2, en.Pet)) {
                (cast pet2 : en.Pet).depop();
            }
            if (Std.is(pet2, en.pet.PetMob)) {
                (cast pet2 : en.pet.PetMob).depop();
            }
        }
        return savedStates;
    }

    public function resetPetSavedState(savedStates: Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }>): Void {
        for (savedState in savedStates) {
            savedState.skill.resetCoolDown();
            savedState.skill.prepare(null);
            if (savedState.buffed > 0.0) {
                var pet: en.Pet;
                pet = en.Pet.find(this.hero, savedState.item);
                if (pet == null) {
                    var petMob: en.pet.PetMob;
                    petMob = en.pet.PetMob.find(this.hero, savedState.item);
                    petMob.buff();
                    var petMobCd: tool.Cooldown;
                    petMobCd = petMob.cd;
                    var var36: Float;
                    petMobCd._setF(230686720, savedState.buffed * petMob.cd.baseFps, false);
                } else {
                    pet.buff(null);
                    var petCd: tool.Cooldown;
                    petCd = pet.cd;
                    var var61: Float;
                    petCd._setF(230686720, savedState.buffed * pet.cd.baseFps, false);
                }
            }
            this.hero.startCooldownForItem(savedState.item, savedState.oldCd);
        }
    }

    public function activateSubLevel(map: LevelMap, linkId: Null<Int>, shouldSave: Bool = true, outAnim: Bool = true): Void {
        var lvl: pr.Level = null;
        for (l in this.subLevels) {
            if (l.map == map) {
                lvl = l;
                break;
            }
        }
        if (lvl == null) {
            throw "SubLevel not found";
        }
        this.log.clearAll();
        for (var22 in Pointer.ALL) {
            var22.destroyed = true;
        }
        var oldHeroLevel: pr.Level = this.hero._level;
        var petStatesSaved: Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }> = this.saveHeroPetStates();
        this.hero.clean();
        this.controller.manualLock = false;
        if (this.curLevel != null) {
            this.curLevel.hide();
            this.curLevel = null;
        }
        this.curLevel = lvl;
        this.curLevel.resume();
        if (!this.hero.destroyed && (this.hero.awake || this.curLevel.map.id != "PrisonStart" || this.get_isInSubMode())) {
            var heroX: Int = this.curLevel.lastHeroCX;
            var heroY: Int = this.curLevel.lastHeroCY;
            if (linkId != null) {
                for (d in (cast pr.Level.inlineL41(this.curLevel.entitiesByClass, 3929) : Array<en.inter.ZDoor>)) {
                    if (d.linkId == linkId) {
                        heroX = d.cx;
                        heroY = d.cy;
                        break;
                    }
                }
            }
            this.initHero(this.curLevel, heroX, heroY, null, false, oldHeroLevel);
            if (oldHeroLevel != null) {
                for (p in oldHeroLevel.powers) {
                    if (p.owner == this.hero) {
                        p.onHeroLevelChanged(oldHeroLevel);
                    }
                }
            }
        }
        if (this.hero._level == this.curLevel) {
            HUD.ME.show(true);
        }
        if (this.curLevel.map.infos.group == 1) {
            this.hero.revealBlueprints();
        } else {
            this.hero.removeRevealedBlueprints();
        }
        this.resetPetSavedState(petStatesSaved);
        this.hero.updatePokemonableIcons();
        Process.resizeAll();
        if (shouldSave && Main.ME.options.debug == null && !this.get_isInSubMode()) {
            Main.ME.writeSave();
        }
        if (linkId != null && outAnim) {
            new AfterZDoor(this.hero);
        }
    }

    public function hasCinematic(): Bool {
        return this.curCine != null && !this.curCine.destroyed || ModalPopUp.ME != null;
    }

    public function initHero(lvl: pr.Level, cx: Int, cy: Int, from: en.UsableBody, fromDeadBody: Bool, oldLevel: pr.Level): en.Hero {
        if (this.hero._level != null) {
            throw "Hero is still registered on another level";
        }
        if (!this.hero.awake) {
            this.hero.wakeup(lvl, cx, cy);
        } else {
            this.hero.set_level(lvl);
            this.hero.set_team(lvl.teamHero);
            this.hero.initGfx();
            this.hero.setPosCase(cx, cy, null, null);
            this.hero.lastStablePt = new tool.CPoint(cx, cy);
            this.hero.cancelVelocities();
            this.hero.cancelMainSkills(null);
            this.hero.visible = true;
            for (e in this.hero.entitiesLinked) {
                if (e != null && !e.destroyed) {
                    e.set_level(lvl);
                    e.initGfx();
                    e.setPosCase(cx, cy, null, null);
                }
            }
            this.hero.entitiesLinked = ([] : Array<Entity>);
        }
        this.hero.minimapTracking();
        this.hero.set_sprAlpha(1.0);
        this.hero.refillAllAmmo();
        this.hero.onLevelChanged(oldLevel);
        if (from != null) {
            var hero2: en.Hero = this.hero;
            var var59: Int = (from.dir >= 0 ? 1 : -1);
            if (hero2.onDirChange != null && hero2.dir != var59) {
                hero2.onDirChange(var59);
            }
            hero2.dir = var59;
            this.hero.xr = from.xr;
            this.hero.yr = from.yr;
        }
        if (!fromDeadBody) {
            this.hero._level.viewport.track(this.hero, true);
        }
        return this.hero;
    }

    public function onEvent(e: hxd.Event): Void {
        if (Type.enumIndex(e.kind) == 8) {
            this.onInputPressed(e.keyCode);
        }
    }

    public function onInputPressed(key: Int): Void {
        var var9: Int = pr.Game.KEYBOARD_KONAMI_CODE[this.konamiCodeIdx];
        if (var9 == key) {
            this.konamiCodeIdx++;
            if (this.konamiCodeIdx > pr.Game.KONAMI_CODE.length - 1) {
                this.konamiCode();
                this.konamiCodeIdx = 0;
            }
        } else {
            this.konamiCodeIdx = 0;
        }
    }

    public function onActPressed(act: Null<Int>, isKey: Bool): Void {
        if (!isKey) {
            var var9: Null<Int> = pr.Game.KONAMI_CODE[this.konamiCodeIdx];
            if (var9 == act) {
                this.konamiCodeIdx++;
                if (this.konamiCodeIdx > pr.Game.KONAMI_CODE.length - 1) {
                    this.konamiCode();
                    this.konamiCodeIdx = 0;
                }
            } else {
                this.konamiCodeIdx = 0;
            }
        }
    }

    public function konamiCode(): Void {
        var var18: Null<Int>;
        var var81: Bool;
        var var2: Bool = tool.DLC.installMaskCacheDirty;
        if (var2) {
            var var4: Int = 0;
            var var5: Int = 1;
            for (var12 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var12))) {
                    var4 = var4 | var5;
                }
                var5 = var5 << 1;
            }
            tool.DLC.installMask = var4;
            var2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var46: tool.DLCId = tool.DLCId.Purple;
        switch (var46) {
            case RiseOfTheGiant:
                var2 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var2 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var2 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var2 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var2 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var2) {
            var data2: tool.GameData = this.data;
            if (data2.gameFlags.exists("konamiCode")) {
                var18 = data2.gameFlags.get("konamiCode");
            } else {
                var18 = 0;
            }
            var81 = var18 == 0;
        } else {
            var81 = false;
        }
        if (var81 && this.hero != null && this.curLevel != null && this.curLevel.fx != null) {
            this.data.gameFlags.set("konamiCode", 1);
            var ww: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "WiggleWhip", this.hero.cx, this.hero.cy - 1);
            ww.item.overridedMoneyValue = 1;
            var var30: Null<Float> = 0.5;
            var var31: Null<Float> = 0.5;
            if (var31 == null) {
                var31 = 0.1;
            }
            if (var30 == null) {
                var30 = 0.35;
            }
            this.curLevel.fx.customMask(3972804, cast(var30, Float), 0.04, cast(var31, Float), cast(var31, Float) * 1.5, null);
        }
    }

    public override function pause(): Void {
        super.pause();
        SpriteLib.TMOD = 0.0;
    }

    public function modalPause(audioEffect: Bool = true): Void {
        this.pause();
        this.blur();
        Native.n34076_set_relative_mouse_mode(false);
        if (audioEffect) {
            Audio.ME.fadeModalEffect(1.0);
        }
        this.wasModalPause = true;
        this.voteWinMan.pause();
    }

    public override function resume(): Void {
        super.resume();
        this._pauseAfterFrames = 0;
        if (this.wasModalPause) {
            Native.n34076_set_relative_mouse_mode(Main.ME.options.captureMouse);
            if (this.data.cgData != null) {
                this.controller.setUseCustomBindings(this.data.cgData.useCustomBindings);
            } else {
                this.controller.setUseCustomBindings(false);
            }
            if (this.curLevel != null) {
                this.curLevel.unblur();
            }
            Audio.ME.fadeModalEffect(0.0);
            this.wasModalPause = false;
            this.voteWinMan.resume();
        }
    }

    public function blur(): Void {
        if (this.curLevel != null) {
            this.curLevel.blur();
        }
    }

    public function trackDmg(source: String = "unknown", dmg: Float): Void {
        if (!this.dmgTracking.exists(source)) {
            this.dmgTracking.set(source, dmg);
        } else {
            this.dmgTracking.set(source, cast(this.dmgTracking.get(source), Float) + dmg);
        }
    }

    public function pauseGameIfAvailable(): Void {
        if (this.hero == null || this.hero.controlsLocked() || this.paused) {
            return;
        }
        if (Std.is(this.hero, en.hero.Richter)) {
            new RichterPause();
        } else {
            new DefaultPause();
        }
    }

    public function onSteamOverlay(active: Bool): Void {
        if (!active) {
            return;
        }
        this.pauseGameIfAvailable();
    }

    public override function onDispose(): Void {
        super.onDispose();
        hxd.Window.getInstance().removeEventTarget(this.onEvent);
        this.controller.onActPressed = function(act: Int, isKey: Bool): Void {

    
        };
        Native.n34076_set_relative_mouse_mode(false);
        while (this.twitchVotes.length > 0) {
            this.twitchVotes[0].dispose();
        }
        if (this.twitch != null) {
            this.twitch.destroy();
        }
        this.disconnectTwitchExtension();
        this.log.clearAll();
        var var15: Null<Bool> = true;
        if (var15 == null) {
            var15 = false;
        }
        if (ScoringInfo.ME != null) {
            ScoringInfo.ME.kill(var15);
        }
        if (ModalPopUp.ME != null) {
            ModalPopUp.ME.destroyed = true;
        }
        this.hud.destroyed = true;
        if (this.hud.minimap != null) {
            this.hud.minimap.destroyed = true;
        }
        this.controller.dispose();
        this.hud = null;
        this.log.destroyed = true;
        this.log = null;
        if (pr.Game.ME == this) {
            pr.Game.ME = null;
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var ctrap:h2d.Interactive = this.ctrap;
        var w:Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        ctrap.posChanged = true;
        ctrap.scaleX = w;
        ctrap = this.ctrap;
        var h:Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        ctrap.posChanged = true;
        ctrap.scaleY = h;
        for (e in this.outlines) {
            var ew:Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var eh:Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            e.posChanged = true;
            e.x = ew * 0.5;
            e.posChanged = true;
            e.y = eh * 0.5;
            var sx:Float = e.scaleX;
            var sw:Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var offset:h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var fd:FrameData = e.frameData;
                e.rawTile.setPosition(fd.x, fd.y);
                e.rawTile.setSize(fd.wid, fd.hei);
                var realX:Float = fd.realX;
                var realY:Float = fd.realY;
                var realWid:Float = fd.realWid;
                var realHei:Float = fd.realHei;
                offset = new h2d.col.IPoint();
                var pivot:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot.isUndefined && !pivot.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX + realX);
                    offset.y = -Std.int(e.pivot.coordY + realY);
                } else {
                    var pivot2:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot2.isUndefined && pivot2.usingFactor) {
                        offset.x = -Std.int(realWid * e.pivot.centerFactorX + realX);
                        offset.y = -Std.int(realHei * e.pivot.centerFactorY + realY);
                    }
                }
            } else {
                var rw:Float = e.rawTile.width;
                var rh:Float = e.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot3:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX);
                    offset.y = -Std.int(e.pivot.coordY);
                } else {
                    var pivot4:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot4.isUndefined && pivot4.usingFactor) {
                        offset.x = -Std.int(rw * e.pivot.centerFactorX);
                        offset.y = -Std.int(rh * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = offset.x;
            e.rawTile.dy = offset.y;
            e.posChanged = true;
            e.scaleX = (sx > 0.0 ? 1 : (sx < 0.0 ? -1 : 0)) * sw / e.rawTile.width;
            var sy:Float = e.scaleY;
            var sh:Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var fd2:FrameData = e.frameData;
                e.rawTile.setPosition(fd2.x, fd2.y);
                e.rawTile.setSize(fd2.wid, fd2.hei);
                var realX2:Float = fd2.realX;
                var realY2:Float = fd2.realY;
                var realWid2:Float = fd2.realWid;
                var realHei2:Float = fd2.realHei;
                offset = new h2d.col.IPoint();
                var pivot5:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot5.isUndefined && !pivot5.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX + realX2);
                    offset.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    var pivot6:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot6.isUndefined && pivot6.usingFactor) {
                        offset.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        offset.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rw2:Float = e.rawTile.width;
                var rh2:Float = e.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot7:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot7.isUndefined && !pivot7.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX);
                    offset.y = -Std.int(e.pivot.coordY);
                } else {
                    var pivot8:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot8.isUndefined && pivot8.usingFactor) {
                        offset.x = -Std.int(rw2 * e.pivot.centerFactorX);
                        offset.y = -Std.int(rh2 * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = offset.x;
            e.rawTile.dy = offset.y;
            e.posChanged = true;
            e.scaleY = (sy > 0.0 ? 1 : (sy < 0.0 ? -1 : 0)) * sh / e.rawTile.height;
        }
        for (e in this.twitchVotes) {
            if (!e.isSuspended()) {
                e.onResize();
            }
        }
    }

    public function onApplyOptions(): Void {
        this.curLevel.onApplyOptions();
    }

    public function addScore(from: Entity, v: Int): Void {
        if (v > 0 && this.isScoring()) {
            this.scoring.addScore(v);
            from._level.fx.popScore(from, v, this.hero.countAffect(103));
            return;
        }
    }

    public function getBiomeVisitCount(id: String): Null<Int> {
        var var18: Bool;
        if (this.user != null && this.user.userStats != null && this.user.userStats.biomes != null) {
            var var23: Array<BiomeStat> = ([] : Array<BiomeStat>);
            for (var11 in this.user.userStats.biomes) {
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel = Data.level;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataLevel.byId;
                var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                get2 = dataLevel.byId.get(var11.id);
                if (get2 != null && get2.id == id) {
                    var23.push(var11);
                }
            }
            var18 = var23.length > 0;
        } else {
            var18 = false;
        }
        var var36: Array<BiomeStat>;
        var userStatsBiomes: Array<BiomeStat>;
        if (var18) {
            var36 = ([] : Array<BiomeStat>);
            userStatsBiomes = cast this.user.userStats.biomes;
        } else {
            return null;
        }
        for (var43 in userStatsBiomes) {
            var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataLevel2 = Data.level;
            var byId3: haxe.ds.StringMap<Dynamic>;
            byId3 = dataLevel2.byId;
            var get3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
            get3 = dataLevel2.byId.get(var43.id);
            if (get3 != null && get3.id == id) {
                var36.push(var43);
            }
        }
        return var36[0].reached;
    }

    public function isGameTimeRunning(): Bool {
        if (this.hasCinematic() || this.curLevel == null) {
            return false;
        }
        if (this.data.stopGameTime) {
            return false;
        }
        if (this.curLevel.map.infos.group != 1 && !this.curLevel.isSecret && !this.paused) {
            if (this.isScoring()) {
                if ((this.scoring.started && !this.scoring.isSuccess) == false) {
                    return false;
                }
            } else {
                if (this.isTraining()) {
                    return false;
                }
                var var58: Bool;
                if (this.hero != null) {
                    var hero2: en.Hero;
                    hero2 = this.hero;
                    var var15: level.Room;
                    if (hero2._level == null) {
                        var15 = null;
                    } else {
                        var var54: level.LevelMap;
                        if (hero2._level == null) {
                            var54 = null;
                        } else {
                            var54 = hero2._level.map;
                        }
                        var15 = var54.getRoomAt(hero2.cx, hero2.cy);
                    }
                    var58 = var15 != null;
                } else {
                    var58 = false;
                }
                var var17: Bool;
                if (var58) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var var61: level.Room;
                    if (hero3._level == null) {
                        var61 = null;
                    } else {
                        var var63: level.LevelMap;
                        if (hero3._level == null) {
                            var63 = null;
                        } else {
                            var63 = hero3._level.map;
                        }
                        var61 = var63.getRoomAt(hero3.cx, hero3.cy);
                    }
                    var17 = var61.genData != null;
                } else {
                    var17 = false;
                }
                var var20: Bool;
                if (var17) {
                    var hero4: en.Hero;
                    hero4 = this.hero;
                    var var69: level.Room;
                    if (hero4._level == null) {
                        var69 = null;
                    } else {
                        var var71: level.LevelMap;
                        if (hero4._level == null) {
                            var71 = null;
                        } else {
                            var71 = hero4._level.map;
                        }
                        var69 = var71.getRoomAt(hero4.cx, hero4.cy);
                    }
                    var20 = var69.genData.forcePauseTimer != null;
                } else {
                    var20 = false;
                }
                var var87: Bool;
                if (var20) {
                    var hero5: en.Hero;
                    hero5 = this.hero;
                    var var78: level.Room;
                    if (hero5._level == null) {
                        var78 = null;
                    } else {
                        var var80: level.LevelMap;
                        if (hero5._level == null) {
                            var80 = null;
                        } else {
                            var80 = hero5._level.map;
                        }
                        var78 = var80.getRoomAt(hero5.cx, hero5.cy);
                    }
                    var87 = var78.genData.forcePauseTimer == true;
                } else {
                    var87 = false;
                }
                if (var87) {
                    if (this.data.cgData != null && this.data.cgData.timerPermanent >= 1 || Main.ME.options.timerPermanent >= 1) {
                        return true;
                    }
                    return false;
                }
            }
            var var111: Bool;
            if (this.hero != null) {
                var hero6: en.Hero;
                hero6 = this.hero;
                var var104: level.Room;
                if (hero6._level == null) {
                    var104 = null;
                } else {
                    var var106: level.LevelMap;
                    if (hero6._level == null) {
                        var106 = null;
                    } else {
                        var106 = hero6._level.map;
                    }
                    var104 = var106.getRoomAt(hero6.cx, hero6.cy);
                }
                var111 = var104 != null;
            } else {
                var111 = false;
            }
            var var114: level.Room;
            if (var111) {
                var hero7: en.Hero;
                hero7 = this.hero;
                if (hero7._level == null) {
                    var114 = null;
                } else {
                    var var116: level.LevelMap;
                    if (hero7._level == null) {
                        var116 = null;
                    } else {
                        var116 = hero7._level.map;
                    }
                    var114 = var116.getRoomAt(hero7.cx, hero7.cy);
                }
            } else {
                return true;
            }
            var rType2: String = var114.rType;
            switch (rType2) {
                case "CursedTreasure", "FlaskRoom", "Lore", "MultiTreasure", "Shop", "ShopMimic", "SpecialPauseGameTime", "Treasure", "TubeEntrance":
                    if (this.data.cgData != null && this.data.cgData.timerPermanent >= 2 || Main.ME.options.timerPermanent >= 2) {
                        return true;
                    }
                    return false;
                default:
                    return true;
            }
        } else {
            if (this.data.cgData != null && this.data.cgData.timerPermanent >= 2 || Main.ME.options.timerPermanent >= 2) {
                return true;
            }
            return false;
        }
    }

    public function decreasingSlowMo(durationS: Float, spd: Float): Void {
        var var29: Float = 1.0 - this.recentSlowMos / 4.0;
        Boot.ME.slowMo(durationS * (var29 < 0.0 ? 0.0 : (var29 > 1.0 ? 1.0 : var29)), spd, false, false);
        var cd2: Cooldown = this.cd;
        cd2._setCd(88080384, 3.0 * this.cd.baseFps, false, null);
        if (this.recentSlowMos < 4) {
            this.recentSlowMos++;
        }
    }

    public function compareArray<T>(a: Array<T>, b: Array<T>): Bool {
        return haxe.format.JsonPrinter.print(a, null, null) != haxe.format.JsonPrinter.print(b, null, null);
    }

    public function updateTwitchData(forced: Bool = false): Void {
        if (this.twitchServerSocket == null || !this.twitchServerSocket.connected) {
            return;
        }
        var payload: Array<{ var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; }> = ([] : Array<{ var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; }>);
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast this.twitchVotes;
        for (e in twitchVotes2) {
            payload.push(cast e.makeJsonObject());
        }
        if (forced || this.compareArray((cast payload : Array<Dynamic>), this.lastVoteUpdate)) {
            this.lastVoteUpdate = payload;
            this.twitchServerSocket.sendMessage("voteUpdate", haxe.format.JsonPrinter.print(payload, null, null));
        }
        var chicken: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var banned: Bool = chicken == null || cast(this.data.twitchBans.get(chicken.userNick), Bool);
        var newChickenUsername: String = (chicken != null && !chicken.destroyed && !banned ? chicken.userNick : "");
        if (forced || this.lastChickenUpdate != newChickenUsername) {
            this.lastChickenUpdate = newChickenUsername;
            this.twitchServerSocket.sendMessage("chickenUpdate", haxe.format.JsonPrinter.print({ id: this.lastChickenUpdate }, null, null));
        }
        var boss: en.mob.Boss = (pr.Level.inlineL41(this.curLevel.entitiesByClass, 44161) : Array<en.mob.Boss>)[0];
        var var73: Bool;
        if (boss != null && boss.life > 0 && !boss.destroyed && this.hero != null) {
            var hero2: en.Hero = this.hero;
            var73 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var73 = false;
        }
        var thereIsBoss: Bool;
        if (var73) {
            var var36: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.curLevel.map.infos.flagsProps;
            if (null != null) {
                thereIsBoss = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    thereIsBoss = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        thereIsBoss = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var36 != null) {
                            thereIsBoss = infosFlagsProps.metaFlags & 1 << cast(var36, Int) != 0;
                        } else {
                            thereIsBoss = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            thereIsBoss = false;
        }
        var newBossName: String = (thereIsBoss ? this.data.twitchBossUser : "");
        if (forced || this.lastBossUpdate != newBossName) {
            this.lastBossUpdate = newBossName;
            this.twitchServerSocket.sendMessage("bossUpdate", haxe.format.JsonPrinter.print({ id: this.lastBossUpdate }, null, null));
        }
    }

    public override function update(): Void {
        super.update();
        if (!this.checkedMods) {
            this.checkModsLoading(null);
        }
        if (this.twitch != null) {
            this.twitch.sync();
            var e: tool.Cooldown.TwitchVote;
            for (e_it in this.twitchVotes) {
                e = e_it;
                if (!e.isSuspended()) {
                    e.preUpdate(this.tmod);
                }
            }
            for (e in this.twitchVotes) {
                if (e.isSuspended()) {
                    e.suspendedUpdate();
                } else {
                    e.update();
                }
            }
        }
        this.updateTwitchData();
        if (this.twitchServerSocket != null) {
            this.twitchServerSocket.preUpdate(this.tmod);
            if (this.twitchServerSocket.connected || this.twitchServerSocket.connecting) {
                this.twitchServerSocket.update();
            } else {
                this.twitchServerSocket.reconnect();
            }
        }
        if (this.isScoring()) {
            this.scoring.update();
        }
        if (this.recentSlowMos > 0 && !this.cd.fastCheck.exists(88080384)) {
            this.recentSlowMos--;
            this.cd._setCd(88080384, 0.7 * this.cd.baseFps, false, null);
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!(!controller2.isInputLocked() && controller2.parent.keyIsDown(17)) && ({ var access: tool.Controller.ControllerAccess = this.controller; !access.isInputLocked() && access.parent.keyIsPressed(112); })) {
            var var35: ui.Console = ui.Console.ME;
            if (var35.flags.exists("recording")) {
                var35.flags.remove("recording");
            } else {
                var35.flags.set("recording", true);
            }
            var var161: ui.Console = ui.Console.ME;
            var var163: String = ui.Console.HIDE_CONSOLE;
            if (var161.flags.exists(var163)) {
                var161.flags.remove(var163);
            } else {
                var161.flags.set(var163, true);
            }
            var var169: ui.Console = ui.Console.ME;
            var var171: String = ui.Console.HIDE_DEBUG;
            if (var169.flags.exists(var171)) {
                var169.flags.remove(var171);
            } else {
                var169.flags.set(var171, true);
            }
            ui.Console.ME.updateUIVisibility();
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        if (!controller4.isInputLocked() && controller4.parent.keyIsPressed(114)) {
            var var196: ui.Console;
            var196 = ui.Console.ME;
            var var198: String;
            var198 = ui.Console.HIDE_UI;
            if (var196.flags.exists(var198)) {
                var196.flags.remove(var198);
            } else {
                var196.flags.set(var198, true);
            }
            ui.Console.ME.updateUIVisibility();
        }
        var homunculusEnts: Array<en.Homunculus> = pr.Level.inlineL41(this.curLevel.entitiesByClass, 17969);
        var var242: Bool;
        if (this.hero != null && this.hero.awake) {
            if (this.hero.controlsLocked(true)) {
                if (homunculusEnts.length > 0) {
                    var var40: en.Homunculus;
                    var40 = homunculusEnts[0];
                    var var229: Bool;
                    if (!var40.cd.fastCheck.exists(1166016512)) {
                        var controller3: tool.Controller.ControllerAccess;
                        controller3 = var40.controller;
                        var229 = controller3.manualLock || controller3.parent.isLocked || controller3.parent.exclusiveId != null && controller3.parent.exclusiveId != controller3.id || Sys.time() < controller3.parent.suspendTimer;
                    } else {
                        var229 = true;
                    }
                    var242 = !(var229 || var40.forCinematic || var40._level.game.hasCinematic() || var40.cd.fastCheck.exists(255852544) || var40.cd.fastCheck.exists(801112064));
                } else {
                    var242 = false;
                }
            } else {
                var242 = true;
            }
        } else {
            var242 = false;
        }
        if (var242 && this.controller.isPressed(8)) {
            if (Std.is(this.hero, en.hero.Richter)) {
                new RichterPause();
            } else {
                new DefaultPause();
            }
        }
        var var354: Bool;
        if (this.hero != null) {
            if (this.hero.controlsLocked(true)) {
                if (homunculusEnts.length > 0) {
                    var var322: en.Homunculus;
                    var322 = homunculusEnts[0];
                    var var340: Bool;
                    if (!var322.cd.fastCheck.exists(1166016512)) {
                        var controller6: tool.Controller.ControllerAccess;
                        controller6 = var322.controller;
                        var340 = controller6.manualLock || controller6.parent.isLocked || controller6.parent.exclusiveId != null && controller6.parent.exclusiveId != controller6.id || Sys.time() < controller6.parent.suspendTimer;
                    } else {
                        var340 = true;
                    }
                    var354 = !(var340 || var322.forCinematic || var322._level.game.hasCinematic() || var322.cd.fastCheck.exists(255852544) || var322.cd.fastCheck.exists(801112064));
                } else {
                    var354 = false;
                }
            } else {
                var354 = true;
            }
        } else {
            var354 = false;
        }
        var var437: Bool;
        if (var354) {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var437 = controller7.isPressed(9);
        } else {
            var437 = false;
        }
        if (var437 && !this.hero.lockMap) {
            this.hud.fullscreenMap(true, false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        SpriteLib.TMOD = this.tmod;
        var i: Int = 0;
        for (e in this.outlines) {
            var outlineColorW: Float;
            outlineColorW = this.outlineColor.w;
            var ta: Float = outlineColorW * (0.5 + 0.5 * Math.cos(this.ftime * 0.08 + 6.28 * i / this.outlines.length));
            var eColor: h3d.Vector;
            eColor = e.color;
            eColor.x = this.outlineColor.x;
            eColor.y = this.outlineColor.y;
            eColor.z = this.outlineColor.z;
            eColor.w = 1.0;
            var eAlpha: Float;
            eAlpha = e.alpha;
            var var80: Float;
            var80 = ta - e.alpha;
            e.alpha = eAlpha + var80 * 0.15;
            var eScaleX: Float;
            eScaleX = e.scaleX;
            var var88: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var28: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: FrameData;
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                var realX2: Float;
                realX2 = eFrameData.realX;
                var realY2: Float;
                realY2 = eFrameData.realY;
                var realWid2: Float;
                realWid2 = eFrameData.realWid;
                var realHei2: Float;
                realHei2 = eFrameData.realHei;
                var28 = new h2d.col.IPoint();
                var rpPivot = e.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    var28.x = -Std.int(e.pivot.coordX + realX2);
                    var28.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = e.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        var28.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var28.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                var28 = new h2d.col.IPoint();
                var rpPivot3 = e.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    var28.x = -Std.int(e.pivot.coordX);
                    var28.y = -Std.int(e.pivot.coordY);
                } else {
                    var rpPivot4 = e.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        var28.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var28.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = var28.x;
            e.rawTile.dy = var28.y;
            var sx: Float;
            sx = (eScaleX > 0.0 ? 1 : (eScaleX < 0.0 ? -1 : 0)) * var88 / e.rawTile.width;
            var eScaleY: Float;
            eScaleY = e.scaleY;
            var var173: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var var193: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData2: FrameData;
                eFrameData2 = e.frameData;
                e.rawTile.setPosition(eFrameData2.x, eFrameData2.y);
                e.rawTile.setSize(eFrameData2.wid, eFrameData2.hei);
                var realX3: Float;
                realX3 = eFrameData2.realX;
                var realY3: Float;
                realY3 = eFrameData2.realY;
                var realWid3: Float;
                realWid3 = eFrameData2.realWid;
                var realHei3: Float;
                realHei3 = eFrameData2.realHei;
                var193 = new h2d.col.IPoint();
                var rpPivot5 = e.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    var193.x = -Std.int(e.pivot.coordX + realX3);
                    var193.y = -Std.int(e.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = e.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        var193.x = -Std.int(realWid3 * e.pivot.centerFactorX + realX3);
                        var193.y = -Std.int(realHei3 * e.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = e.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = e.rawTile.height;
                var193 = new h2d.col.IPoint();
                var rpPivot7 = e.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    var193.x = -Std.int(e.pivot.coordX);
                    var193.y = -Std.int(e.pivot.coordY);
                } else {
                    var rpPivot8 = e.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        var193.x = -Std.int(rawTileWidth2 * e.pivot.centerFactorX);
                        var193.y = -Std.int(rawTileHeight2 * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = var193.x;
            e.rawTile.dy = var193.y;
            var sy: Float;
            sy = (eScaleY > 0.0 ? 1 : (eScaleY < 0.0 ? -1 : 0)) * var173 / e.rawTile.height;
            var var271: Float = sx * (1.03 + 0.03 * Math.cos(this.ftime * 0.021));
            e.posChanged = true;
            e.scaleX = var271;
            var var281: Float = sy * (1.03 + 0.03 * Math.cos(this.ftime * 0.03));
            e.posChanged = true;
            e.scaleY = var281;
            i++;
        }
        var var327: Bool;
        if (this.curLevel != null) {
            var curLevelMap: LevelMap = this.curLevel.map;
            var rpGen: Null<Int> = null;
            var rpLoot: Null<Int> = null;
            var var44: Null<Int> = 3;
            var rpMeta: Null<Int> = null;
            var rpVisual: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = curLevelMap.infos.flagsProps;
            if (rpGen != null) {
                var327 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
            } else {
                if (rpLoot != null) {
                    var327 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                } else {
                    if (var44 != null) {
                        var327 = infosFlagsProps.gameplayFlags & 1 << cast(var44, Int) != 0;
                    } else {
                        if (rpMeta != null) {
                            var327 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                        } else {
                            if (rpVisual != null) {
                                var327 = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                            } else {
                                var327 = true;
                            }
                        }
                    }
                }
            }
            var327 = var327 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && curLevelMap.infos.group != 3 && curLevelMap.infos.group != 1;
        } else {
            var327 = false;
        }
        if (var327) {
            var i = 0;
            var hero2: en.Hero = this.hero;
            var var330: Float = hero2.darknessCounter / hero2.get_darknessCounterMax();
            var r: Float = (var330 < 0.0 ? 0.0 : (var330 > 1.0 ? 1.0 : var330));
            for (e1 in this.darkness) {
                e1.set_visible(true);
                var var345: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                e1.posChanged = true;
                e1.x = var345 * 0.5;
                var var355: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                e1.posChanged = true;
                e1.y = var355 * 0.5;
                var var365: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var var367: Float;
                var367 = var365;
                var var372: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                var var374: Float;
                var374 = var372;
                var var386: Float = 1.3 * (var374 < var367 ? var367 : var374) / e1.tile.width + (1.0 - r) * 0.5;
                var var392: Float = var386 * (1.03 + 0.03 * Math.cos(this.ftime * 0.021));
                e1.posChanged = true;
                e1.scaleX = var392;
                var var402: Float = var386 * (1.03 + 0.03 * Math.cos(this.ftime * 0.03));
                e1.posChanged = true;
                e1.scaleY = var402;
                e1.posChanged = true;
                var var420: Float;
                var420 = e1.rotation + (i + 1) * 0.0002 * (i % 2 == 0 ? -1 : 1);
                e1.rotation = var420;
                var var424: Float;
                var424 = (r - 0.5) * 2.0;
                e1.alpha = (var424 < 0.0 ? 0.0 : (var424 > 1.0 ? 1.0 : var424));
                i++;
            }
        } else {
            for (e1 in this.darkness) {
                e1.set_visible(false);
            }
        }
        if (this.hero != null && this.hero.spr != null) {
            var listener: hxd.snd.Listener = hxd.snd.Manager.get().listener;
            var listenerDirection: h3d.Vector = listener.direction;
            listenerDirection.x = 0.0;
            listenerDirection.y = 0.0;
            listenerDirection.z = -1.0;
            listenerDirection.w = 1.0;
            var listenerUp: h3d.Vector = listener.up;
            listenerUp.x = 0.0;
            listenerUp.y = -1.0;
            listenerUp.z = 0.0;
            listenerUp.w = 1.0;
            var listenerPosition: h3d.Vector = listener.position;
            var hero4: en.Hero = this.hero;
            var hero3: en.Hero = this.hero;
            listenerPosition.x = (hero4.spr != null ? hero4.spr.x : (hero4.cx + hero4.xr) * 24.0) / 24.0;
            var var462: Float = (hero3.spr != null ? hero3.spr.y : (hero3.cy + hero3.yr) * 24.0);
            listenerPosition.y = (var462 - this.hero.hei) / 24.0;
            listenerPosition.z = 16.0;
            listenerPosition.w = 1.0;
        }
        for (e2 in this.twitchVotes) {
            if (!e2.isSuspended()) {
                e2.postUpdate();
            }
        }
        var i = 0;
        while (i < this.twitchVotes.length) {
            var var59: tool.Cooldown.TwitchVote;
            var59 = this.twitchVotes[i];
            if (var59.destroyed) {
                this.twitchVotes[i].dispose();
            } else {
                i++;
            }
        }
        if (this._pauseAfterFrames > 0) {
            if (--this._pauseAfterFrames == 0) {
                this.pause();
            }
        }
    }

    public function updateServerStatsHistory(): Void {
        if (this.serverStats != null && this.serverStats.history.length > 0) {
            var prev: { var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; } = this.serverStats.history[this.serverStats.history.length - 1];
            prev.brut = this.hero.brutalityTier;
            prev.surv = this.hero.survivalTier;
            prev.tact = this.hero.tacticTier;
            prev.time = Math.round(this.data.gameTimeS);
        }
    }

    public function incrStatsEarnedCells(v: Int): Void {
        if (this.serverStats != null && this.serverStats.history.length > 0) {
            var var8: { var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; } = this.serverStats.history[this.serverStats.history.length - 1];
            var8.cellsEarned += v;
        }
    }

    public function getCLID(): Int {
        return pr.Game.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.data);
        var dmgTracking2: haxe.ds.StringMap<Float> = this.dmgTracking;
        if (dmgTracking2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var12: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = dmgTracking2.keys();
            while (keys2.hasNext()) {
                var key: String = keys2.next();
                var12.push(key);
            }
            var keysOf_var12 = var12;
            var var51: Int = keysOf_var12.length + 1;
            if (var51 >= 0 && var51 < 128) {
                __ctx.out.addByte(var51);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var51);
            }
            for (var84 in keysOf_var12) {
                if (var84 == null) {
                    __ctx.out.addByte(0);
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var84, null);
                    var var97: Int;
                    var97 = ofString2.length + 1;
                    if (var97 >= 0 && var97 < 128) {
                        __ctx.out.addByte(var97);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var97);
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var get2: Dynamic;
                get2 = dmgTracking2.get(var84);
                var var25: Float;
                var25 = cast(get2, Float);
                __ctx.out.addFloat(var25);
            }
        }
        __ctx.addKnownRef(this.hero);
        __ctx.addKnownRef(this.curLevel);
        var subLevels2: Array<pr.Level> = cast this.subLevels;
        if (subLevels2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var169: Int = subLevels2.length + 1;
            if (var169 >= 0 && var169 < 128) {
                __ctx.out.addByte(var169);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var169);
            }
            for (var203 in subLevels2) {
                __ctx.addKnownRef(var203);
            }
        }
        var v: { var bossRune: Int; var endKind: String; var forge: Array<Float>; var hasMods: Bool; var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>; var isCustom: Bool; var meta: Array<DynElem>; var runNum: Int; } = this.serverStats;
        if (v == null) {
            __ctx.out.addByte(0);
        } else {
            var fbits: Int = 0;
            if (v.endKind != null) {
                fbits = fbits | 1;
            }
            if (v.forge != null) {
                fbits = fbits | 2;
            }
            if (v.history != null) {
                fbits = fbits | 4;
            }
            if (v.meta != null) {
                fbits = fbits | 8;
            }
            var var228: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                __ctx.out.addByte(var228);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var228);
            }
            var vBossRune: Int = v.bossRune;
            if (vBossRune >= 0 && vBossRune < 128) {
                __ctx.out.addByte(vBossRune);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(vBossRune);
            }
            if (fbits & 1 != 0) {
                var vEndKind: String;
                vEndKind = v.endKind;
                if (vEndKind == null) {
                    __ctx.out.addByte(0);
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(vEndKind, null);
                    var var307: Int;
                    var307 = ofString3.length + 1;
                    if (var307 >= 0 && var307 < 128) {
                        __ctx.out.addByte(var307);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var307);
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 2 != 0) {
                var vForge: Array<Float>;
                vForge = v.forge;
                if (vForge == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var357: Int;
                    var357 = vForge.length + 1;
                    if (var357 >= 0 && var357 < 128) {
                        __ctx.out.addByte(var357);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var357);
                    }
                    for (var391 in vForge) {
                        __ctx.out.addFloat(var391);
                    }
                }
            }
            var var422: Int = (v.hasMods ? 1 : 0);
            __ctx.out.addByte(var422);
            if (fbits & 4 != 0) {
                var vHistory: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>;
                vHistory = cast v.history;
                if (vHistory == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var446: Int;
                    var446 = vHistory.length + 1;
                    if (var446 >= 0 && var446 < 128) {
                        __ctx.out.addByte(var446);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var446);
                    }
                    for (var32 in vHistory) {
                        if (var32 == null) {
                            __ctx.out.addByte(0);
                        } else {
                            var var491: Int;
                            var491 = 0;
                            if (var32.level != null) {
                                var491 = var491 | 1;
                            }
                            var var496: Int;
                            var496 = var491 + 1;
                            if (var491 + 1 >= 0 && var491 + 1 < 128) {
                                __ctx.out.addByte(var496);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(var496);
                            }
                            var brut2: Int;
                            brut2 = var32.brut;
                            if (brut2 >= 0 && brut2 < 128) {
                                __ctx.out.addByte(brut2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(brut2);
                            }
                            var cellsEarned2: Int;
                            cellsEarned2 = var32.cellsEarned;
                            if (cellsEarned2 >= 0 && cellsEarned2 < 128) {
                                __ctx.out.addByte(cellsEarned2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(cellsEarned2);
                            }
                            if (var491 & 1 != 0) {
                                var level2: String;
                                level2 = var32.level;
                                if (level2 == null) {
                                    __ctx.out.addByte(0);
                                } else {
                                    var ofString4: haxe.io.Bytes;
                                    ofString4 = haxe.io.Bytes.ofString(level2, null);
                                    var var604: Int;
                                    var604 = ofString4.length + 1;
                                    if (var604 >= 0 && var604 < 128) {
                                        __ctx.out.addByte(var604);
                                    } else {
                                        __ctx.out.addByte(128);
                                        __ctx.out.addInt32(var604);
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                                }
                            }
                            var surv2: Int;
                            surv2 = var32.surv;
                            if (surv2 >= 0 && surv2 < 128) {
                                __ctx.out.addByte(surv2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(surv2);
                            }
                            var tact2: Int;
                            tact2 = var32.tact;
                            if (tact2 >= 0 && tact2 < 128) {
                                __ctx.out.addByte(tact2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(tact2);
                            }
                            var time2: Int;
                            time2 = var32.time;
                            if (time2 >= 0 && time2 < 128) {
                                __ctx.out.addByte(time2);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(time2);
                            }
                        }
                    }
                }
            }
            var var733: Int = (v.isCustom ? 1 : 0);
            __ctx.out.addByte(var733);
            if (fbits & 8 != 0) {
                var vMeta: Array<String>;
                vMeta = cast v.meta;
                if (vMeta == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var757: Int;
                    var757 = vMeta.length + 1;
                    if (var757 >= 0 && var757 < 128) {
                        __ctx.out.addByte(var757);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var757);
                    }
                    for (var791 in vMeta) {
                        if (var791 == null) {
                            __ctx.out.addByte(0);
                        } else {
                            var ofString5: haxe.io.Bytes;
                            ofString5 = haxe.io.Bytes.ofString(var791, null);
                            var var807: Int;
                            var807 = ofString5.length + 1;
                            if (var807 >= 0 && var807 < 128) {
                                __ctx.out.addByte(var807);
                            } else {
                                __ctx.out.addByte(128);
                                __ctx.out.addInt32(var807);
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                        }
                    }
                }
            }
            var vRunNum: Int = v.runNum;
            if (vRunNum >= 0 && vRunNum < 128) {
                __ctx.out.addByte(vRunNum);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(vRunNum);
            }
        }
        hxbit.enumSer.Macros.Level_GameplayMod.doSerialize(__ctx, this.nextTwitchGameplayMod);
        var gameplayMods2: Array<GameplayMod> = cast this.gameplayMods;
        if (gameplayMods2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var885: Int = gameplayMods2.length + 1;
            if (var885 >= 0 && var885 < 128) {
                __ctx.out.addByte(var885);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var885);
            }
            for (var919 in gameplayMods2) {
                hxbit.enumSer.Macros.Level_GameplayMod.doSerialize(__ctx, var919);
            }
        }
        var endGameLoots2: Array<LootType> = cast this.endGameLoots;
        if (endGameLoots2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var934: Int = endGameLoots2.length + 1;
            if (var934 >= 0 && var934 < 128) {
                __ctx.out.addByte(var934);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var934);
            }
            for (var36 in endGameLoots2) {
                hxbit.enumSer.Macros.LootType.doSerialize(__ctx, var36);
            }
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast this.twitchVotes;
        if (twitchVotes2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var982: Int = twitchVotes2.length + 1;
            if (var982 >= 0 && var982 < 128) {
                __ctx.out.addByte(var982);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var982);
            }
            for (var37 in twitchVotes2) {
                __ctx.addKnownRef(var37);
            }
        }
        var twitchParallelSubscribers2: Int = this.twitchParallelSubscribers;
        if (twitchParallelSubscribers2 >= 0 && twitchParallelSubscribers2 < 128) {
            __ctx.out.addByte(twitchParallelSubscribers2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(twitchParallelSubscribers2);
        }
        var bonusQuarterScrollLevels2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.bonusQuarterScrollLevels;
        if (bonusQuarterScrollLevels2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var1062: Array<String> = ([] : Array<String>);
            var keys3: { function hasNext(): Bool; function next(): String; } = bonusQuarterScrollLevels2.keys();
            while (keys3.hasNext()) {
                var key: String = keys3.next();
                var1062.push(key);
            }
            var keysOf_var1062 = var1062;
            var var1070: Int = keysOf_var1062.length + 1;
            if (var1070 >= 0 && var1070 < 128) {
                __ctx.out.addByte(var1070);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var1070);
            }
            for (var1104 in keysOf_var1062) {
                if (var1104 == null) {
                    __ctx.out.addByte(0);
                } else {
                    var ofString6: haxe.io.Bytes;
                    ofString6 = haxe.io.Bytes.ofString(var1104, null);
                    var var1120: Int;
                    var1120 = ofString6.length + 1;
                    if (var1120 >= 0 && var1120 < 128) {
                        __ctx.out.addByte(var1120);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var1120);
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
                var get3: Null<Bool>;
                get3 = (cast bonusQuarterScrollLevels2 : haxe.Constraints.IMap<String, Bool>).get(var1104);
                var var1157: Int;
                var1157 = (get3 ? 1 : 0);
                __ctx.out.addByte(var1157);
            }
        }
        var shopTypeChance2: Int = this.shopTypeChance;
        if (shopTypeChance2 >= 0 && shopTypeChance2 < 128) {
            __ctx.out.addByte(shopTypeChance2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(shopTypeChance2);
        }
        var explorationBonusIncentiveLevel2: String = this.explorationBonusIncentiveLevel;
        if (explorationBonusIncentiveLevel2 == null) {
            __ctx.out.addByte(0);
        } else {
            var ofString7: haxe.io.Bytes = haxe.io.Bytes.ofString(explorationBonusIncentiveLevel2, null);
            var var1211: Int = ofString7.length + 1;
            if (var1211 >= 0 && var1211 < 128) {
                __ctx.out.addByte(var1211);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var1211);
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
        }
        var cursedChestsSpawnMul2: Int = this.cursedChestsSpawnMul;
        if (cursedChestsSpawnMul2 >= 0 && cursedChestsSpawnMul2 < 128) {
            __ctx.out.addByte(cursedChestsSpawnMul2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(cursedChestsSpawnMul2);
        }
        var cursedChestsBonusChance2: Float = this.cursedChestsBonusChance;
        __ctx.out.addFloat(cursedChestsBonusChance2);
        var endGameAchievements2: Array<EAchievement> = cast this.endGameAchievements;
        if (endGameAchievements2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var1316: Int = endGameAchievements2.length + 1;
            if (var1316 >= 0 && var1316 < 128) {
                __ctx.out.addByte(var1316);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var1316);
            }
            for (var41 in endGameAchievements2) {
                hxbit.enumSer.Macros.Achievements_EAchievement.doSerialize(__ctx, var41);
            }
        }
        if (this.shopMimicBiomeDepth == null) {
            __ctx.out.addByte(0);
        } else {
            __ctx.out.addByte(1);
            var shopMimicBiomeDepth2: Int = cast(this.shopMimicBiomeDepth, Int);
            if (shopMimicBiomeDepth2 >= 0 && shopMimicBiomeDepth2 < 128) {
                __ctx.out.addByte(shopMimicBiomeDepth2);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(shopMimicBiomeDepth2);
            }
        }
        var var1403: Int = (this.spawnMimicInNextLevel ? 1 : 0);
        __ctx.out.addByte(var1403);
        var nextCursedLevels2: Array<String> = cast this.nextCursedLevels;
        if (nextCursedLevels2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var1424: Int = nextCursedLevels2.length + 1;
            if (var1424 >= 0 && var1424 < 128) {
                __ctx.out.addByte(var1424);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var1424);
            }
            for (var1458 in nextCursedLevels2) {
                if (var1458 == null) {
                    __ctx.out.addByte(0);
                } else {
                    var ofString8: haxe.io.Bytes;
                    ofString8 = haxe.io.Bytes.ofString(var1458, null);
                    var var1474: Int;
                    var1474 = ofString8.length + 1;
                    if (var1474 >= 0 && var1474 < 128) {
                        __ctx.out.addByte(var1474);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var1474);
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
        }
        var cursedLevelsCount2: Int = this.cursedLevelsCount;
        if (cursedLevelsCount2 >= 0 && cursedLevelsCount2 < 128) {
            __ctx.out.addByte(cursedLevelsCount2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(cursedLevelsCount2);
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("data");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.GameData"));
        schema.fieldsNames.push("dmgTracking");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("curLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.fieldsNames.push("subLevels");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("pr.Level") : Dynamic)));
        schema.fieldsNames.push("serverStats");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "bossRune", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "endKind", opt: false, type: hxbit.PropTypeDesc.PString }, { name: "forge", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PFloat : Dynamic)) }, { name: "hasMods", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "history", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(([{ name: "brut", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "cellsEarned", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "level", opt: false, type: hxbit.PropTypeDesc.PString }, { name: "surv", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "tact", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "time", opt: false, type: hxbit.PropTypeDesc.PInt }])) : Dynamic)) }, { name: "isCustom", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "meta", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)) }, { name: "runNum", opt: false, type: hxbit.PropTypeDesc.PInt }]));
        schema.fieldsNames.push("nextTwitchGameplayMod");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.GameplayMod"));
        schema.fieldsNames.push("gameplayMods");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("level.GameplayMod") : Dynamic)));
        schema.fieldsNames.push("endGameLoots");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("LootType") : Dynamic)));
        schema.fieldsNames.push("twitchVotes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.TwitchVote") : Dynamic)));
        schema.fieldsNames.push("twitchParallelSubscribers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bonusQuarterScrollLevels");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("shopTypeChance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("explorationBonusIncentiveLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("cursedChestsSpawnMul");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cursedChestsBonusChance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("endGameAchievements");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("achievements.EAchievement") : Dynamic)));
        schema.fieldsNames.push("shopMimicBiomeDepth");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("spawnMimicInNextLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("nextCursedLevels");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("cursedLevelsCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pr.Game.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.konamiCodeIdx = 0;
        this.twitchParallelSubscribers = 0;
        this.cursedChestsSpawnMul = 1;
        this.cursedChestsBonusChance = 0.0;
        this.endGamePopUps = ([] : Array<(Void -> Void)>);
        this.nextCursedLevels = ([] : Array<String>);
        this.cursedLevelsCount = 0;
        this.nextLevelOverridenExit = new haxe.ds.StringMap<Dynamic>();
        this.keyModdedSave = new haxe.ds.StringMap<Dynamic>();
        this.lockAssistModeValues = false;
        this.checkedMods = false;
        this.recentSlowMos = 0;
        this.lastVoteUpdate = [];
        this.lastChickenUpdate = "";
        this.lastBossUpdate = "";
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.data = (cast __ctx.getRef(tool.GameData, tool.GameData.__clid) : tool.GameData);
        var input2: haxe.io.Bytes = __ctx.input;
        var var68: Int = input2.get(__ctx.inPos++);
        if (var68 == 128) {
            var68 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var75: Int = var68;
        var var13: haxe.ds.StringMap<Float>;
        var k0: String;
        if (var68 == 0) {
            var13 = null;
        } else {
            var13 = new haxe.ds.StringMap<Float>();
            while (--var75 > 0) {
                var input3: haxe.io.Bytes;
                input3 = __ctx.input;
                var var81: Int;
                var81 = input3.get(__ctx.inPos++);
                if (var81 == 128) {
                    var81 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var81 == 0) {
                    k0 = null;
                } else {
                    var81--;
                    k0 = __ctx.input.getString(__ctx.inPos, var81, null);
                    __ctx.inPos += var81;
                }
                var v0: Float;
                v0 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var13.set(k0, v0);
            }
        }
        this.dmgTracking = var13;
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        this.curLevel = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var input4: haxe.io.Bytes = __ctx.input;
        var var107: Int = input4.get(__ctx.inPos++);
        if (var107 == 128) {
            var107 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var30: Array<pr.Level>;
        if (var107 == 0) {
            var30 = null;
        } else {
            var30 = ([] : Array<pr.Level>);
            var107--;
            for (var121 in 0...var107) {
                var e0: pr.Level;
                e0 = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
                var30[var121] = e0;
            }
        }
        this.subLevels = var30;
        var input5: haxe.io.Bytes = __ctx.input;
        var var131: Int = input5.get(__ctx.inPos++);
        if (var131 == 128) {
            var131 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var131;
        if (var131 == 0) {
            this.serverStats = null;
        } else {
            fbits--;
            var meta: Array<String> = null;
            var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }> = null;
            var forge: Array<Float> = null;
            var endKind: String = null;
            var input6: haxe.io.Bytes = __ctx.input;
            var var144: Int = input6.get(__ctx.inPos++);
            if (var144 == 128) {
                var144 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var bossRune: Int = var144;
            if (fbits & 1 != 0) {
                var input7: haxe.io.Bytes;
                input7 = __ctx.input;
                var var159: Int;
                var159 = input7.get(__ctx.inPos++);
                if (var159 == 128) {
                    var159 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var19: String;
                if (var159 == 0) {
                    var19 = null;
                } else {
                    var159--;
                    var19 = __ctx.input.getString(__ctx.inPos, var159, null);
                    __ctx.inPos += var159;
                }
                endKind = var19;
            }
            if (fbits & 2 != 0) {
                var input8: haxe.io.Bytes;
                input8 = __ctx.input;
                var var181: Int;
                var181 = input8.get(__ctx.inPos++);
                if (var181 == 128) {
                    var181 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var38: Array<Float>;
                if (var181 == 0) {
                    var38 = null;
                } else {
                    var38 = ([] : Array<Float>);
                    var var196: Int;
                    var181--;
                    for (var40 in 0...var181) {
                        var e111: Float;
                        e111 = __ctx.input.getFloat(__ctx.inPos);
                        __ctx.inPos += 4;
                        var38[var40] = e111;
                    }
                }
                forge = var38;
            }
            var input9: haxe.io.Bytes = __ctx.input;
            var hasMods: Bool = input9.get(__ctx.inPos++) != 0;
            if (fbits & 4 != 0) {
                var input10: haxe.io.Bytes;
                input10 = __ctx.input;
                var var217: Int;
                var217 = input10.get(__ctx.inPos++);
                if (var217 == 128) {
                    var217 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var44: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>;
                if (var217 == 0) {
                    var44 = null;
                } else {
                    var44 = ([] : Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>);
                    var var232: Int;
                    var217--;
                    for (var233 in 0...var217) {
                        var input11: haxe.io.Bytes;
                        input11 = __ctx.input;
                        var var238: Int;
                        var238 = input11.get(__ctx.inPos++);
                        if (var238 == 128) {
                            var238 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var e1: { var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; };
                        if (var238 == 0) {
                            e1 = null;
                        } else {
                            var var17: String;
                            var17 = null;
                            var input12: haxe.io.Bytes;
                            input12 = __ctx.input;
                            var var251: Int;
                            var251 = input12.get(__ctx.inPos++);
                            if (var251 == 128) {
                                var251 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var input13: haxe.io.Bytes;
                            input13 = __ctx.input;
                            var var261: Int;
                            var261 = input13.get(__ctx.inPos++);
                            if (var261 == 128) {
                                var261 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            if (var238 - 1 & 1 != 0) {
                                var input14: haxe.io.Bytes;
                                input14 = __ctx.input;
                                var var274: Int;
                                var274 = input14.get(__ctx.inPos++);
                                if (var274 == 128) {
                                    var274 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                var var21: String;
                                if (var274 == 0) {
                                    var21 = null;
                                } else {
                                    var274--;
                                    var21 = __ctx.input.getString(__ctx.inPos, var274, null);
                                    __ctx.inPos += var274;
                                }
                                var17 = var21;
                            }
                            var input15: haxe.io.Bytes;
                            input15 = __ctx.input;
                            var var292: Int;
                            var292 = input15.get(__ctx.inPos++);
                            if (var292 == 128) {
                                var292 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var input16: haxe.io.Bytes;
                            input16 = __ctx.input;
                            var var304: Int;
                            var304 = input16.get(__ctx.inPos++);
                            if (var304 == 128) {
                                var304 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var input17: haxe.io.Bytes;
                            input17 = __ctx.input;
                            var var314: Int;
                            var314 = input17.get(__ctx.inPos++);
                            if (var314 == 128) {
                                var314 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            e1 = { brut: var251, cellsEarned: var261, level: var17, surv: var292, tact: var304, time: var314 };
                        }
                        var44[var233] = e1;
                    }
                }
                history = var44;
            }
            var input18: haxe.io.Bytes = __ctx.input;
            var isCustom: Bool = input18.get(__ctx.inPos++) != 0;
            if (fbits & 8 != 0) {
                var input19: haxe.io.Bytes;
                input19 = __ctx.input;
                var var336: Int;
                var336 = input19.get(__ctx.inPos++);
                if (var336 == 128) {
                    var336 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var346: Array<String>;
                if (var336 == 0) {
                    var346 = null;
                } else {
                    var346 = ([] : Array<String>);
                    var var352: Int;
                    var336--;
                    for (var353 in 0...var336) {
                        var input20: haxe.io.Bytes;
                        input20 = __ctx.input;
                        var var358: Int;
                        var358 = input20.get(__ctx.inPos++);
                        if (var358 == 128) {
                            var358 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var e11: String;
                        if (var358 == 0) {
                            e11 = null;
                        } else {
                            var358--;
                            e11 = __ctx.input.getString(__ctx.inPos, var358, null);
                            __ctx.inPos += var358;
                        }
                        var346[var353] = e11;
                    }
                }
                meta = var346;
            }
            var input21: haxe.io.Bytes = __ctx.input;
            var runNum: Int = input21.get(__ctx.inPos++);
            if (runNum == 128) {
                runNum = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.serverStats = { bossRune: bossRune, endKind: endKind, forge: forge, hasMods: hasMods, history: history, isCustom: isCustom, meta: (cast meta), runNum: runNum };
        }
        var __e: GameplayMod = hxbit.enumSer.Macros.Level_GameplayMod.doUnserialize(__ctx);
        this.nextTwitchGameplayMod = __e;
        var input22: haxe.io.Bytes = __ctx.input;
        var var392: Int = input22.get(__ctx.inPos++);
        if (var392 == 128) {
            var392 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var402: Array<GameplayMod>;
        if (var392 == 0) {
            var402 = null;
        } else {
            var402 = ([] : Array<GameplayMod>);
            var392--;
            for (var409 in 0...var392) {
                var e041: GameplayMod;
                e041 = hxbit.enumSer.Macros.Level_GameplayMod.doUnserialize(__ctx);
                var402[var409] = e041;
            }
        }
        this.gameplayMods = var402;
        var input23: haxe.io.Bytes = __ctx.input;
        var var416: Int = input23.get(__ctx.inPos++);
        if (var416 == 128) {
            var416 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var426: Array<LootType>;
        if (var416 == 0) {
            var426 = null;
        } else {
            var426 = ([] : Array<LootType>);
            var416--;
            for (var433 in 0...var416) {
                var e01: LootType;
                e01 = hxbit.enumSer.Macros.LootType.doUnserialize(__ctx);
                var426[var433] = e01;
            }
        }
        this.endGameLoots = var426;
        var input24: haxe.io.Bytes = __ctx.input;
        var var440: Int = input24.get(__ctx.inPos++);
        if (var440 == 128) {
            var440 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var450: Array<tool.Cooldown.TwitchVote>;
        if (var440 == 0) {
            var450 = null;
        } else {
            var450 = ([] : Array<tool.Cooldown.TwitchVote>);
            var440--;
            for (var457 in 0...var440) {
                var e02: tool.Cooldown.TwitchVote;
                e02 = (cast __ctx.getRef(tool.Cooldown.TwitchVote, tool.Cooldown.TwitchVote.__clid) : tool.Cooldown.TwitchVote);
                var450[var457] = e02;
            }
        }
        this.twitchVotes = var450;
        var input25: haxe.io.Bytes = __ctx.input;
        var var466: Int = input25.get(__ctx.inPos++);
        if (var466 == 128) {
            var466 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.twitchParallelSubscribers = var466;
        var input26: haxe.io.Bytes = __ctx.input;
        var var478: Int = input26.get(__ctx.inPos++);
        if (var478 == 128) {
            var478 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var486: Int = var478;
        var var63: haxe.Constraints.IMap<Dynamic, Dynamic>;
        if (var478 == 0) {
            var63 = null;
        } else {
            var rtMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
            while (--var486 > 0) {
                var input27: haxe.io.Bytes;
                input27 = __ctx.input;
                var var493: Int;
                var493 = input27.get(__ctx.inPos++);
                if (var493 == 128) {
                    var493 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var493 == 0) {
                    k0 = null;
                } else {
                    var493--;
                    k0 = __ctx.input.getString(__ctx.inPos, var493, null);
                    __ctx.inPos += var493;
                }
                var input28: haxe.io.Bytes;
                input28 = __ctx.input;
                var get2: Int;
                get2 = input28.get(__ctx.inPos++);
                var rtFlag = get2 != 0;
                rtMap.set(k0, rtFlag);
            }
            var63 = rtMap;
        }
        this.bonusQuarterScrollLevels = var63;
        var input29: haxe.io.Bytes = __ctx.input;
        var var520: Int = input29.get(__ctx.inPos++);
        if (var520 == 128) {
            var520 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shopTypeChance = var520;
        var input30: haxe.io.Bytes = __ctx.input;
        var var532: Int = input30.get(__ctx.inPos++);
        if (var532 == 128) {
            var532 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v01: String;
        if (var532 == 0) {
            v01 = null;
        } else {
            var532--;
            v01 = __ctx.input.getString(__ctx.inPos, var532, null);
            __ctx.inPos += var532;
        }
        this.explorationBonusIncentiveLevel = v01;
        var input31: haxe.io.Bytes = __ctx.input;
        var var552: Int = input31.get(__ctx.inPos++);
        if (var552 == 128) {
            var552 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cursedChestsSpawnMul = var552;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.cursedChestsBonusChance = float;
        var input32: haxe.io.Bytes = __ctx.input;
        var var569: Int = input32.get(__ctx.inPos++);
        if (var569 == 128) {
            var569 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var579: Array<EAchievement>;
        if (var569 == 0) {
            var579 = null;
        } else {
            var579 = ([] : Array<EAchievement>);
            var569--;
            for (var586 in 0...var569) {
                var e03: EAchievement;
                e03 = hxbit.enumSer.Macros.Achievements_EAchievement.doUnserialize(__ctx);
                var579[var586] = e03;
            }
        }
        this.endGameAchievements = var579;
        var input33: haxe.io.Bytes = __ctx.input;
        var get3: Int = input33.get(__ctx.inPos++);
        if (get3 == 0) {
            this.shopMimicBiomeDepth = null;
        } else {
            var input34: haxe.io.Bytes = __ctx.input;
            var var599: Int = input34.get(__ctx.inPos++);
            if (var599 == 128) {
                var599 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.shopMimicBiomeDepth = var599;
        }
        var input35: haxe.io.Bytes = __ctx.input;
        this.spawnMimicInNextLevel = input35.get(__ctx.inPos++) != 0;
        var input36: haxe.io.Bytes = __ctx.input;
        var var618: Int = input36.get(__ctx.inPos++);
        if (var618 == 128) {
            var618 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var628: Array<String>;
        if (var618 == 0) {
            var628 = null;
        } else {
            var628 = ([] : Array<String>);
            var618--;
            for (var635 in 0...var618) {
                var input37: haxe.io.Bytes;
                input37 = __ctx.input;
                var var640: Int;
                var640 = input37.get(__ctx.inPos++);
                if (var640 == 128) {
                    var640 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e04: String;
                if (var640 == 0) {
                    e04 = null;
                } else {
                    var640--;
                    e04 = __ctx.input.getString(__ctx.inPos, var640, null);
                    __ctx.inPos += var640;
                }
                var628[var635] = e04;
            }
        }
        this.nextCursedLevels = var628;
        var input38: haxe.io.Bytes = __ctx.input;
        var var662: Int = input38.get(__ctx.inPos++);
        if (var662 == 128) {
            var662 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cursedLevelsCount = var662;
    }





}
