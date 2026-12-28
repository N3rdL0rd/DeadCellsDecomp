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

        var messageUser: String = null;
        var current: en.tpet.CaptainChicken = cast null;
        var var7: Bool = false;
        try {
            var message: { var text: String; var user: String; } = tool.twitch.TwitchTools.stringToNamedMessage(d);
            var chicken: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
            if (chicken != null) {
                messageUser = message.user;
                current = en.tpet.CaptainChicken.getCurrent();
                var7 = current != null && current.userNick == messageUser;
            } else {
                var7 = false;
            }
            if (var7) {
                chicken.say(Std.string(message.text), null, null, null);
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
                    chicken.say(Std.string(m.rawWithoutFirstWord()), null, null, null);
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
            var var13: Float = (var12 == null ? 0.0 : var12.frames);
            var var71: Float = var13 / this.cd.baseFps + 1.0;
            var var7: Int;
            var var17: Int;
            if (var71 > 0.0) {
                var7 = Std.int(var71 + 0.5);
                var17 = (var7 < var71 ? var7 + 1 : var7);
            } else {
                if (var71 < 0.0) {
                    var7 = Std.int(var71 - 0.5);
                    var17 = (var7 < var71 ? var7 + 1 : var7);
                } else {
                    var17 = 0;
                }
            }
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
                        i = 0;
                        while (i < 10) {
                            i++;
                            var r: Int;
                            r = 3;
                            var g: en.gr.TwitchEnemyGrenade;
                            g = new en.gr.TwitchEnemyGrenade(boss);
                            g.init();
                            g.throwFree((0.2 + Math.random() * 0.49999999999999994) * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
                            var var167: Float;
                            var167 = 3.0 + Math.random() * 0.5;
                            var gCd: tool.Cooldown;
                            gCd = g.cd;
                            var gCd2: tool.Cooldown;
                            gCd2 = g.cd;
                            var var171: Float;
                            var171 = Math.ffloor(var167 * g.cd.baseFps * 1000.0);
                            var var173: Float;
                            var173 = var171 / 1000.0;
                            var fastCheck2: haxe.ds.IntMap<Dynamic>;
                            fastCheck2 = gCd.fastCheck;
                            var get2: Dynamic;
                            get2 = gCd.fastCheck.get(369098752);
                            var var47: tool.Cooldown.CdInst;
                            var47 = get2;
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
        var var109: Float;
        var var110: en.gr.TwitchEnemyGrenade;
        var cx2: Int;
        var cx3: Float;
        var var113: en.gr.TwitchEnemyGrenade;
        var xr2: Float;
        var var117: Float;
        var var118: en.gr.TwitchEnemyGrenade;
        var cy2: Int;
        var cy3: Float;
        var var121: en.gr.TwitchEnemyGrenade;
        var yr2: Float;
        var hero2: Float;
        var var126: en.gr.TwitchEnemyGrenade;
        var hei2: Float;
        var var129: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var135: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var140: Float;
        var e1Hei: Float;
        var var142: Float;
        var var25: Bool;
        var var31: Bool;
        var var30: LevelMap;
        var e1Cx3: Int;
        var e1Cy3: Int;
        var wid2: Int;
        var var177: en.gr.TwitchEnemyGrenade;
        var e1Cx4: Int;
        var var180: Int;
        var e1Cy4: Int;
        var sightCheckCase2: Bool;
        var var183: en.gr.TwitchEnemyGrenade;
        var e1Cx5: Int;
        var var186: Int;
        var e1Cy5: Int;
        var var191: Bool;
        var var192: Bool;
        var var193: en.gr.TwitchEnemyGrenade;
        var cx4: Int;
        var cx5: Float;
        var var196: en.gr.TwitchEnemyGrenade;
        var xr3: Float;
        var var203: Int;
        var var204: en.gr.TwitchEnemyGrenade;
        var cy4: Int;
        var cy5: Float;
        var var207: en.gr.TwitchEnemyGrenade;
        var yr3: Float;
        var var211: Float;
        var var212: en.gr.TwitchEnemyGrenade;
        var hei3: Float;
        var var219: Int;
        var e1Cx6: Int;
        var e1Cx7: Float;
        var e1Xr2: Float;
        var var228: Int;
        var e1Cy6: Int;
        var e1Cy7: Float;
        var e1Yr2: Float;
        var var234: Float;
        var e1Hei2: Float;
        var var241: Int;
        var var242: Int;
        var var40: Int;
        var var41: Int;
        var var42: Int;
        var mobDmgTier3: LevelMap;
        var wid3: Int;
        var var263: Bool;
        var wid5: Int;
        var var34: LevelMap;
        var cdInst: Bool;
        var var330: LevelMap;
        var var332: Int;
        var wid6: Int;
        var var335: Int;
        var var51: Bool;
        var fastSpots2: Array<Dynamic>;
        var curLevelMap: SpotFlags;
        var var340: Int;
        var var346: LevelMap;
        var wid7: Int;
        var var368: Bool;
        var wid8: Int;
        var var46: LevelMap;
        var var55: Bool;
        var var437: LevelMap;
        var var439: Int;
        var wid9: Int;
        var var442: Int;
        var var56: Bool;
        var fastSpots3: Array<Dynamic>;
        var var447: SpotFlags;
        var var451: Int;
        var var456: Bool;
        var var459: Int;
        var var460: Int;
        var var462: Int;
        var var464: Int;
        var var465: Bool;
        var var466: Int;
        var var467: Int;
        var var468: Int;
        var var469: Int;
        var var471: Int;
        var var475: Int;
        var var60: Int;
        var var61: Int;
        var var476: Bool;
        var var63: Int;
        var var479: LevelMap;
        var wid4: Int;
        var var498: Bool;
        var wid10: Int;
        var var512: LevelMap;
        var var69: Bool;
        var var566: LevelMap;
        var var568: Int;
        var wid11: Int;
        var var571: Int;
        var var71: Bool;
        var fastSpots4: Array<Dynamic>;
        var var576: SpotFlags;
        var var580: Int;
        var var586: Int;
        var var592: Int;
        var var595: LevelMap;
        var wid12: Int;
        var var617: Bool;
        var wid13: Int;
        var var631: LevelMap;
        var var686: Bool;
        var var688: LevelMap;
        var var690: Int;
        var wid14: Int;
        var var693: Int;
        var var696: Bool;
        var fastSpots5: Array<Dynamic>;
        var var699: SpotFlags;
        var var703: Int;
        var var709: Int;
        var var713: Int;
        var var714: Int;
        var var715: Int;
        var var716: Int;
        var var72: ((Int, Int) -> Bool);
        var var722: Int;
        var var723: Int;
        var var725: Int;
        var var727: Int;
        var var728: Bool;
        var var729: Int;
        var var730: Int;
        var var731: Int;
        var var732: Int;
        var var736: Int;
        var var740: Int;
        var var741: Int;
        var var742: Int;
        var var743: Bool;
        var var746: Int;
        var var750: Int;
        var var756: Int;
        var var760: Int;
        var var786: Bool;
        var var820: Float;
        var var822: Float;
        var var824: en.gr.TwitchEnemyGrenade;
        var cx6: Int;
        var cx7: Float;
        var var827: en.gr.TwitchEnemyGrenade;
        var xr4: Float;
        var var829: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var834: Float;
        var var835: en.gr.TwitchEnemyGrenade;
        var cy6: Int;
        var cy7: Float;
        var var838: en.gr.TwitchEnemyGrenade;
        var yr4: Float;
        var var840: Float;
        var var841: en.gr.TwitchEnemyGrenade;
        var hei4: Float;
        var var844: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var848: Float;
        var hei5: Float;
        var var851: Float;
        var intensityFromDist: Float;
        var var864: Float;
        var var866: Bool;
        var var869: en.gr.TwitchEnemyGrenade;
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
                    var110 = g;
                    cx2 = var110.cx;
                    cx3 = var110.cx;
                    var113 = g;
                    xr2 = var113.xr;
                    var117 = (cx3 + var113.xr) * 24.0;
                    var118 = g;
                    cy2 = var118.cy;
                    cy3 = var118.cy;
                    var121 = g;
                    yr2 = var121.yr;
                    hero2 = (cy3 + var121.yr) * 24.0;
                    var126 = g;
                    hei2 = var126.hei;
                    var129 = hero2 - var126.hei * 0.5;
                    e1Cx = e1.cx;
                    e1Cx2 = e1.cx;
                    e1Xr = e1.xr;
                    var135 = (e1Cx2 + e1.xr) * 24.0;
                    e1Cy = e1.cy;
                    e1Cy2 = e1.cy;
                    e1Yr = e1.yr;
                    var140 = (e1Cy2 + e1.yr) * 24.0;
                    e1Hei = e1.hei;
                    var142 = e1.hei * 0.5;
                    var109 = Math.sqrt((var117 - var135) * (var117 - var135) + (var129 - (var140 - var142)) * (var129 - (var140 - var142)));
                }
                var25 = var109 <= e1.radius + r * 24;
            } else {
                var25 = false;
            }
            if (var25) {
                var var20: Entity = g;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var31 = false;
                } else {
                    if (g._level == null) {
                        var30 = null;
                    } else {
                        var30 = g._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var30.wid && e1Cy3 >= 0 && e1Cy3 < var30.hei) {
                        wid2 = var30.wid;
                        var31 = var30.collisions[e1Cx3 + e1Cy3 * var30.wid] & 1 != 0;
                    } else {
                        var31 = true;
                    }
                }
                if (var31) {
                    var177 = g;
                    e1Cx4 = e1.cx;
                    var180 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    sightCheckCase2 = var177.sightCheckCase(var180, e1.cy, false, null);
                    if (!sightCheckCase2) {
                        var183 = g;
                        e1Cx5 = e1.cx;
                        var186 = e1.cx + 1;
                        e1Cy5 = e1.cy;
                        var191 = var183.sightCheckCase(var186, e1.cy, false, null);
                    } else {
                        var191 = true;
                    }
                    var192 = var191;
                } else {
                    var193 = g;
                    cx4 = var193.cx;
                    cx5 = var193.cx;
                    var196 = g;
                    xr3 = var196.xr;
                    var203 = Std.int((cx5 + var196.xr) * 24.0 / 24.0);
                    var204 = g;
                    cy4 = var204.cy;
                    cy5 = var204.cy;
                    var207 = g;
                    yr3 = var207.yr;
                    var211 = (cy5 + var207.yr) * 24.0;
                    var212 = g;
                    hei3 = var212.hei;
                    var219 = Std.int((var211 - var212.hei * 0.5) / 24.0);
                    e1Cx6 = e1.cx;
                    e1Cx7 = e1.cx;
                    e1Xr2 = e1.xr;
                    var228 = Std.int((e1Cx7 + e1.xr) * 24.0 / 24.0);
                    e1Cy6 = e1.cy;
                    e1Cy7 = e1.cy;
                    e1Yr2 = e1.yr;
                    var234 = (e1Cy7 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var241 = Std.int((var234 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var242 = var203;
                        var40 = var219;
                        var41 = var228;
                        var42 = var241;
                        if (var20._level == null) {
                            mobDmgTier3 = null;
                        } else {
                            mobDmgTier3 = var20._level.map;
                        }
                        if (var203 >= 0 && var203 < mobDmgTier3.wid && var219 >= 0 && var219 < mobDmgTier3.hei) {
                            if (var203 >= 0 && var203 < mobDmgTier3.wid && var219 >= 0 && var219 < mobDmgTier3.hei) {
                                wid3 = mobDmgTier3.wid;
                                var263 = mobDmgTier3.collisions[var203 + var219 * mobDmgTier3.wid] & 1 != 0;
                            } else {
                                var263 = true;
                            }
                            if (var263) {
                                wid5 = mobDmgTier3.wid;
                                if (mobDmgTier3.collisions[var203 + var219 * mobDmgTier3.wid] & 4 == 0) {
                                    if (false) {
                                        if (var20._level == null) {
                                            var34 = null;
                                        } else {
                                            var34 = var20._level.map;
                                        }
                                        if (var203 >= 0 && var203 < var34.wid && var219 >= 0 && var219 < var34.hei) {
                                            if (var34.collisions[var203 + var219 * var34.wid] & 8 != 0) {
                                                if (var34.hasColl(var203, var219 + 1)) {
                                                    cdInst = var203 >= 0 && var203 < var34.wid && var219 - 1 >= 0 && var219 - 1 < var34.hei && var34.collisions[var203 + (var219 - 1) * var34.wid] & 512 != 0;
                                                } else {
                                                    cdInst = true;
                                                }
                                            } else {
                                                cdInst = false;
                                            }
                                        } else {
                                            cdInst = false;
                                        }
                                    } else {
                                        cdInst = false;
                                    }
                                } else {
                                    cdInst = true;
                                }
                            } else {
                                cdInst = true;
                            }
                        } else {
                            if (false) {
                                if (var20._level == null) {
                                    var34 = null;
                                } else {
                                    var34 = var20._level.map;
                                }
                                if (var203 >= 0 && var203 < var34.wid && var219 >= 0 && var219 < var34.hei) {
                                    if (var34.collisions[var203 + var219 * var34.wid] & 8 != 0) {
                                        if (var34.hasColl(var203, var219 + 1)) {
                                            cdInst = var203 >= 0 && var203 < var34.wid && var219 - 1 >= 0 && var219 - 1 < var34.hei && var34.collisions[var203 + (var219 - 1) * var34.wid] & 512 != 0;
                                        } else {
                                            cdInst = true;
                                        }
                                    } else {
                                        cdInst = false;
                                    }
                                } else {
                                    cdInst = false;
                                }
                            } else {
                                cdInst = false;
                            }
                        }
                        if (!cdInst) {
                            if (var20._level == null) {
                                var330 = null;
                            } else {
                                var330 = var20._level.map;
                            }
                            var332 = cast(null, Int);
                            wid6 = var330.wid;
                            var335 = var203 + var219 * var330.wid;
                            if (var335 >= var330.fastSpots.length) {
                                var51 = false;
                            } else {
                                fastSpots2 = var330.fastSpots;
                                curLevelMap = var330.fastSpots[var335];
                                if (curLevelMap != null && (var332 > 31 ? curLevelMap.high : curLevelMap.low) & 1 << var332 != 0) { var51 = true; } else { var51 = false; }
                            }
                        } else {
                            var51 = true;
                        }
                        if (var51) {
                            if (var20._level == null) {
                                var346 = null;
                            } else {
                                var346 = var20._level.map;
                            }
                            if (var228 >= 0 && var228 < var346.wid && var241 >= 0 && var241 < var346.hei) {
                                if (var228 >= 0 && var228 < var346.wid && var241 >= 0 && var241 < var346.hei) {
                                    wid7 = var346.wid;
                                    var368 = var346.collisions[var228 + var241 * var346.wid] & 1 != 0;
                                } else {
                                    var368 = true;
                                }
                                if (var368) {
                                    wid8 = var346.wid;
                                    if (var346.collisions[var228 + var241 * var346.wid] & 4 == 0) {
                                        if (false) {
                                            if (var20._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = var20._level.map;
                                            }
                                            if (var228 >= 0 && var228 < var46.wid && var241 >= 0 && var241 < var46.hei) {
                                                if (var46.collisions[var228 + var241 * var46.wid] & 8 != 0) {
                                                    if (var46.hasColl(var228, var241 + 1)) {
                                                        var55 = var228 >= 0 && var228 < var46.wid && var241 - 1 >= 0 && var241 - 1 < var46.hei && var46.collisions[var228 + (var241 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (var20._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = var20._level.map;
                                    }
                                    if (var228 >= 0 && var228 < var46.wid && var241 >= 0 && var241 < var46.hei) {
                                        if (var46.collisions[var228 + var241 * var46.wid] & 8 != 0) {
                                            if (var46.hasColl(var228, var241 + 1)) {
                                                var55 = var228 >= 0 && var228 < var46.wid && var241 - 1 >= 0 && var241 - 1 < var46.hei && var46.collisions[var228 + (var241 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            if (!var55) {
                                if (var20._level == null) {
                                    var437 = null;
                                } else {
                                    var437 = var20._level.map;
                                }
                                var439 = cast(null, Int);
                                wid9 = var437.wid;
                                var442 = var228 + var241 * var437.wid;
                                if (var442 >= var437.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    fastSpots3 = var437.fastSpots;
                                    var447 = var437.fastSpots[var442];
                                    if (var447 != null && (var439 > 31 ? var447.high : var447.low) & 1 << var439 != 0) { var56 = true; } else { var56 = false; }
                                }
                            } else {
                                var56 = true;
                            }
                            var456 = !var56;
                        } else {
                            var456 = true;
                        }
                        if (var456) {
                            var192 = false;
                        } else {
                            var459 = var241 - var219;
                            var460 = var228 - var203;
                            var462 = (var459 < 0 ? -var459 : var459);
                            var464 = (var460 < 0 ? -var460 : var460);
                            var465 = var462 > var464;
                            if (var462 > var464) {
                                var242 = var219;
                                var40 = var203;
                                var41 = var241;
                                var42 = var228;
                            }
                            if (var41 < var242) {
                                var466 = var242;
                                var242 = var41;
                                var41 = var466;
                                var467 = var40;
                                var40 = var42;
                                var42 = var467;
                            }
                            var468 = var41 - var242;
                            var469 = var42 - var40;
                            var var471T: Int = (var469 < 0 ? -var469 : var469);
                            var471 = Math.floor(var471T);
                            var475 = Math.floor(var468 / 2.0);
                            var60 = var40;
                            var61 = (var40 < var42 ? 1 : -1);
                            var476 = true;
                            if (var465) {
                                var63 = var41 + 1;
                                for (var477 in var242...var63) {
                                    if (var20._level == null) {
                                        var479 = null;
                                    } else {
                                        var479 = var20._level.map;
                                    }
                                    if (var60 >= 0 && var60 < var479.wid && var477 >= 0 && var477 < var479.hei) {
                                        if (var60 >= 0 && var60 < var479.wid && var477 >= 0 && var477 < var479.hei) {
                                            wid4 = var479.wid;
                                            var498 = var479.collisions[var60 + var477 * var479.wid] & 1 != 0;
                                        } else {
                                            var498 = true;
                                        }
                                        if (var498) {
                                            wid10 = var479.wid;
                                            if (var479.collisions[var60 + var477 * var479.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var20._level == null) {
                                                        var512 = null;
                                                    } else {
                                                        var512 = var20._level.map;
                                                    }
                                                    if (var60 >= 0 && var60 < var512.wid && var477 >= 0 && var477 < var512.hei) {
                                                        if (var512.collisions[var60 + var477 * var512.wid] & 8 != 0) {
                                                            if (var512.hasColl(var60, var477 + 1)) {
                                                                var69 = var60 >= 0 && var60 < var512.wid && var477 - 1 >= 0 && var477 - 1 < var512.hei && var512.collisions[var60 + (var477 - 1) * var512.wid] & 512 != 0;
                                                            } else {
                                                                var69 = true;
                                                            }
                                                        } else {
                                                            var69 = false;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var20._level == null) {
                                                var512 = null;
                                            } else {
                                                var512 = var20._level.map;
                                            }
                                            if (var60 >= 0 && var60 < var512.wid && var477 >= 0 && var477 < var512.hei) {
                                                if (var512.collisions[var60 + var477 * var512.wid] & 8 != 0) {
                                                    if (var512.hasColl(var60, var477 + 1)) {
                                                        var69 = var60 >= 0 && var60 < var512.wid && var477 - 1 >= 0 && var477 - 1 < var512.hei && var512.collisions[var60 + (var477 - 1) * var512.wid] & 512 != 0;
                                                    } else {
                                                        var69 = true;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    }
                                    if (!var69) {
                                        if (var20._level == null) {
                                            var566 = null;
                                        } else {
                                            var566 = var20._level.map;
                                        }
                                        var568 = cast(null, Int);
                                        wid11 = var566.wid;
                                        var571 = var60 + var477 * var566.wid;
                                        if (var571 >= var566.fastSpots.length) {
                                            var71 = false;
                                        } else {
                                            fastSpots4 = var566.fastSpots;
                                            var576 = var566.fastSpots[var571];
                                            if (var576 != null && (var568 > 31 ? var576.high : var576.low) & 1 << var568 != 0) { var71 = true; } else { var71 = false; }
                                        }
                                    } else {
                                        var71 = true;
                                    }
                                    if (!var71) {
                                        var476 = false;
                                        break;
                                    }
                                    var586 = var475 - var471;
                                    var475 = var586;
                                    if (var586 < 0) {
                                        var60 += var61;
                                        var475 += var468;
                                    }
                                }
                            } else {
                                var592 = var41 + 1;
                                for (var593 in var242...var592) {
                                    if (var20._level == null) {
                                        var595 = null;
                                    } else {
                                        var595 = var20._level.map;
                                    }
                                    if (var593 >= 0 && var593 < var595.wid && var60 >= 0 && var60 < var595.hei) {
                                        if (var593 >= 0 && var593 < var595.wid && var60 >= 0 && var60 < var595.hei) {
                                            wid12 = var595.wid;
                                            var617 = var595.collisions[var593 + var60 * var595.wid] & 1 != 0;
                                        } else {
                                            var617 = true;
                                        }
                                        if (var617) {
                                            wid13 = var595.wid;
                                            if (var595.collisions[var593 + var60 * var595.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var20._level == null) {
                                                        var631 = null;
                                                    } else {
                                                        var631 = var20._level.map;
                                                    }
                                                    if (var593 >= 0 && var593 < var631.wid && var60 >= 0 && var60 < var631.hei) {
                                                        if (var631.collisions[var593 + var60 * var631.wid] & 8 != 0) {
                                                            if (var631.hasColl(var593, var60 + 1)) {
                                                                var686 = var593 >= 0 && var593 < var631.wid && var60 - 1 >= 0 && var60 - 1 < var631.hei && var631.collisions[var593 + (var60 - 1) * var631.wid] & 512 != 0;
                                                            } else {
                                                                var686 = true;
                                                            }
                                                        } else {
                                                            var686 = false;
                                                        }
                                                    } else {
                                                        var686 = false;
                                                    }
                                                } else {
                                                    var686 = false;
                                                }
                                            } else {
                                                var686 = true;
                                            }
                                        } else {
                                            var686 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var20._level == null) {
                                                var631 = null;
                                            } else {
                                                var631 = var20._level.map;
                                            }
                                            if (var593 >= 0 && var593 < var631.wid && var60 >= 0 && var60 < var631.hei) {
                                                if (var631.collisions[var593 + var60 * var631.wid] & 8 != 0) {
                                                    if (var631.hasColl(var593, var60 + 1)) {
                                                        var686 = var593 >= 0 && var593 < var631.wid && var60 - 1 >= 0 && var60 - 1 < var631.hei && var631.collisions[var593 + (var60 - 1) * var631.wid] & 512 != 0;
                                                    } else {
                                                        var686 = true;
                                                    }
                                                } else {
                                                    var686 = false;
                                                }
                                            } else {
                                                var686 = false;
                                            }
                                        } else {
                                            var686 = false;
                                        }
                                    }
                                    if (!var686) {
                                        if (var20._level == null) {
                                            var688 = null;
                                        } else {
                                            var688 = var20._level.map;
                                        }
                                        var690 = cast(null, Int);
                                        wid14 = var688.wid;
                                        var693 = var593 + var60 * var688.wid;
                                        if (var693 >= var688.fastSpots.length) {
                                            var696 = false;
                                        } else {
                                            fastSpots5 = var688.fastSpots;
                                            var699 = var688.fastSpots[var693];
                                            if (var699 != null && (var690 > 31 ? var699.high : var699.low) & 1 << var690 != 0) { var696 = true; } else { var696 = false; }
                                        }
                                    } else {
                                        var696 = true;
                                    }
                                    if (!var696) {
                                        var476 = false;
                                        break;
                                    }
                                    var709 = var475 - var471;
                                    var475 = var709;
                                    if (var709 < 0) {
                                        var60 += var61;
                                        var475 += var468;
                                    }
                                }
                            }
                            var192 = var476;
                        }
                    } else {
                        var713 = var203;
                        var714 = var219;
                        var715 = var228;
                        var716 = var241;
                        if (false) {
                            var72 = g.isPositionEmptyWithoutOneWay;
                        } else {
                            var72 = g.isPositionEmpty;
                        }
                        if (var72(var203, var219) && var72(var228, var241)) {
                            var722 = var241 - var219;
                            var723 = var228 - var203;
                            var725 = (var722 < 0 ? -var722 : var722);
                            var727 = (var723 < 0 ? -var723 : var723);
                            var728 = var725 > var727;
                            if (var725 > var727) {
                                var713 = var219;
                                var714 = var203;
                                var715 = var241;
                                var716 = var228;
                            }
                            if (var715 < var713) {
                                var729 = var713;
                                var713 = var715;
                                var715 = var729;
                                var730 = var714;
                                var714 = var716;
                                var716 = var730;
                            }
                            var731 = var715 - var713;
                            var732 = var716 - var714;
                            var var736T: Int = (var732 < 0 ? -var732 : var732);
                            var736 = Math.floor(var736T);
                            var740 = Math.floor(var731 / 2.0);
                            var741 = var714;
                            var742 = (var714 < var716 ? 1 : -1);
                            var743 = true;
                            if (var728) {
                                var746 = var715 + 1;
                                for (var747 in var713...var746) {
                                    if (!var72(var741, var747)) {
                                        var743 = false;
                                        break;
                                    }
                                    var750 = var740 - var736;
                                    var740 = var750;
                                    if (var750 < 0) {
                                        var741 += var742;
                                        var740 += var731;
                                    }
                                }
                            } else {
                                var756 = var715 + 1;
                                for (var757 in var713...var756) {
                                    if (!var72(var757, var741)) {
                                        var743 = false;
                                        break;
                                    }
                                    var760 = var740 - var736;
                                    var740 = var760;
                                    if (var760 < 0) {
                                        var741 += var742;
                                        var740 += var731;
                                    }
                                }
                            }
                            var192 = var743;
                        } else {
                            var192 = false;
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
            var var75: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
            if (null != null) {
                var786 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var786 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var75 != null) {
                        var786 = infosFlagsProps.gameplayFlags & 1 << cast(var75, Int) != 0;
                    } else {
                        if (null != null) {
                            var786 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var786 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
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
                            var824 = g;
                            cx6 = var824.cx;
                            cx7 = var824.cx;
                            var827 = g;
                            xr4 = var827.xr;
                            var829 = cx7 + var827.xr;
                            cx8 = var19.cx;
                            cx9 = var19.cx;
                            xr5 = var19.xr;
                            var834 = var829 - (cx9 + var19.xr);
                            var835 = g;
                            cy6 = var835.cy;
                            cy7 = var835.cy;
                            var838 = g;
                            yr4 = var838.yr;
                            var840 = cy7 + var838.yr;
                            var841 = g;
                            hei4 = var841.hei;
                            var844 = var840 - 0.020833333333333332 * var841.hei;
                            cy8 = var19.cy;
                            cy9 = var19.cy;
                            yr5 = var19.yr;
                            var848 = cy9 + var19.yr;
                            hei5 = var19.hei;
                            var851 = var848 - 0.020833333333333332 * var19.hei;
                            var822 = var834 * var834 + (var844 - var851) * (var844 - var851);
                        }
                        var820 = Math.sqrt(var822);
                    }
                    if (var820 < r) {
                        intensityFromDist = g.getIntensityFromDist(var19, r);
                        var864 = 8.0 * intensityFromDist;
                        if (8.0 * intensityFromDist <= 0.0) {
                            continue;
                        }
                        var866 = true;
                        if (g.parent != null) {
                            var869 = g;
                            parent2 = var869.parent;
                            var866 = Std.is(var869.parent, en.Hero);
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
                        i = 0;
                        while (i < 8) {
                            i++;
                            curLevelMap = this.curLevel.map;
                            var mobDmgTier2: Int;
                            mobDmgTier2 = curLevelMap.mobDmgTier;
                            e = en.Mob.create("Fly", this.curLevel, boss.cx, boss.cy, curLevelMap.mobDmgTier);
                            e.bump((0.3 + Math.random() * 0.5) * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.2), null);
                            e.setAffectS(63, 3.0);
                            e.setAffectS(8, 0.7 + Math.random() * 0.8);
                            e.setNemesisTarget(this.hero);
                        }
                    case "rain":
                        n = Std.int(cast 25);
                        wid = 24.0 * (cast 20);
                        for (i in 0...n) {
                            if (Data.truelle == null) {
                                var56 = null;
                            } else {
                                var56 = Data.truelle.byId.get("TwitchBossRainDmg");
                            }
                            var var62: Array<Float> = (var56 == null ? null : var56.value0);
                            var curLevelMap2: LevelMap;
                            curLevelMap2 = this.curLevel.map;
                            mobDmgTier3 = curLevelMap2.mobDmgTier;
                            a = tool.atk.AttackUtils.createFromMob(null, var62, curLevelMap2.mobDmgTier);
                            var ang: Float;
                            ang = 1.37;
                            var b: en.bu.MagicBall;
                            b = new en.bu.MagicBall(boss, a, ang, 0.15 + Math.random() * 0.15, 8408543);
                            b.init();
                            b.initOrigin((boss.cx + boss.xr) * 24.0 - 120.0 - wid * 0.5 + i / (n - 1) * wid + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5 - 360.0);
                            b.ignoreWalls = true;
                            b.maxDist = (cast 11) * 4.0 * 24.0;
                            var var301: Float;
                            var301 = Math.random() * (cast 3);
                            b.bulletDelayF = (var301 <= 0.0 ? 0.0 : 60.0 * var301);
                        }
                    case "zombies":
                        i = 0;
                        while (i < 8) {
                            i++;
                            var curLevelMap3: LevelMap;
                            curLevelMap3 = this.curLevel.map;
                            var mobDmgTier4: Int;
                            mobDmgTier4 = curLevelMap3.mobDmgTier;
                            e = en.Mob.create("Zombie", this.curLevel, boss.cx, boss.cy, curLevelMap3.mobDmgTier);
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
        var map: LevelMap = null;
        for (map_it in maps) {
            map = map_it;
            map.mobDmgTier = refLevel.map.mobDmgTier;
            map.lootLevel = refLevel.map.lootLevel;
        }
        var levels: Array<pr.Level> = ([] : Array<pr.Level>);
        for (map in maps) {
            var lvl: pr.Level;
            lvl = new pr.Level(this, map, refLevel, true, false, null);
            var lvlEntitiesByClass: haxe.ds.IntMap<Array<Dynamic>>;
            lvlEntitiesByClass = lvl.entitiesByClass;
            var tc: en.inter.TreasureChest;
            tc = (pr.Level.inlineL41(lvl.entitiesByClass, 5789) : Array<en.inter.TreasureChest>)[0];
            tc.addContent(item);
            var i: Int;
            i = 0;
            var var58: Int;
            var58 = Std.int(cast 8);
            var lvlMap: LevelMap;
            lvlMap = lvl.map;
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
        var var238: String;
        var group2: Int;
        var var47: String;
        var user4: User;
        var var260: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>;
        var var276: String;
        var group3: Int;
        var availableHeads: Array<String>;
        var data3: tool.GameData;
        var dataCgData3: CustomGameData;
        var headsLocked2: Array<Dynamic>;
        var user5: User;
        var var324: String;
        var group4: Int;
        var var21: Bool;
        var curLevelPowers: Array<Power>;
        var var80: HUD;
        var data4: tool.GameData;
        var var417: Null<Int>;
        var lvlRoot: h2d.Layers;
        var var490: Array<GameplayMod>;
        var var522: Null<Int>;
        var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var39: Bool;
        var var533: Bool;
        var l: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var validLevelsLength: Int;
        var random2: Int;
        var var11100: Int;
        var m: MobGenInfos;
        var m1: MobGenInfos;
        var chosenMob: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var addedToExistingExtra: Bool;
        var extraMaxSpawn: Null<Int>;
        var chosenMobId: String;
        var var686: LevelMap;
        var gameplayMods3: Array<GameplayMod>;
        var var783: Null<Int>;
        var var798: Null<Int>;
        var var813: Null<Int>;
        var cd2: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var var871: Null<Int>;
        var flagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var152: Bool;
        var var155: tool.vote.VoteAffixType;
        var var914: Null<Int>;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var e1Cd2: tool.Cooldown;
        var e1Cd: tool.Cooldown;
        var var968: Float;
        var var970: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var var164: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var hero2: en.Hero;
        var equippedWeaponOn: tool.InventItem;
        var newIi: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var newIiKind: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var1015: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var hero3: en.Hero;
        var hero4: en.Hero;
        var hero5: en.Hero;
        var refreshWeapon2: ((Int, tool.InventItem, tool.InventItem) -> Void);
        var dualWeaponChosen: Bool;
        var leftItem: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var leftItemKind: tool.InventItemKind;
        var var1100: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var rightItem: tool.InventItem;
        var rightSkill: tool.InventItem;
        var leftSkill: tool.InventItem;
        var var1166: Null<Int>;
        var var1168: Bool;
        
        var var187: ((Float) -> Void);
        var cd3: Cooldown;
        var var1186: Float;
        var var1188: CdInst;
        var var1201: CdInst;
        var var1216: CdInst;
        var var192: (Void -> Tween);
        var var1230: (Void -> Void);
        tool.log.LogUtils.logInformation("Loading level " + id, cast { fileName: "src/pr/Game.hx", lineNumber: 805, className: "pr.Game", methodName: "loadMainLevel" });
        var var12: Dynamic = Data.level.byId.get(id);
        var levelInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = var12;
        var isInRichterMode: Bool = Std.is(this.hero, en.hero.Richter) || id == "RichterCastle";
        var var34: Int;
        var i: Int;
        if (!this.get_isInSubMode()) {
            if (id == "PrisonStart") {
                var userStatsRuns: Int;
                userStatsRuns = this.user.userStats.runs;
                var dataCgData: CustomGameData;
                dataCgData = this.data.cgData;
                var var27: Bool;
                var27 = this.user.activeMods != null && this.user.activeMods.length > 0;
                var br_numActivated2: Int;
                br_numActivated2 = this.user.br_numActivated();
                var allMetaUnlocked: Array<String>;
                allMetaUnlocked = this.user.itemMeta.getAllMetaUnlocked();
                var var32: Array<Float>;
                var32 = ([] : Array<Float>);
                var34 = this.user.itemMeta.f_getMaxUpgradeLevel() + 1;
                for (i in 1...var34) {
                    var user2: User;
                    user2 = this.user;
                    var32.push(this.user.itemMeta.f_getRawInvestedRatio(i));
                }
                this.serverStats = { runNum: userStatsRuns, isCustom: dataCgData != null, hasMods: var27, bossRune: br_numActivated2, endKind: null, meta: (cast allMetaUnlocked), forge: var32, history: ([] : Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>) };
            }
            if (this.data.cgData != null && this.data.cgData.randomSkin && (id == "PrisonStart" || this.data.cgData.randomSkinEveryLevel && levelInfos.group == 0)) {
                var availableSkins: Array<String>;
                availableSkins = this.user.itemMeta.listSkinAvailable();
                var availableSkins1: Array<String>;
                availableSkins1 = ([] : Array<String>);
                for (var226 in availableSkins) {
                    var data2: tool.GameData;
                    data2 = this.data;
                    var dataCgData2: CustomGameData;
                    dataCgData2 = this.data.cgData;
                    var skinsLocked2: Array<Dynamic>;
                    skinsLocked2 = dataCgData2.skinsLocked;
                    if (dataCgData2.skinsLocked.indexOf(var226, null) == -1) {
                        availableSkins1.push(var226);
                    }
                }
                if (availableSkins1.length > 0) {
                    var newSkin: String;
                    newSkin = availableSkins1[Std.random(availableSkins1.length - 1 + 1)];
                    if (!this.hero.initDone) {
                        var user3: User;
                        user3 = this.user;
                        var238 = newSkin;
                        if (newSkin == null) {
                            var238 = "PrisonerDefault";
                        }
                        try {
                            var12 = Data.item.byId.get(var238);
                            if (var12 == null) {
                                var238 = "PrisonerDefault";
                            }
                        } catch (var12:Dynamic) {
                            var238 = "PrisonerDefault";
                        }
                        group2 = (cast Data.item.byId.get(var238) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
                        if (group2 != 13) {
                            throw var238 + " is not a Skin ID !";
                        }
                        var47 = var238;
                        user3.heroSkin = var238;
                    } else {
                        this.hero.applySkin(newSkin);
                    }
                }
            } else {
                if (levelInfos.group == 0 && this.user.getHeroSkinInfos().consoleCmdId == "hotlineMiami") {
                    user4 = this.user;
                    var260 = ([] : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
                    for (var264 in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>)) {
                        if (var264.consoleCmdId == "hotlineMiami" && var264.item != this.user.getHeroSkinInfos().item) {
                            var260.push(var264);
                        }
                    }
                    var276 = var260[Std.random(2)].item;
                    if (var276 == null) {
                        var276 = "PrisonerDefault";
                    }
                    try {
                        var12 = Data.item.byId.get(var276);
                        if (var12 == null) {
                            var276 = "PrisonerDefault";
                        }
                    } catch (var12:Dynamic) {
                        var276 = "PrisonerDefault";
                    }
                    group3 = (cast Data.item.byId.get(var276) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
                    if (group3 != 13) {
                        throw var276 + " is not a Skin ID !";
                    }
                    user4.heroSkin = var276;
                }
            }
            if (this.data.cgData != null && this.data.cgData.randomHead && (id == "PrisonStart" || this.data.cgData.randomHeadEveryLevel && levelInfos.group == 0)) {
                availableHeads = ([] : Array<String>);
                for (var308 in this.user.itemMeta.listHeadsAvailable()) {
                    data3 = this.data;
                    dataCgData3 = this.data.cgData;
                    headsLocked2 = dataCgData3.headsLocked;
                    if (dataCgData3.headsLocked.indexOf(var308, null) == -1 && this.isCompatibleHead(var308)) {
                        availableHeads.push(var308);
                    }
                }
                if (availableHeads.length > 0) {
                    user5 = this.user;
                    var324 = availableHeads[Std.random(availableHeads.length - 1 + 1)];
                    if (var324 == null) {
                        var324 = "BaseFlame";
                    }
                    try {
                        var12 = Data.item.byId.get(var324);
                        if (var12 == null) {
                            var324 = "BaseFlame";
                        }
                    } catch (var12:Dynamic) {
                        var324 = "BaseFlame";
                    }
                    group4 = (cast Data.item.byId.get(var324) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
                    if (group4 != 14) {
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
            var21 = Std.is(this.hero, en.hero.Richter);
            if (!var21) {
                this.hero = en.Hero.create(this, "Richter");
            }
            if (this.curLevel != null) {
                for (power in this.curLevel.powers) {
                    var21 = power.destroyed;
                    if (!var21) {
                        power.destroyed = true;
                        if (!power.owner.destroyed && power.owner._level != null) {
                            power.onEnd();
                        }
                    }
                    power.onDispose();
                }
                curLevelPowers = cast this.curLevel.powers;
                curLevelPowers.splice(0, curLevelPowers.length);
            }
        } else {
            var21 = Std.is(this.hero, en.hero.Richter);
            if (var21) {
                this.hero = en.Hero.create(this, "Beheaded");
            }
        }
        var cache: haxe.ds.StringMap<Dynamic> = hxd.res.Loader.currentInstance.cache;
        var r: { function hasNext(): Bool; function next(): Dynamic; } = cache.iterator();
        while (r.hasNext()) {
            var12 = r.next();
            var r1: hxd.res.Resource = var12;
            var21 = Std.is(r1, hxd.res.Resource);
            if (!var21) {
                r1 = null;
            }
            if (r1 == null || r1.entry.get_path().substr(0, 5) != "music" || Assets.PRELOAD_SUB_MUSICS.indexOf(r1.entry.get_path(), null) >= 0) {
                continue;
            }
            var r1Entry: hxd.fs.FileEntry = r1.entry;
            cache.remove(r1.entry.get_path());
        }
        this.user.story.onLoadMainLevel(this, id);
        tool.atk.AttackData.initPool(200);
        if (this.hero != null) {
            this.hero.activeSkillsManager.clearSavedItemCooldowns();
            this.hero.cleanDOT();
            if (levelInfos.group != 1 && levelInfos.id != "BossRushHUB" && !this.isBossRush()) {
                this.data.killCount = 0;
                this.data.maxKillCount = 0;
                if (!this.get_isInSubMode() && id != "PrisonStart") {
                    this.data.gameFlags.set("FlawlessBiome", 1);
                }
                var80 = HUD.ME;
                var80.killCount.setIcon(Assets.fx.getTile("iconPerfect"));
                var80.killCount.setValue(0, false);
                var80.killCount.onResize();
            } else {
                this.user.deathCells = 0;
                this.hero.restoreDepletedItems();
                if (this.curLevel != null && this.curLevel.map.id == "Distillery" && this.hero.cd.fastCheck.exists(775946240)) {
                    Achievements.setAchievement(EAchievement.FEAT_FINISHLEVEL_NOLAUNCHER);
                }
                if (!this.get_isInSubMode() && this.curLevel != null && this.curLevel.map.id != "PrisonStart") {
                    data4 = this.data;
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
                    this.delayer.addS(null, () -> this.log.head("MushroomBoi"), 2.0);
                }
            }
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
        var lvl: pr.Level = null;
        for (lvl_it in this.subLevels) {
            lvl = lvl_it;
            if (lvl.root != null) {
                lvlRoot = lvl.root;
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
                if (var518.group == 0) {
                    var522 = 16;
                    flagsProps2 = var518.flagsProps;
                    if (var522 != null) {
                        var39 = flagsProps2.genFlags & 1 << cast(var522, Int) != 0;
                    } else {
                        if (null != null) {
                            var39 = flagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var39 = flagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var39 = flagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        var39 = flagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        var39 = true;
                                    }
                                }
                            }
                        }
                    }
                    var533 = !var39;
                } else {
                    var533 = false;
                }
                if (var533) {
                    var512.push(var518);
                }
            }
            var validLevels: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = var512;
            var scrollCount: Int = Std.random(4);
            var stringMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
            var l: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = null;
            for (l_it in (cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
                l = l_it;
                stringMap.set(l.id, false);
            }
            this.bonusQuarterScrollLevels = stringMap;
            i = 0;
            while (i < scrollCount) {
                i++;
                validLevelsLength = validLevels.length;
                random2 = Std.random(validLevels.length - 1 + 1);
                l = validLevels[random2];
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
        if (!tool.utils.GameUtils.haveVisitedBiome("Bank") && !Main.ME.options.assistMode.lockMimicSpawn) {
            if (this.shopMimicBiomeDepth != null && lInfos.worldDepth >= cast(this.shopMimicBiomeDepth, Int) && !this.get_isInSubMode() && this.user.userStats.hasSeenMob("ShopMimic") && this.user.br_getDifficulty() > 0) {
                this.shopMimicBiomeDepth = null;
                this.spawnMimicInNextLevel = true;
                this.data.gameFlags.set("shopMimicSpawned", 1);
            }
        } else {
            this.shopMimicBiomeDepth = null;
            this.spawnMimicInNextLevel = false;
            this.data.gameFlags.set("shopMimicSpawned", 1);
        }
        var lgen: LevelGen = new LevelGen(Boot.tryRender);
        var var616: Int = this.data.gameSeed + this.getUniqId();
        if (forcedSeed != null) {
            var lvlSeed: Int = cast(forcedSeed, Int);
            var11100 = lvlSeed;
        } else {
            var11100 = var616;
        }
        var maps: Array<LevelMap> = lgen.generate(this.user, var11100, lInfos);
        var extras: Array<MobGenInfos> = ([] : Array<MobGenInfos>);
        var bonusTotalMobCount: Int = 0;
        if (this.hasGameplayMod(GameplayMod.ExtraFlyingBois)) {
            m = new MobGenInfos("BatKamikaze", cast 3);
            extras.push(m);
            m = new MobGenInfos("Fly", cast 5);
            m.setPack(2, 3);
            extras.push(m);
        }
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
            i = 0;
            while (i < count) {
                i++;
                var12 = rseed.arrayPick((cast cursedMobs : Array<Dynamic>));
                chosenMob = var12;
                addedToExistingExtra = false;
                for (extra in extras) {
                    if (extra.mobId == chosenMob.id) {
                        extraMaxSpawn = extra.maxSpawn;
                        extra.setMaxSpawn(cast(extra.maxSpawn, Int) + 1);
                        addedToExistingExtra = true;
                    }
                }
                if (addedToExistingExtra) {
                    continue;
                }
                chosenMobId = chosenMob.id;
                m = new MobGenInfos(chosenMob.id);
                m.setMaxSpawn(1);
                extras.push(m);
            }
            bonusTotalMobCount += count;
        }
        lgen.genMobs(this.user, maps, extras, bonusTotalMobCount);
        Boot.tryRender();
        var isSecret: Bool = false;
        var mapsLength: Int = maps.length;
        for (i in 0...mapsLength) {
            var686 = maps[i];
            new pr.Level(this, var686, null, isSecret, i > 0, cine_);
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
        var var713: Array<LevelMap> = ([] : Array<LevelMap>);
        for (var716 in var704) {
            var713.push(var716.map);
        }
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
            var gameplayModsLength: Int = this.gameplayMods.length;
            for (i in 0...gameplayModsLength) {
                gameplayMods3 = cast this.gameplayMods;
                if (this.gameplayMods[i] != this.nextTwitchGameplayMod && id != "PrisonStart") {
                    continue;
                }
                this.delayer.addS(null, function(): Void {

        var log2: LogManager = this.log;
        var gPModeDesc: String = Lang.getGPModeDesc(this.gameplayMods[i]);
        var var33: GameplayMod = this.gameplayMods[i];
        var var38: String = (var33 == this.nextTwitchGameplayMod ? GetText.inlineL113(Lang.t, "Modification votée par vos spectateurs", null) : null);
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("TwitchGameplayMod");
        log2.twitch(gPModeDesc, var38, 8507318, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
    
        }, 1.5 + 2 * i);
            }
        }
        var achievementDelayTime: Float = 1.0;
        if (lInfos.dlc == "Purple" && lInfos.group != 1) {
            achievementDelayTime = 3.5;
        }
        if (!this.isBossRush()) {
            this.delayer.addS(null, function(): Void {

        var group2: Int;
        var lastid: String;
        var mainPath: Array<{ var id: String; var t: Float; }>;
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var60: String;
        if (lInfos.name != null) {
            var nameLength: Int = lInfos.name.length;
            if (nameLength > 0 && !isSecret) {
                group2 = lInfos.group;
                if (group2 == 0) {
                    lastid = null;
                    if (id != "PrisonStart") {
                        mainPath = ([] : Array<{ var id: String; var t: Float; }>);
                        for (var16 in this.data.gameTimePerLevel) {
                            dataLevel = Data.level;
                            byId2 = dataLevel.byId;
                            if ((cast dataLevel.byId.get(var16.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group == 0) {
                                mainPath.push(var16);
                            }
                        }
                        if (mainPath.length > 0) {
                            var60 = mainPath[mainPath.length - 1].id;
                        } else {
                            var60 = null;
                        }
                        lastid = var60;
                    }
                    this.user.userStats.reachBiome(id, lastid);
                } else {
                    this.user.userStats.reachBiome(id, null);
                }
                if (this.isScoring()) {
                    this.log.textWithTitle(GetText.inlineL113(Lang.t, "Défi Quotidien", null), Lang.t.get(lInfos.name, null), null, null);
                    var audioTmp1 = Audio.ME;
                    var loaderTmp1 = hxd.Res.get_loader();
                    audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/gpfeedback/gong.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
                if (hasExplorationBonusIncentive) {
                    this.log.textWithTitle(GetText.inlineL113(Lang.t, "Incentivized biomes || Incentive popup on enter level", null), GetText.inlineL113(Lang.t, "Mobs will drop more cells and gold here.", null), null, null);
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
            if (userStory4.counters.exists("BankUnlockPopUp")) {
                var783 = userStory4.counters.get("BankUnlockPopUp");
            } else {
                var783 = 0;
            }
            if (var783 != 1 && (cast(this.getBiomeVisitCount("Throne"), Int) > 0 || cast(this.getBiomeVisitCount("QueenArena"), Int) > 0)) {
                this.endGamePopUps.push(function() {
        new RewardPopup(Data.item.byId.get("BankUnlock"), () -> this.checkForNextPopUp(), true);
        this.user.story.counters.set("BankUnlockPopUp", 1);
    });
            }
            var userStory: tool.StoryManager = this.user.story;
            if (userStory.counters.exists("BRUnlockPopUp")) {
                var798 = userStory.counters.get("BRUnlockPopUp");
            } else {
                var798 = 0;
            }
            if (var798 != 1 && (cast(this.getBiomeVisitCount("Throne"), Int) > 0 || cast(this.getBiomeVisitCount("QueenArena"), Int) > 0)) {
                this.endGamePopUps.push(function() {
        var p: RewardPopup = new RewardPopup(Data.item.byId.get("BossRushUnlock"), () -> this.checkForNextPopUp(), true);
        this.user.story.counters.set("BRUnlockPopUp", 1);
    });
            }
            var userStory2: tool.StoryManager = this.user.story;
            if (userStory2.counters.exists("1BCPopUp")) {
                var813 = userStory2.counters.get("1BCPopUp");
            } else {
                var813 = 0;
            }
            if (var813 == 1) {
                this.endGamePopUps.push(function() {
        var p: ModalPopUp = new ModalPopUp(false, null);
        p.onClose = () -> this.checkForNextPopUp();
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
        var var136: Bool = this.data._twitchMode;
        if (var136) {
            this.data.twitchBossUser = null;
            this.data.twitchBossDisplayName = null;
            if (Main.ME.cd.fastCheck.exists(243269632)) {
                cd2 = Main.ME.cd;
                for (var147 in cd2.cdList) {
                    if (var147.k == 243269632) {
                        cdList2 = cast cd2.cdList;
                        cd2.cdList.remove(var147);
                        var147.frames = 0.0;
                        var147.cb = null;
                        k2 = var147.k;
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
            var34 = this.curLevel.map.infos.group;
            if (var34 == 1) {
                if (this.data.twitchLevelsMods && Std.int(cast 3) > 0) {
                    if (this.curLevel.map.infos.transitionTo != null) {
                        var871 = 0;
                        flagsProps3 = (this.curLevel.map.infos : Data.Level).transitionTo.flagsProps;
                        if (null != null) {
                            var152 = flagsProps3.genFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var152 = flagsProps3.lootFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var152 = flagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (var871 != null) {
                                        var152 = flagsProps3.metaFlags & 1 << cast(var871, Int) != 0;
                                    } else {
                                        var152 = null == null || flagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                                    }
                                }
                            }
                        }
                        var152 = !var152;
                    } else {
                        var152 = true;
                    }
                    if (var152) {
                        new tool.vote.ChooseNextGameplay();
                    }
                }
                if (this.data.twitchTalismanAffix && Std.int(cast 0) > 0 && this.curLevel.map.id != "PrisonDepths") {
                    if ((this.curLevel.map.infos.worldDepth : Int) % 2 == 0) {
                        var155 = tool.vote.VoteAffixType.Affix;
                    } else {
                        var155 = tool.vote.VoteAffixType.Tier;
                    }
                    new tool.vote.ChooseTalismanAffix(var155);
                }
            } else {
                var136 = this.data.twitchChicken;
                if (var136) {
                    this.launchChickenVote();
                }
                new tool.vote.SecretTip();
                var914 = 0;
                infosFlagsProps = this.curLevel.map.infos.flagsProps;
                if (null != null) {
                    var136 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var136 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var136 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (var914 != null) {
                                var136 = infosFlagsProps.metaFlags & 1 << cast(var914, Int) != 0;
                            } else {
                                var136 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (var136) {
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
                e1Cd2 = e1.cd;
                e1Cd = e1.cd;
                var968 = Math.ffloor(10.0 * e1.cd.baseFps * 1000.0);
                var970 = var968 / 1000.0;
                fastCheck2 = e1Cd2.fastCheck;
                var12 = e1Cd2.fastCheck.get(673185792);
                var164 = var12;
                if (var164 != null && var970 < var164.frames) {
                    continue;
                }
                if (var970 <= 0.0 && var164 != null) {
                    if (var164 != null) {
                        cdList3 = cast e1Cd2.cdList;
                        e1Cd2.cdList.remove(var164);
                        var164.frames = 0.0;
                        e1Cd2.fastCheck.remove(var164.k);
                    }
                } else {
                    if (var164 != null) {
                        var164.frames = var970;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(673185792, var970);
                        fastCheck3 = e1Cd2.fastCheck;
                        e1Cd2.fastCheck.set(673185792, cdInst);
                        e1Cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.hero != null && this.hero.awake && this.curLevel != null && levelInfos.group == 1 && this.hasGameplayMod(GameplayMod.RandomEquipment)) {
            var mainTier: String = this.hero.inventory.getMainTier(false);
            var refreshWeapon: ((Int, tool.InventItem) -> tool.InventItem) = function(lg: Int, mainTier_p: tool.InventItem): tool.InventItem {

        var newIi: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var newIiKind: tool.InventItemKind;
        var var15: String = "";
        var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var otherPosId: Int;
        var otherIi: tool.InventItem;
        if (mainTier_p != null) {
            newIi = lootGen.getNewRandItemInGroup(mainTier_p, mainTier);
            if (newIi != null) {
                this.hero.dropAndUpdateItem(mainTier_p);
                this.hero.inventory.add(newIi);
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
                    otherPosId = (lg == 0 ? 1 : 0);
                    otherIi = this.hero.inventory.getEquippedWeaponOn(otherPosId);
                    if (otherIi != null) {
                        this.hero.dropAndUpdateItem(otherIi);
                    }
                    this.hero.inventory.add(newIi.get_pairedItem());
                    newIi.get_pairedItem().posID = otherPosId;
                }
            }
        } else {
            return null;
        }
        return newIi;
    
        };
            var inventoryNbWeapons: Int = this.hero.inventory.nbWeapons;
            for (i1 in 0...inventoryNbWeapons) {
                hero2 = this.hero;
                equippedWeaponOn = this.hero.inventory.getEquippedWeaponOn(i1);
                newIi = refreshWeapon(i1, equippedWeaponOn);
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
                        newIi._itemData = dataItem.byId.get(var47);
                    }
                    var1015 = (cast newIi._itemData);
                    var152 = (var1015.group == 4 || var1015.group == 5 || var1015.group == 6) && (newIi.hasTag("DualWeaponBase") || newIi.hasTag("DualWeaponOffhand"));
                } else {
                    var152 = false;
                }
                if (var152) {
                    break;
                }
            }
            var inventoryNbActives: Int = this.hero.inventory.nbActives;
            for (i1 in 0...inventoryNbActives) {
                hero3 = this.hero;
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
                this.hero.dropAndUpdateItem(mainTier);
                this.hero.inventory.add(newIi);
                newIi.posID = lg;
            }
        }
        return;
    };
            var inventoryNbWeapons2: Int = this.hero.inventory.nbWeapons;
            for (i2 in 0...inventoryNbWeapons2) {
                hero4 = this.hero;
                refreshWeapon1(i2, this.hero.inventory.getEquippedWeaponOn(i2));
            }
            var inventoryNbActives2: Int = this.hero.inventory.nbActives;
            for (i2 in 0...inventoryNbActives2) {
                hero5 = this.hero;
                refreshWeapon1(i2, this.hero.inventory.getActiveOn(i2));
            }
            this.hero.onEquipedItemsChange(true, true);
        }
        if (this.hero != null && !this.hero.awake) {
            var var1062: String = "PrisonStart";
            if (lInfos.id == "PrisonStart" && this.data.cgData != null && this.data.cgData.hasCustomStartEquipment()) {
                refreshWeapon2 = function(posId: Int, ii: tool.InventItem, newIi: tool.InventItem) {
        if (newIi != null) {
            if (ii != null) {
                this.hero.inventory.remove(ii);
            }
            this.hero.inventory.add(newIi);
            newIi.posID = posId;
        }
    };
                dualWeaponChosen = false;
                if (this.data.cgData.forcedLeftWeapon != null) {
                    leftItem = lootGen.customStartEquipment(this.data.cgData.forcedLeftWeapon.id, this.data.cgData.forcedLeftWeapon.forgeLevel, null);
                    refreshWeapon2(0, this.hero.inventory.getEquippedWeaponOn(0), leftItem);
                    if (leftItem._itemData == null) {
                        dataItem2 = Data.item;
                        leftItemKind = leftItem.kind;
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
                    rightItem = lootGen.customStartEquipment(this.data.cgData.forcedRightWeapon.id, this.data.cgData.forcedRightWeapon.forgeLevel, null);
                    refreshWeapon2(1, this.hero.inventory.getEquippedWeaponOn(1), rightItem);
                }
                if (this.data.cgData.forcedRightSkill != null) {
                    rightSkill = lootGen.customStartEquipment(this.data.cgData.forcedRightSkill.id, this.data.cgData.forcedRightSkill.forgeLevel, null);
                    refreshWeapon2(0, this.hero.inventory.getActiveOn(0), rightSkill);
                }
                if (this.data.cgData.forcedLeftSkill != null) {
                    leftSkill = lootGen.customStartEquipment(this.data.cgData.forcedLeftSkill.id, this.data.cgData.forcedLeftSkill.forgeLevel, null);
                    refreshWeapon2(1, this.hero.inventory.getActiveOn(1), leftSkill);
                }
            }
        }
        if (!this.isScoring()) {
            var userStory5: tool.StoryManager = this.user.story;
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
            
            
            

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.curLevel.scroller.glitchAmount; }, function(_setV: Dynamic): Void { this.curLevel.scroller.glitchAmount = cast(_setV, Float); }, cast 0, 1.0, TType.TLoop, 1500.0);
        }
        if (this.hero != null) {
            if (this.hero.hasSkin(null, "KatanaZero")) {
                cd3 = this.cd;
                cd3._setCd(247463936, 0.65 * this.cd.baseFps, false, null);
                var1216 = this.cd._getCdObject(247463936);
                if (var1216 == null) {
                    throw 'cannot bind onComplete(${247463936}): cooldown ${247463936} isn\'t running';
                }
                var192 = function(): Tween {
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.curLevel.scroller.vhsHShift; }, function(_setV: Dynamic): Void { this.curLevel.scroller.vhsHShift = cast(_setV, Float); }, 0.8, 0.0, 350.0);
        return _tween;
    };
                var1230 = var192;
                var1216.cb = var1230;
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
                var var61: Array<{ var gates: Int; var level: String; }>;
                var61 = ([] : Array<{ var gates: Int; var level: String; }>);
                for (var15 in (cast levelTransition : Data.Level_nextLevels).level.nextLevels) {
                    var var19: Null<Int>;
                    var19 = 16;
                    var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    flagsProps2 = (cast var15 : Data.Level_nextLevels).level.flagsProps;
                    var var25: Bool;
                    if (var19 != null) {
                        var25 = flagsProps2.genFlags & 1 << cast(var19, Int) != 0;
                    } else {
                        if (null != null) {
                            var25 = flagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var25 = flagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var25 = flagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var25 = null == null || flagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    var var129: Bool;
                    if (!var25) {
                        var var31: Null<Int>;
                        var31 = 0;
                        var flagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                        flagsProps3 = (cast var15 : Data.Level_nextLevels).level.flagsProps;
                        var var33: Bool;
                        if (null != null) {
                            var33 = flagsProps3.genFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var33 = flagsProps3.lootFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var33 = flagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (var31 != null) {
                                        var33 = flagsProps3.metaFlags & 1 << cast(var31, Int) != 0;
                                    } else {
                                        var33 = null == null || flagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                                    }
                                }
                            }
                        }
                        var129 = !var33;
                    } else {
                        var129 = false;
                    }
                    if (var129) {
                        var61.push(var15);
                    }
                }
                for (l in var61) {
                    nextLevels.push(l.level);
                }
            }
        }
        if (nextLevels.length <= 1) {
            return;
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast nextLevels : Array<Dynamic>));
        var maxReached: Int = 0;
        var maxDelta: Float = 0.0;
        for (lvl in nextLevels) {
            var userUserStats: UserStats;
            userUserStats = this.user.userStats;
            var incentivizedBiomesStats2: haxe.Constraints.IMap<Dynamic, Dynamic>;
            incentivizedBiomesStats2 = userUserStats.incentivizedBiomesStats;
            var delta: Float;
            delta = Math.abs(cast(userUserStats.incentivizedBiomesStats.get(lvl), Float) - 0.5);
            if (maxDelta < delta) {
                maxDelta = delta;
            }
            if (maxReached < this.user.userStats.getReachedBiomeCount(lvl)) {
                maxReached = this.user.userStats.getReachedBiomeCount(lvl);
            }
        }
        if (maxReached > 10 && maxDelta > 0.15) {
            var dhElementsCount: Int = dh.elementsCount;
            for (var156 in 0...dhElementsCount) {
                if (!dh.all[var156].out) {
                    var var164: tool.DecisionHelper.DecisionElement;
                    var164 = dh.all[var156];
                    var164.score += 1.0 - cast(this.user.userStats.incentivizedBiomesStats.get(dh.all[var156].item), Float);
                }
            }
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            var dhElementsCount2: Int = dh.elementsCount;
            for (var187 in 0...dhElementsCount2) {
                if (!dh.all[var187].out) {
                    var var196: tool.DecisionHelper.DecisionElement;
                    var196 = dh.all[var187];
                    dh.all[var187].item;
                    var var210: Float;
                    var210 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var210;
                    var196.score += ((Std.int(var210) & 1073741823) : Int) % 10007 / 10007.0 * 0.1;
                }
            }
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
            var lInfosNextLevels: Array<Dynamic> = lInfos.nextLevels;
            for (var64 in 0...lInfosNextLevels.length) {
                var _nextLevel: { var gates: Int; var level: String; };
                var nextLevel: { var gates: Int; var level: String; };
                if ((var64 : UInt) >= (lInfosNextLevels.length : UInt)) {
                    _nextLevel = null;
                    nextLevel = _nextLevel;
                } else {
                    _nextLevel = lInfosNextLevels[var64];
                    nextLevel = _nextLevel;
                }
                var nextLevelData: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                nextLevelData = (cast ((cast _nextLevel : Data.Level_nextLevels).level));
                if (!this.areGatesUnlocked(_nextLevel)) {
                    continue;
                }
                if (nextLevelData.group == 1 && nextLevelData.nextLevels.length == 1) {
                    var nextLevelDataNextLevels: Array<Dynamic>;
                    nextLevelDataNextLevels = nextLevelData.nextLevels;
                    var levelAfterTransition: { var gates: Int; var level: String; };
                    if ((0 : UInt) >= (nextLevelDataNextLevels.length : UInt)) {
                        levelAfterTransition = null;
                        nextLevel = levelAfterTransition;
                    } else {
                        levelAfterTransition = nextLevelDataNextLevels[0];
                        nextLevel = levelAfterTransition;
                    }
                    if (levelAfterTransition == null) {
                        continue;
                    }
                    nextLevelData = (cast ((cast levelAfterTransition : Data.Level_nextLevels).level));
                }
                var var19: Null<Int>;
                var19 = 16;
                var nextLevelDataFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                nextLevelDataFlagsProps = nextLevelData.flagsProps;
                var var82: Bool;
                if (var19 != null) {
                    var82 = nextLevelDataFlagsProps.genFlags & 1 << cast(var19, Int) != 0;
                } else {
                    if (null != null) {
                        var82 = nextLevelDataFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var82 = nextLevelDataFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var82 = nextLevelDataFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var82 = null == null || nextLevelDataFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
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
            var e: tool.Cooldown.TwitchVote = null;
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
            if (!this.twitchServerSocket.connected && !this.twitchServerSocket.connecting) {
                this.twitchServerSocket.reconnect();
            } else {
                this.twitchServerSocket.update();
            }
        }
        if (this.isScoring()) {
            this.scoring.update();
        }
        if (this.recentSlowMos > 0 && !this.cd.fastCheck.exists(88080384)) {
            this.recentSlowMos--;
            var cd2: Cooldown = this.cd;
            cd2._setCd(88080384, 0.7 * this.cd.baseFps, false, null);
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var var30: tool.Controller.ControllerAccess;
        var var33: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var var136: Bool;
            if (controller2.parent.mode & tool.Controller.ENABLE_KEY == 0) {
                var136 = false;
            } else {
                var136 = hxd.Key.isDown(17);
            }
            if (!var136) {
                var30 = this.controller;
                var33 = var30.manualLock;
                if (!var33 && !var30.parent.isLocked && (var30.parent.exclusiveId == null || var30.parent.exclusiveId == var30.id) && !(Sys.time() < var30.parent.suspendTimer)) {
                    if (var30.parent.mode & tool.Controller.ENABLE_KEY == 0) {
                        var33 = false;
                    } else {
                        var33 = hxd.Key.isPressed(112);
                    }
                } else {
                    var33 = false;
                }
            } else {
                var33 = false;
            }
        } else {
            var30 = this.controller;
            var33 = var30.manualLock;
            if (!var33 && !var30.parent.isLocked && (var30.parent.exclusiveId == null || var30.parent.exclusiveId == var30.id) && !(Sys.time() < var30.parent.suspendTimer)) {
                if (var30.parent.mode & tool.Controller.ENABLE_KEY == 0) {
                    var33 = false;
                } else {
                    var33 = hxd.Key.isPressed(112);
                }
            } else {
                var33 = false;
            }
        }
        if (var33) {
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
        var33 = controller4.manualLock;
        if (!var33 && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            if (controller4.parent.mode & tool.Controller.ENABLE_KEY == 0) {
                var33 = false;
            } else {
                var33 = hxd.Key.isPressed(114);
            }
            if (var33) {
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
                    var var240: Bool;
                    var240 = var229 || var40.forCinematic || var40._level.game.hasCinematic() || var40.cd.fastCheck.exists(255852544) || var40.cd.fastCheck.exists(801112064);
                    var242 = !var240;
                } else {
                    var242 = false;
                }
            } else {
                var242 = true;
            }
        } else {
            var242 = false;
        }
        var var312: Bool;
        if (var242) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var41: Bool = controller5.manualLock;
            if (!var41 && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                var parent2: tool.Controller;
                parent2 = controller5.parent;
                var41 = parent2.padIsPressed(parent2.get_bindings().padA[8]);
                if (!var41) {
                    var41 = parent2.padIsPressed(parent2.get_bindings().padB[8]);
                    if (!var41) {
                        var41 = parent2.padIsPressed(parent2.get_bindings().padC[8]);
                        if (!var41) {
                            var var277: Int;
                            var277 = parent2.get_bindings().primary[8];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var277 >= 0) {
                                var41 = hxd.Key.isPressed(var277);
                            } else {
                                var41 = false;
                            }
                            var var298: Bool;
                            if (!var41) {
                                var var289: Int;
                                var289 = parent2.get_bindings().secondary[8];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var289 >= 0) {
                                    var298 = hxd.Key.isPressed(var289);
                                } else {
                                    var298 = false;
                                }
                            } else {
                                var298 = true;
                            }
                            if (!var298) {
                                var var302: Int;
                                var302 = parent2.get_bindings().third[8];
                                var var50: Bool;
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var302 >= 0) {
                                    var50 = hxd.Key.isPressed(var302);
                                } else {
                                    var50 = false;
                                }
                                var312 = var50;
                            } else {
                                var312 = true;
                            }
                        } else {
                            var312 = true;
                        }
                    } else {
                        var312 = true;
                    }
                } else {
                    var312 = true;
                }
            } else {
                var312 = false;
            }
        } else {
            var312 = false;
        }
        if (var312) {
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
                    var var352: Bool;
                    var352 = var340 || var322.forCinematic || var322._level.game.hasCinematic() || var322.cd.fastCheck.exists(255852544) || var322.cd.fastCheck.exists(801112064);
                    var354 = !var352;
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
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller7.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[9]) && !parent3.padIsPressed(parent3.get_bindings().padB[9]) && !parent3.padIsPressed(parent3.get_bindings().padC[9])) {
                    var var399: Int;
                    var399 = parent3.get_bindings().primary[9];
                    var var409: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var399 >= 0) {
                        var409 = hxd.Key.isPressed(var399);
                    } else {
                        var409 = false;
                    }
                    var var423: Bool;
                    if (!var409) {
                        var var413: Int;
                        var413 = parent3.get_bindings().secondary[9];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var413 >= 0) {
                            var423 = hxd.Key.isPressed(var413);
                        } else {
                            var423 = false;
                        }
                    } else {
                        var423 = true;
                    }
                    if (!var423) {
                        var var427: Int;
                        var427 = parent3.get_bindings().third[9];
                        var var56: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var427 >= 0) {
                            var56 = hxd.Key.isPressed(var427);
                        } else {
                            var56 = false;
                        }
                        var437 = var56;
                    } else {
                        var437 = true;
                    }
                } else {
                    var437 = true;
                }
            } else {
                var437 = false;
            }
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
            var var68: Float;
            var68 = Math.cos(this.ftime * 0.08 + 6.28 * i / this.outlines.length);
            var ta: Float;
            ta = outlineColorW * (0.5 + 0.5 * var68);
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
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var28.x = -Std.int(e.pivot.coordX + realX2);
                    var28.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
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
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var28.x = -Std.int(e.pivot.coordX);
                    var28.y = -Std.int(e.pivot.coordY);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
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
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var193.x = -Std.int(e.pivot.coordX + realX3);
                    var193.y = -Std.int(e.pivot.coordY + realY3);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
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
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var193.x = -Std.int(e.pivot.coordX);
                    var193.y = -Std.int(e.pivot.coordY);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var193.x = -Std.int(rawTileWidth2 * e.pivot.centerFactorX);
                        var193.y = -Std.int(rawTileHeight2 * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = var193.x;
            e.rawTile.dy = var193.y;
            var sy: Float;
            sy = (eScaleY > 0.0 ? 1 : (eScaleY < 0.0 ? -1 : 0)) * var173 / e.rawTile.height;
            var var271: Float;
            var271 = Math.cos(this.ftime * 0.021);
            e.posChanged = true;
            e.scaleX = sx * (1.03 + 0.03 * var271);
            var var281: Float;
            var281 = Math.cos(this.ftime * 0.03);
            e.posChanged = true;
            e.scaleY = sy * (1.03 + 0.03 * var281);
            i++;
        }
        var var327: Bool;
        if (this.curLevel != null) {
            var curLevelMap: LevelMap = this.curLevel.map;
            var var44: Null<Int> = 3;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = curLevelMap.infos.flagsProps;
            var var49: Bool;
            if (null != null) {
                var49 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var49 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var44 != null) {
                        var49 = infosFlagsProps.gameplayFlags & 1 << cast(var44, Int) != 0;
                    } else {
                        if (null != null) {
                            var49 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var49 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var327 = var49 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && curLevelMap.infos.group != 3 && curLevelMap.infos.group != 1;
        } else {
            var327 = false;
        }
        if (var327) {
            i = 0;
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
                var var376: Float = (var374 < var367 ? var367 : var374);
                var var386: Float;
                var386 = 1.3 * var376 / e1.tile.width + (1.0 - r) * 0.5;
                var var392: Float;
                var392 = Math.cos(this.ftime * 0.021);
                e1.posChanged = true;
                e1.scaleX = var386 * (1.03 + 0.03 * var392);
                var var402: Float;
                var402 = Math.cos(this.ftime * 0.03);
                e1.posChanged = true;
                e1.scaleY = var386 * (1.03 + 0.03 * var402);
                e1.posChanged = true;
                var var420: Float;
                var420 = e1.rotation + (i + 1) * 0.0002 * (i % 2 == 0 ? -1 : 1);
                e1.rotation = var420;
                var var424: Float;
                var424 = (r - 0.5) * 2.0;
                e1.alpha = ((r - 0.5) * 2.0 < 0.0 ? 0.0 : (var424 > 1.0 ? 1.0 : var424));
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
            var var452: Float = (hero4.spr != null ? hero4.spr.x : (hero4.cx + hero4.xr) * 24.0);
            listenerPosition.x = var452 / 24.0;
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
        i = 0;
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
            var var496: Int = this._pauseAfterFrames - 1;
            this._pauseAfterFrames = var496;
            if (var496 == 0) {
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
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var12: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = dmgTracking2.keys();
            while (keys2.hasNext()) {
                var12.push(keys2.next());
            }
            var var51: Int = var12.length + 1;
            if (var51 >= 0 && var51 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var51;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var51);
                @:privateAccess out5.pos += 4;
            }
            for (var84 in var12) {
                if (var84 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var84, null);
                    var length2: Int;
                    length2 = ofString2.length;
                    var var97: Int;
                    var97 = ofString2.length + 1;
                    if (var97 >= 0 && var97 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var97;
                    } else {
                        var out8: haxe.io.BytesBuffer;
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        var b7: hl.Bytes;
                        b7 = (@:privateAccess out8.b);
                        var pos7: Int;
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        var pos8: Int;
                        pos8 = (@:privateAccess out9.pos);
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        var b8: hl.Bytes;
                        b8 = (@:privateAccess out9.b);
                        var pos9: Int;
                        pos9 = (@:privateAccess out9.pos);
                        b8.setI32((@:privateAccess out9.pos), var97);
                        var pos10: Int;
                        pos10 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var get2: Dynamic;
                get2 = dmgTracking2.get(var84);
                var var25: Float;
                var25 = cast(get2, Float);
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                var pos11: Int;
                pos11 = (@:privateAccess out10.pos);
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                var pos12: Int;
                pos12 = (@:privateAccess out10.pos);
                if ((@:privateAccess out10.pos) & 3 == 0) {
                    (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), var25);
                } else {
                    var bytesAlignBuffer: hl.Bytes;
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    var var146: Single;
                    var146 = var25;
                    bytesAlignBuffer.setF32(0, var146);
                    ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                var pos13: Int;
                pos13 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos += 4;
            }
        }
        __ctx.addKnownRef(this.hero);
        __ctx.addKnownRef(this.curLevel);
        var subLevels2: Array<pr.Level> = cast this.subLevels;
        if (subLevels2 == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos14: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos14 + 1;
            b9[pos14] = 0;
        } else {
            var var169: Int = subLevels2.length + 1;
            if (var169 >= 0 && var169 < 128) {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b10: hl.Bytes;
                b10 = (@:privateAccess out12.b);
                var pos15: Int;
                pos15 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos15 + 1;
                b10[pos15] = var169;
            } else {
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                var b11: hl.Bytes;
                b11 = (@:privateAccess out13.b);
                var pos16: Int;
                pos16 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos16 + 1;
                b11[pos16] = 128;
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var169);
                @:privateAccess out14.pos += 4;
            }
            for (var203 in subLevels2) {
                __ctx.addKnownRef(var203);
            }
        }
        var v: { var bossRune: Int; var endKind: String; var forge: Array<Float>; var hasMods: Bool; var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>; var isCustom: Bool; var meta: Array<DynElem>; var runNum: Int; } = this.serverStats;
        if (v == null) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out15.b);
            var pos17: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos17 + 1;
            b12[pos17] = 0;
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
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out16.b);
                var pos18: Int;
                pos18 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos18 + 1;
                b13[pos18] = var228;
            } else {
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                var b14: hl.Bytes;
                b14 = (@:privateAccess out17.b);
                var pos19: Int;
                pos19 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos19 + 1;
                b14[pos19] = 128;
                var out18: haxe.io.BytesBuffer;
                out18 = __ctx.out;
                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var228);
                @:privateAccess out18.pos += 4;
            }
            var vBossRune: Int = v.bossRune;
            if (vBossRune >= 0 && vBossRune < 128) {
                var out19: haxe.io.BytesBuffer;
                out19 = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                var b15: hl.Bytes;
                b15 = (@:privateAccess out19.b);
                var pos20: Int;
                pos20 = (@:privateAccess out19.pos);
                @:privateAccess out19.pos = pos20 + 1;
                b15[pos20] = vBossRune;
            } else {
                var out20: haxe.io.BytesBuffer;
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                var b16: hl.Bytes;
                b16 = (@:privateAccess out20.b);
                var pos21: Int;
                pos21 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos21 + 1;
                b16[pos21] = 128;
                var out21: haxe.io.BytesBuffer;
                out21 = __ctx.out;
                if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                    (@:privateAccess out21.__expand(0));
                }
                (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), vBossRune);
                @:privateAccess out21.pos += 4;
            }
            if (fbits & 1 != 0) {
                var vEndKind: String;
                vEndKind = v.endKind;
                if (vEndKind == null) {
                    var out22: haxe.io.BytesBuffer;
                    out22 = __ctx.out;
                    if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                        (@:privateAccess out22.__expand(0));
                    }
                    var b17: hl.Bytes;
                    b17 = (@:privateAccess out22.b);
                    var pos22: Int;
                    pos22 = (@:privateAccess out22.pos);
                    @:privateAccess out22.pos = pos22 + 1;
                    b17[pos22] = 0;
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(vEndKind, null);
                    var var307: Int;
                    var307 = ofString3.length + 1;
                    if (var307 >= 0 && var307 < 128) {
                        var out23: haxe.io.BytesBuffer;
                        out23 = __ctx.out;
                        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                            (@:privateAccess out23.__expand(0));
                        }
                        var b18: hl.Bytes;
                        b18 = (@:privateAccess out23.b);
                        var pos23: Int;
                        pos23 = (@:privateAccess out23.pos);
                        @:privateAccess out23.pos = pos23 + 1;
                        b18[pos23] = var307;
                    } else {
                        var out24: haxe.io.BytesBuffer;
                        out24 = __ctx.out;
                        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                            (@:privateAccess out24.__expand(0));
                        }
                        var b19: hl.Bytes;
                        b19 = (@:privateAccess out24.b);
                        var pos24: Int;
                        pos24 = (@:privateAccess out24.pos);
                        @:privateAccess out24.pos = pos24 + 1;
                        b19[pos24] = 128;
                        var out25: haxe.io.BytesBuffer;
                        out25 = __ctx.out;
                        if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                            (@:privateAccess out25.__expand(0));
                        }
                        (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), var307);
                        @:privateAccess out25.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 2 != 0) {
                var vForge: Array<Float>;
                vForge = v.forge;
                if (vForge == null) {
                    var out26: haxe.io.BytesBuffer;
                    out26 = __ctx.out;
                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                        (@:privateAccess out26.__expand(0));
                    }
                    var b20: hl.Bytes;
                    b20 = (@:privateAccess out26.b);
                    var pos25: Int;
                    pos25 = (@:privateAccess out26.pos);
                    @:privateAccess out26.pos = pos25 + 1;
                    b20[pos25] = 0;
                } else {
                    var var357: Int;
                    var357 = vForge.length + 1;
                    if (var357 >= 0 && var357 < 128) {
                        var out27: haxe.io.BytesBuffer;
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        var b21: hl.Bytes;
                        b21 = (@:privateAccess out27.b);
                        var pos26: Int;
                        pos26 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos26 + 1;
                        b21[pos26] = var357;
                    } else {
                        var out28: haxe.io.BytesBuffer;
                        out28 = __ctx.out;
                        if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                            (@:privateAccess out28.__expand(0));
                        }
                        var b22: hl.Bytes;
                        b22 = (@:privateAccess out28.b);
                        var pos27: Int;
                        pos27 = (@:privateAccess out28.pos);
                        @:privateAccess out28.pos = pos27 + 1;
                        b22[pos27] = 128;
                        var out29: haxe.io.BytesBuffer;
                        out29 = __ctx.out;
                        if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                            (@:privateAccess out29.__expand(0));
                        }
                        (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), var357);
                        @:privateAccess out29.pos += 4;
                    }
                    for (var391 in vForge) {
                        var out30: haxe.io.BytesBuffer;
                        out30 = __ctx.out;
                        var pos28: Int;
                        pos28 = (@:privateAccess out30.pos);
                        if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                            (@:privateAccess out30.__expand(0));
                        }
                        var pos29: Int;
                        pos29 = (@:privateAccess out30.pos);
                        if ((@:privateAccess out30.pos) & 3 == 0) {
                            (@:privateAccess out30.b).setF32((@:privateAccess out30.pos), var391);
                        } else {
                            var bytesAlignBuffer2: hl.Bytes;
                            bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                            var var411: Single;
                            var411 = var391;
                            bytesAlignBuffer2.setF32(0, var411);
                            ((@:privateAccess out30.b)).blit((@:privateAccess out30.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                        }
                        var pos30: Int;
                        pos30 = (@:privateAccess out30.pos);
                        @:privateAccess out30.pos += 4;
                    }
                }
            }
            var var422: Int = (v.hasMods ? 1 : 0);
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out31.b);
            var pos31: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos31 + 1;
            b23[pos31] = var422;
            if (fbits & 4 != 0) {
                var vHistory: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>;
                vHistory = cast v.history;
                if (vHistory == null) {
                    var out32: haxe.io.BytesBuffer;
                    out32 = __ctx.out;
                    if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                        (@:privateAccess out32.__expand(0));
                    }
                    var b24: hl.Bytes;
                    b24 = (@:privateAccess out32.b);
                    var pos32: Int;
                    pos32 = (@:privateAccess out32.pos);
                    @:privateAccess out32.pos = pos32 + 1;
                    b24[pos32] = 0;
                } else {
                    var var446: Int;
                    var446 = vHistory.length + 1;
                    if (var446 >= 0 && var446 < 128) {
                        var out33: haxe.io.BytesBuffer;
                        out33 = __ctx.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        var b25: hl.Bytes;
                        b25 = (@:privateAccess out33.b);
                        var pos33: Int;
                        pos33 = (@:privateAccess out33.pos);
                        @:privateAccess out33.pos = pos33 + 1;
                        b25[pos33] = var446;
                    } else {
                        var out34: haxe.io.BytesBuffer;
                        out34 = __ctx.out;
                        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                            (@:privateAccess out34.__expand(0));
                        }
                        var b26: hl.Bytes;
                        b26 = (@:privateAccess out34.b);
                        var pos34: Int;
                        pos34 = (@:privateAccess out34.pos);
                        @:privateAccess out34.pos = pos34 + 1;
                        b26[pos34] = 128;
                        var out35: haxe.io.BytesBuffer;
                        out35 = __ctx.out;
                        if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                            (@:privateAccess out35.__expand(0));
                        }
                        (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), var446);
                        @:privateAccess out35.pos += 4;
                    }
                    for (var32 in vHistory) {
                        if (var32 == null) {
                            var out36: haxe.io.BytesBuffer;
                            out36 = __ctx.out;
                            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                                (@:privateAccess out36.__expand(0));
                            }
                            var b27: hl.Bytes;
                            b27 = (@:privateAccess out36.b);
                            var pos35: Int;
                            pos35 = (@:privateAccess out36.pos);
                            @:privateAccess out36.pos = pos35 + 1;
                            b27[pos35] = 0;
                        } else {
                            var var491: Int;
                            var491 = 0;
                            if (var32.level != null) {
                                var491 = var491 | 1;
                            }
                            var var496: Int;
                            var496 = var491 + 1;
                            if (var491 + 1 >= 0 && var491 + 1 < 128) {
                                var out37: haxe.io.BytesBuffer;
                                out37 = __ctx.out;
                                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                    (@:privateAccess out37.__expand(0));
                                }
                                var b28: hl.Bytes;
                                b28 = (@:privateAccess out37.b);
                                var pos36: Int;
                                pos36 = (@:privateAccess out37.pos);
                                @:privateAccess out37.pos = pos36 + 1;
                                b28[pos36] = var496;
                            } else {
                                var out38: haxe.io.BytesBuffer;
                                out38 = __ctx.out;
                                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                    (@:privateAccess out38.__expand(0));
                                }
                                var b29: hl.Bytes;
                                b29 = (@:privateAccess out38.b);
                                var pos37: Int;
                                pos37 = (@:privateAccess out38.pos);
                                @:privateAccess out38.pos = pos37 + 1;
                                b29[pos37] = 128;
                                var out39: haxe.io.BytesBuffer;
                                out39 = __ctx.out;
                                var pos38: Int;
                                pos38 = (@:privateAccess out39.pos);
                                if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                                    (@:privateAccess out39.__expand(0));
                                }
                                var b30: hl.Bytes;
                                b30 = (@:privateAccess out39.b);
                                var pos39: Int;
                                pos39 = (@:privateAccess out39.pos);
                                b30.setI32((@:privateAccess out39.pos), var496);
                                var pos40: Int;
                                pos40 = (@:privateAccess out39.pos);
                                @:privateAccess out39.pos += 4;
                            }
                            var brut2: Int;
                            brut2 = var32.brut;
                            if (brut2 >= 0 && brut2 < 128) {
                                var out40: haxe.io.BytesBuffer;
                                out40 = __ctx.out;
                                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                                    (@:privateAccess out40.__expand(0));
                                }
                                var b31: hl.Bytes;
                                b31 = (@:privateAccess out40.b);
                                var pos41: Int;
                                pos41 = (@:privateAccess out40.pos);
                                @:privateAccess out40.pos = pos41 + 1;
                                b31[pos41] = brut2;
                            } else {
                                var out41: haxe.io.BytesBuffer;
                                out41 = __ctx.out;
                                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                                    (@:privateAccess out41.__expand(0));
                                }
                                var b32: hl.Bytes;
                                b32 = (@:privateAccess out41.b);
                                var pos42: Int;
                                pos42 = (@:privateAccess out41.pos);
                                @:privateAccess out41.pos = pos42 + 1;
                                b32[pos42] = 128;
                                var out42: haxe.io.BytesBuffer;
                                out42 = __ctx.out;
                                var pos43: Int;
                                pos43 = (@:privateAccess out42.pos);
                                if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                                    (@:privateAccess out42.__expand(0));
                                }
                                var b33: hl.Bytes;
                                b33 = (@:privateAccess out42.b);
                                var pos44: Int;
                                pos44 = (@:privateAccess out42.pos);
                                b33.setI32((@:privateAccess out42.pos), brut2);
                                var pos45: Int;
                                pos45 = (@:privateAccess out42.pos);
                                @:privateAccess out42.pos += 4;
                            }
                            var cellsEarned2: Int;
                            cellsEarned2 = var32.cellsEarned;
                            if (cellsEarned2 >= 0 && cellsEarned2 < 128) {
                                var out43: haxe.io.BytesBuffer;
                                out43 = __ctx.out;
                                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                                    (@:privateAccess out43.__expand(0));
                                }
                                var b34: hl.Bytes;
                                b34 = (@:privateAccess out43.b);
                                var pos46: Int;
                                pos46 = (@:privateAccess out43.pos);
                                @:privateAccess out43.pos = pos46 + 1;
                                b34[pos46] = cellsEarned2;
                            } else {
                                var out44: haxe.io.BytesBuffer;
                                out44 = __ctx.out;
                                if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                    (@:privateAccess out44.__expand(0));
                                }
                                var b35: hl.Bytes;
                                b35 = (@:privateAccess out44.b);
                                var pos47: Int;
                                pos47 = (@:privateAccess out44.pos);
                                @:privateAccess out44.pos = pos47 + 1;
                                b35[pos47] = 128;
                                var out45: haxe.io.BytesBuffer;
                                out45 = __ctx.out;
                                var pos48: Int;
                                pos48 = (@:privateAccess out45.pos);
                                if ((@:privateAccess out45.size) < (@:privateAccess out45.pos) + 4) {
                                    (@:privateAccess out45.__expand(0));
                                }
                                var b36: hl.Bytes;
                                b36 = (@:privateAccess out45.b);
                                var pos49: Int;
                                pos49 = (@:privateAccess out45.pos);
                                b36.setI32((@:privateAccess out45.pos), cellsEarned2);
                                var pos50: Int;
                                pos50 = (@:privateAccess out45.pos);
                                @:privateAccess out45.pos += 4;
                            }
                            if (var491 & 1 != 0) {
                                var level2: String;
                                level2 = var32.level;
                                if (level2 == null) {
                                    var out46: haxe.io.BytesBuffer;
                                    out46 = __ctx.out;
                                    if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                                        (@:privateAccess out46.__expand(0));
                                    }
                                    var b37: hl.Bytes;
                                    b37 = (@:privateAccess out46.b);
                                    var pos51: Int;
                                    pos51 = (@:privateAccess out46.pos);
                                    @:privateAccess out46.pos = pos51 + 1;
                                    b37[pos51] = 0;
                                } else {
                                    var ofString4: haxe.io.Bytes;
                                    ofString4 = haxe.io.Bytes.ofString(level2, null);
                                    var length3: Int;
                                    length3 = ofString4.length;
                                    var var604: Int;
                                    var604 = ofString4.length + 1;
                                    if (var604 >= 0 && var604 < 128) {
                                        var out47: haxe.io.BytesBuffer;
                                        out47 = __ctx.out;
                                        if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                                            (@:privateAccess out47.__expand(0));
                                        }
                                        var b38: hl.Bytes;
                                        b38 = (@:privateAccess out47.b);
                                        var pos52: Int;
                                        pos52 = (@:privateAccess out47.pos);
                                        @:privateAccess out47.pos = pos52 + 1;
                                        b38[pos52] = var604;
                                    } else {
                                        var out48: haxe.io.BytesBuffer;
                                        out48 = __ctx.out;
                                        if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                            (@:privateAccess out48.__expand(0));
                                        }
                                        var b39: hl.Bytes;
                                        b39 = (@:privateAccess out48.b);
                                        var pos53: Int;
                                        pos53 = (@:privateAccess out48.pos);
                                        @:privateAccess out48.pos = pos53 + 1;
                                        b39[pos53] = 128;
                                        var out49: haxe.io.BytesBuffer;
                                        out49 = __ctx.out;
                                        var pos54: Int;
                                        pos54 = (@:privateAccess out49.pos);
                                        if ((@:privateAccess out49.size) < (@:privateAccess out49.pos) + 4) {
                                            (@:privateAccess out49.__expand(0));
                                        }
                                        var b40: hl.Bytes;
                                        b40 = (@:privateAccess out49.b);
                                        var pos55: Int;
                                        pos55 = (@:privateAccess out49.pos);
                                        b40.setI32((@:privateAccess out49.pos), var604);
                                        var pos56: Int;
                                        pos56 = (@:privateAccess out49.pos);
                                        @:privateAccess out49.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                                }
                            }
                            var surv2: Int;
                            surv2 = var32.surv;
                            if (surv2 >= 0 && surv2 < 128) {
                                var out50: haxe.io.BytesBuffer;
                                out50 = __ctx.out;
                                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                    (@:privateAccess out50.__expand(0));
                                }
                                var b41: hl.Bytes;
                                b41 = (@:privateAccess out50.b);
                                var pos57: Int;
                                pos57 = (@:privateAccess out50.pos);
                                @:privateAccess out50.pos = pos57 + 1;
                                b41[pos57] = surv2;
                            } else {
                                var out51: haxe.io.BytesBuffer;
                                out51 = __ctx.out;
                                if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                    (@:privateAccess out51.__expand(0));
                                }
                                var b42: hl.Bytes;
                                b42 = (@:privateAccess out51.b);
                                var pos58: Int;
                                pos58 = (@:privateAccess out51.pos);
                                @:privateAccess out51.pos = pos58 + 1;
                                b42[pos58] = 128;
                                var out52: haxe.io.BytesBuffer;
                                out52 = __ctx.out;
                                var pos59: Int;
                                pos59 = (@:privateAccess out52.pos);
                                if ((@:privateAccess out52.size) < (@:privateAccess out52.pos) + 4) {
                                    (@:privateAccess out52.__expand(0));
                                }
                                var b43: hl.Bytes;
                                b43 = (@:privateAccess out52.b);
                                var pos60: Int;
                                pos60 = (@:privateAccess out52.pos);
                                b43.setI32((@:privateAccess out52.pos), surv2);
                                var pos61: Int;
                                pos61 = (@:privateAccess out52.pos);
                                @:privateAccess out52.pos += 4;
                            }
                            var tact2: Int;
                            tact2 = var32.tact;
                            if (tact2 >= 0 && tact2 < 128) {
                                var out53: haxe.io.BytesBuffer;
                                out53 = __ctx.out;
                                if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                    (@:privateAccess out53.__expand(0));
                                }
                                var b44: hl.Bytes;
                                b44 = (@:privateAccess out53.b);
                                var pos62: Int;
                                pos62 = (@:privateAccess out53.pos);
                                @:privateAccess out53.pos = pos62 + 1;
                                b44[pos62] = tact2;
                            } else {
                                var out54: haxe.io.BytesBuffer;
                                out54 = __ctx.out;
                                if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                    (@:privateAccess out54.__expand(0));
                                }
                                var b45: hl.Bytes;
                                b45 = (@:privateAccess out54.b);
                                var pos63: Int;
                                pos63 = (@:privateAccess out54.pos);
                                @:privateAccess out54.pos = pos63 + 1;
                                b45[pos63] = 128;
                                var out55: haxe.io.BytesBuffer;
                                out55 = __ctx.out;
                                var pos64: Int;
                                pos64 = (@:privateAccess out55.pos);
                                if ((@:privateAccess out55.size) < (@:privateAccess out55.pos) + 4) {
                                    (@:privateAccess out55.__expand(0));
                                }
                                var b46: hl.Bytes;
                                b46 = (@:privateAccess out55.b);
                                var pos65: Int;
                                pos65 = (@:privateAccess out55.pos);
                                b46.setI32((@:privateAccess out55.pos), tact2);
                                var pos66: Int;
                                pos66 = (@:privateAccess out55.pos);
                                @:privateAccess out55.pos += 4;
                            }
                            var time2: Int;
                            time2 = var32.time;
                            if (time2 >= 0 && time2 < 128) {
                                var out56: haxe.io.BytesBuffer;
                                out56 = __ctx.out;
                                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                    (@:privateAccess out56.__expand(0));
                                }
                                var b47: hl.Bytes;
                                b47 = (@:privateAccess out56.b);
                                var pos67: Int;
                                pos67 = (@:privateAccess out56.pos);
                                @:privateAccess out56.pos = pos67 + 1;
                                b47[pos67] = time2;
                            } else {
                                var out57: haxe.io.BytesBuffer;
                                out57 = __ctx.out;
                                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                    (@:privateAccess out57.__expand(0));
                                }
                                var b48: hl.Bytes;
                                b48 = (@:privateAccess out57.b);
                                var pos68: Int;
                                pos68 = (@:privateAccess out57.pos);
                                @:privateAccess out57.pos = pos68 + 1;
                                b48[pos68] = 128;
                                var out58: haxe.io.BytesBuffer;
                                out58 = __ctx.out;
                                var pos69: Int;
                                pos69 = (@:privateAccess out58.pos);
                                if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                                    (@:privateAccess out58.__expand(0));
                                }
                                var b49: hl.Bytes;
                                b49 = (@:privateAccess out58.b);
                                var pos70: Int;
                                pos70 = (@:privateAccess out58.pos);
                                b49.setI32((@:privateAccess out58.pos), time2);
                                var pos71: Int;
                                pos71 = (@:privateAccess out58.pos);
                                @:privateAccess out58.pos += 4;
                            }
                        }
                    }
                }
            }
            var var733: Int = (v.isCustom ? 1 : 0);
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                (@:privateAccess out59.__expand(0));
            }
            var b50: hl.Bytes = (@:privateAccess out59.b);
            var pos72: Int = (@:privateAccess out59.pos);
            @:privateAccess out59.pos = pos72 + 1;
            b50[pos72] = var733;
            if (fbits & 8 != 0) {
                var vMeta: Array<String>;
                vMeta = cast v.meta;
                if (vMeta == null) {
                    var out60: haxe.io.BytesBuffer;
                    out60 = __ctx.out;
                    if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                        (@:privateAccess out60.__expand(0));
                    }
                    var b51: hl.Bytes;
                    b51 = (@:privateAccess out60.b);
                    var pos73: Int;
                    pos73 = (@:privateAccess out60.pos);
                    @:privateAccess out60.pos = pos73 + 1;
                    b51[pos73] = 0;
                } else {
                    var var757: Int;
                    var757 = vMeta.length + 1;
                    if (var757 >= 0 && var757 < 128) {
                        var out61: haxe.io.BytesBuffer;
                        out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        var b52: hl.Bytes;
                        b52 = (@:privateAccess out61.b);
                        var pos74: Int;
                        pos74 = (@:privateAccess out61.pos);
                        @:privateAccess out61.pos = pos74 + 1;
                        b52[pos74] = var757;
                    } else {
                        var out62: haxe.io.BytesBuffer;
                        out62 = __ctx.out;
                        if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                            (@:privateAccess out62.__expand(0));
                        }
                        var b53: hl.Bytes;
                        b53 = (@:privateAccess out62.b);
                        var pos75: Int;
                        pos75 = (@:privateAccess out62.pos);
                        @:privateAccess out62.pos = pos75 + 1;
                        b53[pos75] = 128;
                        var out63: haxe.io.BytesBuffer;
                        out63 = __ctx.out;
                        if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                            (@:privateAccess out63.__expand(0));
                        }
                        (@:privateAccess out63.b).setI32((@:privateAccess out63.pos), var757);
                        @:privateAccess out63.pos += 4;
                    }
                    for (var791 in vMeta) {
                        if (var791 == null) {
                            var out64: haxe.io.BytesBuffer;
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            var b54: hl.Bytes;
                            b54 = (@:privateAccess out64.b);
                            var pos76: Int;
                            pos76 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos76 + 1;
                            b54[pos76] = 0;
                        } else {
                            var ofString5: haxe.io.Bytes;
                            ofString5 = haxe.io.Bytes.ofString(var791, null);
                            var length4: Int;
                            length4 = ofString5.length;
                            var var807: Int;
                            var807 = ofString5.length + 1;
                            if (var807 >= 0 && var807 < 128) {
                                var out65: haxe.io.BytesBuffer;
                                out65 = __ctx.out;
                                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                    (@:privateAccess out65.__expand(0));
                                }
                                var b55: hl.Bytes;
                                b55 = (@:privateAccess out65.b);
                                var pos77: Int;
                                pos77 = (@:privateAccess out65.pos);
                                @:privateAccess out65.pos = pos77 + 1;
                                b55[pos77] = var807;
                            } else {
                                var out66: haxe.io.BytesBuffer;
                                out66 = __ctx.out;
                                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                                    (@:privateAccess out66.__expand(0));
                                }
                                var b56: hl.Bytes;
                                b56 = (@:privateAccess out66.b);
                                var pos78: Int;
                                pos78 = (@:privateAccess out66.pos);
                                @:privateAccess out66.pos = pos78 + 1;
                                b56[pos78] = 128;
                                var out67: haxe.io.BytesBuffer;
                                out67 = __ctx.out;
                                var pos79: Int;
                                pos79 = (@:privateAccess out67.pos);
                                if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
                                    (@:privateAccess out67.__expand(0));
                                }
                                var b57: hl.Bytes;
                                b57 = (@:privateAccess out67.b);
                                var pos80: Int;
                                pos80 = (@:privateAccess out67.pos);
                                b57.setI32((@:privateAccess out67.pos), var807);
                                var pos81: Int;
                                pos81 = (@:privateAccess out67.pos);
                                @:privateAccess out67.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                        }
                    }
                }
            }
            var vRunNum: Int = v.runNum;
            if (vRunNum >= 0 && vRunNum < 128) {
                var out68: haxe.io.BytesBuffer;
                out68 = __ctx.out;
                if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                    (@:privateAccess out68.__expand(0));
                }
                var b58: hl.Bytes;
                b58 = (@:privateAccess out68.b);
                var pos82: Int;
                pos82 = (@:privateAccess out68.pos);
                @:privateAccess out68.pos = pos82 + 1;
                b58[pos82] = vRunNum;
            } else {
                var out69: haxe.io.BytesBuffer;
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                var b59: hl.Bytes;
                b59 = (@:privateAccess out69.b);
                var pos83: Int;
                pos83 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos83 + 1;
                b59[pos83] = 128;
                var out70: haxe.io.BytesBuffer;
                out70 = __ctx.out;
                if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                    (@:privateAccess out70.__expand(0));
                }
                (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), vRunNum);
                @:privateAccess out70.pos += 4;
            }
        }
        hxbit.enumSer.Macros.Level_GameplayMod.doSerialize(__ctx, this.nextTwitchGameplayMod);
        var gameplayMods2: Array<GameplayMod> = cast this.gameplayMods;
        if (gameplayMods2 == null) {
            var out71: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                (@:privateAccess out71.__expand(0));
            }
            var b60: hl.Bytes = (@:privateAccess out71.b);
            var pos84: Int = (@:privateAccess out71.pos);
            @:privateAccess out71.pos = pos84 + 1;
            b60[pos84] = 0;
        } else {
            var var885: Int = gameplayMods2.length + 1;
            if (var885 >= 0 && var885 < 128) {
                var out72: haxe.io.BytesBuffer;
                out72 = __ctx.out;
                if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                    (@:privateAccess out72.__expand(0));
                }
                var b61: hl.Bytes;
                b61 = (@:privateAccess out72.b);
                var pos85: Int;
                pos85 = (@:privateAccess out72.pos);
                @:privateAccess out72.pos = pos85 + 1;
                b61[pos85] = var885;
            } else {
                var out73: haxe.io.BytesBuffer;
                out73 = __ctx.out;
                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                    (@:privateAccess out73.__expand(0));
                }
                var b62: hl.Bytes;
                b62 = (@:privateAccess out73.b);
                var pos86: Int;
                pos86 = (@:privateAccess out73.pos);
                @:privateAccess out73.pos = pos86 + 1;
                b62[pos86] = 128;
                var out74: haxe.io.BytesBuffer;
                out74 = __ctx.out;
                if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                    (@:privateAccess out74.__expand(0));
                }
                (@:privateAccess out74.b).setI32((@:privateAccess out74.pos), var885);
                @:privateAccess out74.pos += 4;
            }
            for (var919 in gameplayMods2) {
                hxbit.enumSer.Macros.Level_GameplayMod.doSerialize(__ctx, var919);
            }
        }
        var endGameLoots2: Array<LootType> = cast this.endGameLoots;
        if (endGameLoots2 == null) {
            var out75: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                (@:privateAccess out75.__expand(0));
            }
            var b63: hl.Bytes = (@:privateAccess out75.b);
            var pos87: Int = (@:privateAccess out75.pos);
            @:privateAccess out75.pos = pos87 + 1;
            b63[pos87] = 0;
        } else {
            var var934: Int = endGameLoots2.length + 1;
            if (var934 >= 0 && var934 < 128) {
                var out76: haxe.io.BytesBuffer;
                out76 = __ctx.out;
                if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                    (@:privateAccess out76.__expand(0));
                }
                var b64: hl.Bytes;
                b64 = (@:privateAccess out76.b);
                var pos88: Int;
                pos88 = (@:privateAccess out76.pos);
                @:privateAccess out76.pos = pos88 + 1;
                b64[pos88] = var934;
            } else {
                var out77: haxe.io.BytesBuffer;
                out77 = __ctx.out;
                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                    (@:privateAccess out77.__expand(0));
                }
                var b65: hl.Bytes;
                b65 = (@:privateAccess out77.b);
                var pos89: Int;
                pos89 = (@:privateAccess out77.pos);
                @:privateAccess out77.pos = pos89 + 1;
                b65[pos89] = 128;
                var out78: haxe.io.BytesBuffer;
                out78 = __ctx.out;
                if ((@:privateAccess out78.size) < (@:privateAccess out78.pos) + 4) {
                    (@:privateAccess out78.__expand(0));
                }
                (@:privateAccess out78.b).setI32((@:privateAccess out78.pos), var934);
                @:privateAccess out78.pos += 4;
            }
            for (var36 in endGameLoots2) {
                hxbit.enumSer.Macros.LootType.doSerialize(__ctx, var36);
            }
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast this.twitchVotes;
        if (twitchVotes2 == null) {
            var out79: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                (@:privateAccess out79.__expand(0));
            }
            var b66: hl.Bytes = (@:privateAccess out79.b);
            var pos90: Int = (@:privateAccess out79.pos);
            @:privateAccess out79.pos = pos90 + 1;
            b66[pos90] = 0;
        } else {
            var var982: Int = twitchVotes2.length + 1;
            if (var982 >= 0 && var982 < 128) {
                var out80: haxe.io.BytesBuffer;
                out80 = __ctx.out;
                if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                    (@:privateAccess out80.__expand(0));
                }
                var b67: hl.Bytes;
                b67 = (@:privateAccess out80.b);
                var pos91: Int;
                pos91 = (@:privateAccess out80.pos);
                @:privateAccess out80.pos = pos91 + 1;
                b67[pos91] = var982;
            } else {
                var out81: haxe.io.BytesBuffer;
                out81 = __ctx.out;
                if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                    (@:privateAccess out81.__expand(0));
                }
                var b68: hl.Bytes;
                b68 = (@:privateAccess out81.b);
                var pos92: Int;
                pos92 = (@:privateAccess out81.pos);
                @:privateAccess out81.pos = pos92 + 1;
                b68[pos92] = 128;
                var out82: haxe.io.BytesBuffer;
                out82 = __ctx.out;
                if ((@:privateAccess out82.size) < (@:privateAccess out82.pos) + 4) {
                    (@:privateAccess out82.__expand(0));
                }
                (@:privateAccess out82.b).setI32((@:privateAccess out82.pos), var982);
                @:privateAccess out82.pos += 4;
            }
            for (var37 in twitchVotes2) {
                __ctx.addKnownRef(var37);
            }
        }
        var twitchParallelSubscribers2: Int = this.twitchParallelSubscribers;
        if (twitchParallelSubscribers2 >= 0 && twitchParallelSubscribers2 < 128) {
            var out83: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                (@:privateAccess out83.__expand(0));
            }
            var b69: hl.Bytes = (@:privateAccess out83.b);
            var pos93: Int = (@:privateAccess out83.pos);
            @:privateAccess out83.pos = pos93 + 1;
            b69[pos93] = twitchParallelSubscribers2;
        } else {
            var out84: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                (@:privateAccess out84.__expand(0));
            }
            var b70: hl.Bytes = (@:privateAccess out84.b);
            var pos94: Int = (@:privateAccess out84.pos);
            @:privateAccess out84.pos = pos94 + 1;
            b70[pos94] = 128;
            var out85: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out85.size) < (@:privateAccess out85.pos) + 4) {
                (@:privateAccess out85.__expand(0));
            }
            (@:privateAccess out85.b).setI32((@:privateAccess out85.pos), twitchParallelSubscribers2);
            @:privateAccess out85.pos += 4;
        }
        var bonusQuarterScrollLevels2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.bonusQuarterScrollLevels;
        if (bonusQuarterScrollLevels2 == null) {
            var out86: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                (@:privateAccess out86.__expand(0));
            }
            var b71: hl.Bytes = (@:privateAccess out86.b);
            var pos95: Int = (@:privateAccess out86.pos);
            @:privateAccess out86.pos = pos95 + 1;
            b71[pos95] = 0;
        } else {
            var var1062: Array<String> = ([] : Array<String>);
            var keys3: { function hasNext(): Bool; function next(): String; } = bonusQuarterScrollLevels2.keys();
            while (keys3.hasNext()) {
                var1062.push(keys3.next());
            }
            var var1070: Int = var1062.length + 1;
            if (var1070 >= 0 && var1070 < 128) {
                var out87: haxe.io.BytesBuffer;
                out87 = __ctx.out;
                if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                    (@:privateAccess out87.__expand(0));
                }
                var b72: hl.Bytes;
                b72 = (@:privateAccess out87.b);
                var pos96: Int;
                pos96 = (@:privateAccess out87.pos);
                @:privateAccess out87.pos = pos96 + 1;
                b72[pos96] = var1070;
            } else {
                var out88: haxe.io.BytesBuffer;
                out88 = __ctx.out;
                if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                    (@:privateAccess out88.__expand(0));
                }
                var b73: hl.Bytes;
                b73 = (@:privateAccess out88.b);
                var pos97: Int;
                pos97 = (@:privateAccess out88.pos);
                @:privateAccess out88.pos = pos97 + 1;
                b73[pos97] = 128;
                var out89: haxe.io.BytesBuffer;
                out89 = __ctx.out;
                if ((@:privateAccess out89.size) < (@:privateAccess out89.pos) + 4) {
                    (@:privateAccess out89.__expand(0));
                }
                (@:privateAccess out89.b).setI32((@:privateAccess out89.pos), var1070);
                @:privateAccess out89.pos += 4;
            }
            for (var1104 in var1062) {
                if (var1104 == null) {
                    var out90: haxe.io.BytesBuffer;
                    out90 = __ctx.out;
                    if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                        (@:privateAccess out90.__expand(0));
                    }
                    var b74: hl.Bytes;
                    b74 = (@:privateAccess out90.b);
                    var pos98: Int;
                    pos98 = (@:privateAccess out90.pos);
                    @:privateAccess out90.pos = pos98 + 1;
                    b74[pos98] = 0;
                } else {
                    var ofString6: haxe.io.Bytes;
                    ofString6 = haxe.io.Bytes.ofString(var1104, null);
                    var length5: Int;
                    length5 = ofString6.length;
                    var var1120: Int;
                    var1120 = ofString6.length + 1;
                    if (var1120 >= 0 && var1120 < 128) {
                        var out91: haxe.io.BytesBuffer;
                        out91 = __ctx.out;
                        if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                            (@:privateAccess out91.__expand(0));
                        }
                        var b75: hl.Bytes;
                        b75 = (@:privateAccess out91.b);
                        var pos99: Int;
                        pos99 = (@:privateAccess out91.pos);
                        @:privateAccess out91.pos = pos99 + 1;
                        b75[pos99] = var1120;
                    } else {
                        var out92: haxe.io.BytesBuffer;
                        out92 = __ctx.out;
                        if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                            (@:privateAccess out92.__expand(0));
                        }
                        var b76: hl.Bytes;
                        b76 = (@:privateAccess out92.b);
                        var pos100: Int;
                        pos100 = (@:privateAccess out92.pos);
                        @:privateAccess out92.pos = pos100 + 1;
                        b76[pos100] = 128;
                        var out93: haxe.io.BytesBuffer;
                        out93 = __ctx.out;
                        var pos101: Int;
                        pos101 = (@:privateAccess out93.pos);
                        if ((@:privateAccess out93.size) < (@:privateAccess out93.pos) + 4) {
                            (@:privateAccess out93.__expand(0));
                        }
                        var b77: hl.Bytes;
                        b77 = (@:privateAccess out93.b);
                        var pos102: Int;
                        pos102 = (@:privateAccess out93.pos);
                        b77.setI32((@:privateAccess out93.pos), var1120);
                        var pos103: Int;
                        pos103 = (@:privateAccess out93.pos);
                        @:privateAccess out93.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
                var get3: Dynamic;
                get3 = bonusQuarterScrollLevels2.get(var1104);
                var var1157: Int;
                var1157 = (cast(get3, Bool) ? 1 : 0);
                var out94: haxe.io.BytesBuffer;
                out94 = __ctx.out;
                if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                    (@:privateAccess out94.__expand(0));
                }
                var b78: hl.Bytes;
                b78 = (@:privateAccess out94.b);
                var pos104: Int;
                pos104 = (@:privateAccess out94.pos);
                @:privateAccess out94.pos = pos104 + 1;
                b78[pos104] = var1157;
            }
        }
        var shopTypeChance2: Int = this.shopTypeChance;
        if (shopTypeChance2 >= 0 && shopTypeChance2 < 128) {
            var out95: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                (@:privateAccess out95.__expand(0));
            }
            var b79: hl.Bytes = (@:privateAccess out95.b);
            var pos105: Int = (@:privateAccess out95.pos);
            @:privateAccess out95.pos = pos105 + 1;
            b79[pos105] = shopTypeChance2;
        } else {
            var out96: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                (@:privateAccess out96.__expand(0));
            }
            var b80: hl.Bytes = (@:privateAccess out96.b);
            var pos106: Int = (@:privateAccess out96.pos);
            @:privateAccess out96.pos = pos106 + 1;
            b80[pos106] = 128;
            var out97: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                (@:privateAccess out97.__expand(0));
            }
            (@:privateAccess out97.b).setI32((@:privateAccess out97.pos), shopTypeChance2);
            @:privateAccess out97.pos += 4;
        }
        var explorationBonusIncentiveLevel2: String = this.explorationBonusIncentiveLevel;
        if (explorationBonusIncentiveLevel2 == null) {
            var out98: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                (@:privateAccess out98.__expand(0));
            }
            var b81: hl.Bytes = (@:privateAccess out98.b);
            var pos107: Int = (@:privateAccess out98.pos);
            @:privateAccess out98.pos = pos107 + 1;
            b81[pos107] = 0;
        } else {
            var ofString7: haxe.io.Bytes = haxe.io.Bytes.ofString(explorationBonusIncentiveLevel2, null);
            var var1211: Int = ofString7.length + 1;
            if (var1211 >= 0 && var1211 < 128) {
                var out99: haxe.io.BytesBuffer;
                out99 = __ctx.out;
                if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                    (@:privateAccess out99.__expand(0));
                }
                var b82: hl.Bytes;
                b82 = (@:privateAccess out99.b);
                var pos108: Int;
                pos108 = (@:privateAccess out99.pos);
                @:privateAccess out99.pos = pos108 + 1;
                b82[pos108] = var1211;
            } else {
                var out100: haxe.io.BytesBuffer;
                out100 = __ctx.out;
                if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                    (@:privateAccess out100.__expand(0));
                }
                var b83: hl.Bytes;
                b83 = (@:privateAccess out100.b);
                var pos109: Int;
                pos109 = (@:privateAccess out100.pos);
                @:privateAccess out100.pos = pos109 + 1;
                b83[pos109] = 128;
                var out101: haxe.io.BytesBuffer;
                out101 = __ctx.out;
                if ((@:privateAccess out101.size) < (@:privateAccess out101.pos) + 4) {
                    (@:privateAccess out101.__expand(0));
                }
                (@:privateAccess out101.b).setI32((@:privateAccess out101.pos), var1211);
                @:privateAccess out101.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
        }
        var cursedChestsSpawnMul2: Int = this.cursedChestsSpawnMul;
        if (cursedChestsSpawnMul2 >= 0 && cursedChestsSpawnMul2 < 128) {
            var out102: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                (@:privateAccess out102.__expand(0));
            }
            var b84: hl.Bytes = (@:privateAccess out102.b);
            var pos110: Int = (@:privateAccess out102.pos);
            @:privateAccess out102.pos = pos110 + 1;
            b84[pos110] = cursedChestsSpawnMul2;
        } else {
            var out103: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                (@:privateAccess out103.__expand(0));
            }
            var b85: hl.Bytes = (@:privateAccess out103.b);
            var pos111: Int = (@:privateAccess out103.pos);
            @:privateAccess out103.pos = pos111 + 1;
            b85[pos111] = 128;
            var out104: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out104.size) < (@:privateAccess out104.pos) + 4) {
                (@:privateAccess out104.__expand(0));
            }
            (@:privateAccess out104.b).setI32((@:privateAccess out104.pos), cursedChestsSpawnMul2);
            @:privateAccess out104.pos += 4;
        }
        var cursedChestsBonusChance2: Float = this.cursedChestsBonusChance;
        var out105: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out105.size) < (@:privateAccess out105.pos) + 4) {
            (@:privateAccess out105.__expand(0));
        }
        if ((@:privateAccess out105.pos) & 3 == 0) {
            (@:privateAccess out105.b).setF32((@:privateAccess out105.pos), cursedChestsBonusChance2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, cursedChestsBonusChance2);
            ((@:privateAccess out105.b)).blit((@:privateAccess out105.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out105.pos += 4;
        var endGameAchievements2: Array<EAchievement> = cast this.endGameAchievements;
        if (endGameAchievements2 == null) {
            var out106: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                (@:privateAccess out106.__expand(0));
            }
            var b86: hl.Bytes = (@:privateAccess out106.b);
            var pos112: Int = (@:privateAccess out106.pos);
            @:privateAccess out106.pos = pos112 + 1;
            b86[pos112] = 0;
        } else {
            var var1316: Int = endGameAchievements2.length + 1;
            if (var1316 >= 0 && var1316 < 128) {
                var out107: haxe.io.BytesBuffer;
                out107 = __ctx.out;
                if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                    (@:privateAccess out107.__expand(0));
                }
                var b87: hl.Bytes;
                b87 = (@:privateAccess out107.b);
                var pos113: Int;
                pos113 = (@:privateAccess out107.pos);
                @:privateAccess out107.pos = pos113 + 1;
                b87[pos113] = var1316;
            } else {
                var out108: haxe.io.BytesBuffer;
                out108 = __ctx.out;
                if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                    (@:privateAccess out108.__expand(0));
                }
                var b88: hl.Bytes;
                b88 = (@:privateAccess out108.b);
                var pos114: Int;
                pos114 = (@:privateAccess out108.pos);
                @:privateAccess out108.pos = pos114 + 1;
                b88[pos114] = 128;
                var out109: haxe.io.BytesBuffer;
                out109 = __ctx.out;
                if ((@:privateAccess out109.size) < (@:privateAccess out109.pos) + 4) {
                    (@:privateAccess out109.__expand(0));
                }
                (@:privateAccess out109.b).setI32((@:privateAccess out109.pos), var1316);
                @:privateAccess out109.pos += 4;
            }
            for (var41 in endGameAchievements2) {
                hxbit.enumSer.Macros.Achievements_EAchievement.doSerialize(__ctx, var41);
            }
        }
        if (this.shopMimicBiomeDepth == null) {
            var out110: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                (@:privateAccess out110.__expand(0));
            }
            var b89: hl.Bytes = (@:privateAccess out110.b);
            var pos115: Int = (@:privateAccess out110.pos);
            @:privateAccess out110.pos = pos115 + 1;
            b89[pos115] = 0;
        } else {
            var out111: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                (@:privateAccess out111.__expand(0));
            }
            var b90: hl.Bytes = (@:privateAccess out111.b);
            var pos116: Int = (@:privateAccess out111.pos);
            @:privateAccess out111.pos = pos116 + 1;
            b90[pos116] = 1;
            var shopMimicBiomeDepth2: Int = cast(this.shopMimicBiomeDepth, Int);
            if (shopMimicBiomeDepth2 >= 0 && shopMimicBiomeDepth2 < 128) {
                var out112: haxe.io.BytesBuffer;
                out112 = __ctx.out;
                if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                    (@:privateAccess out112.__expand(0));
                }
                var b91: hl.Bytes;
                b91 = (@:privateAccess out112.b);
                var pos117: Int;
                pos117 = (@:privateAccess out112.pos);
                @:privateAccess out112.pos = pos117 + 1;
                b91[pos117] = shopMimicBiomeDepth2;
            } else {
                var out113: haxe.io.BytesBuffer;
                out113 = __ctx.out;
                if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                    (@:privateAccess out113.__expand(0));
                }
                var b92: hl.Bytes;
                b92 = (@:privateAccess out113.b);
                var pos118: Int;
                pos118 = (@:privateAccess out113.pos);
                @:privateAccess out113.pos = pos118 + 1;
                b92[pos118] = 128;
                var out114: haxe.io.BytesBuffer;
                out114 = __ctx.out;
                if ((@:privateAccess out114.size) < (@:privateAccess out114.pos) + 4) {
                    (@:privateAccess out114.__expand(0));
                }
                (@:privateAccess out114.b).setI32((@:privateAccess out114.pos), shopMimicBiomeDepth2);
                @:privateAccess out114.pos += 4;
            }
        }
        var var1403: Int = (this.spawnMimicInNextLevel ? 1 : 0);
        var out115: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
            (@:privateAccess out115.__expand(0));
        }
        var b93: hl.Bytes = (@:privateAccess out115.b);
        var pos119: Int = (@:privateAccess out115.pos);
        @:privateAccess out115.pos = pos119 + 1;
        b93[pos119] = var1403;
        var nextCursedLevels2: Array<String> = cast this.nextCursedLevels;
        if (nextCursedLevels2 == null) {
            var out116: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                (@:privateAccess out116.__expand(0));
            }
            var b94: hl.Bytes = (@:privateAccess out116.b);
            var pos120: Int = (@:privateAccess out116.pos);
            @:privateAccess out116.pos = pos120 + 1;
            b94[pos120] = 0;
        } else {
            var var1424: Int = nextCursedLevels2.length + 1;
            if (var1424 >= 0 && var1424 < 128) {
                var out117: haxe.io.BytesBuffer;
                out117 = __ctx.out;
                if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                    (@:privateAccess out117.__expand(0));
                }
                var b95: hl.Bytes;
                b95 = (@:privateAccess out117.b);
                var pos121: Int;
                pos121 = (@:privateAccess out117.pos);
                @:privateAccess out117.pos = pos121 + 1;
                b95[pos121] = var1424;
            } else {
                var out118: haxe.io.BytesBuffer;
                out118 = __ctx.out;
                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                    (@:privateAccess out118.__expand(0));
                }
                var b96: hl.Bytes;
                b96 = (@:privateAccess out118.b);
                var pos122: Int;
                pos122 = (@:privateAccess out118.pos);
                @:privateAccess out118.pos = pos122 + 1;
                b96[pos122] = 128;
                var out119: haxe.io.BytesBuffer;
                out119 = __ctx.out;
                if ((@:privateAccess out119.size) < (@:privateAccess out119.pos) + 4) {
                    (@:privateAccess out119.__expand(0));
                }
                (@:privateAccess out119.b).setI32((@:privateAccess out119.pos), var1424);
                @:privateAccess out119.pos += 4;
            }
            for (var1458 in nextCursedLevels2) {
                if (var1458 == null) {
                    var out120: haxe.io.BytesBuffer;
                    out120 = __ctx.out;
                    if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                        (@:privateAccess out120.__expand(0));
                    }
                    var b97: hl.Bytes;
                    b97 = (@:privateAccess out120.b);
                    var pos123: Int;
                    pos123 = (@:privateAccess out120.pos);
                    @:privateAccess out120.pos = pos123 + 1;
                    b97[pos123] = 0;
                } else {
                    var ofString8: haxe.io.Bytes;
                    ofString8 = haxe.io.Bytes.ofString(var1458, null);
                    var length6: Int;
                    length6 = ofString8.length;
                    var var1474: Int;
                    var1474 = ofString8.length + 1;
                    if (var1474 >= 0 && var1474 < 128) {
                        var out121: haxe.io.BytesBuffer;
                        out121 = __ctx.out;
                        if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                            (@:privateAccess out121.__expand(0));
                        }
                        var b98: hl.Bytes;
                        b98 = (@:privateAccess out121.b);
                        var pos124: Int;
                        pos124 = (@:privateAccess out121.pos);
                        @:privateAccess out121.pos = pos124 + 1;
                        b98[pos124] = var1474;
                    } else {
                        var out122: haxe.io.BytesBuffer;
                        out122 = __ctx.out;
                        if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                            (@:privateAccess out122.__expand(0));
                        }
                        var b99: hl.Bytes;
                        b99 = (@:privateAccess out122.b);
                        var pos125: Int;
                        pos125 = (@:privateAccess out122.pos);
                        @:privateAccess out122.pos = pos125 + 1;
                        b99[pos125] = 128;
                        var out123: haxe.io.BytesBuffer;
                        out123 = __ctx.out;
                        var pos126: Int;
                        pos126 = (@:privateAccess out123.pos);
                        if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                            (@:privateAccess out123.__expand(0));
                        }
                        var b100: hl.Bytes;
                        b100 = (@:privateAccess out123.b);
                        var pos127: Int;
                        pos127 = (@:privateAccess out123.pos);
                        b100.setI32((@:privateAccess out123.pos), var1474);
                        var pos128: Int;
                        pos128 = (@:privateAccess out123.pos);
                        @:privateAccess out123.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
        }
        var cursedLevelsCount2: Int = this.cursedLevelsCount;
        if (cursedLevelsCount2 >= 0 && cursedLevelsCount2 < 128) {
            var out124: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                (@:privateAccess out124.__expand(0));
            }
            var b101: hl.Bytes = (@:privateAccess out124.b);
            var pos129: Int = (@:privateAccess out124.pos);
            @:privateAccess out124.pos = pos129 + 1;
            b101[pos129] = cursedLevelsCount2;
        } else {
            var out125: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                (@:privateAccess out125.__expand(0));
            }
            var b102: hl.Bytes = (@:privateAccess out125.b);
            var pos130: Int = (@:privateAccess out125.pos);
            @:privateAccess out125.pos = pos130 + 1;
            b102[pos130] = 128;
            var out126: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out126.size) < (@:privateAccess out126.pos) + 4) {
                (@:privateAccess out126.__expand(0));
            }
            (@:privateAccess out126.b).setI32((@:privateAccess out126.pos), cursedLevelsCount2);
            @:privateAccess out126.pos += 4;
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
            while (true) {
                var75--;
                if (var75 <= 0) {
                    break;
                }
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
                    k0 = __ctx.input.getString(__ctx.inPos, var81 - 1, null);
                    __ctx.inPos += var81 - 1;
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
            var var120: Int = var107 - 1;
            for (var121 in 0...var120) {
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
                    var19 = __ctx.input.getString(__ctx.inPos, var159 - 1, null);
                    __ctx.inPos += var159 - 1;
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
                    var196 = var181 - 1;
                    for (var40 in 0...var196) {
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
                    var232 = var217 - 1;
                    for (var233 in 0...var232) {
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
                                    var21 = __ctx.input.getString(__ctx.inPos, var274 - 1, null);
                                    __ctx.inPos += var274 - 1;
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
                    var352 = var336 - 1;
                    for (var353 in 0...var352) {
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
                            e11 = __ctx.input.getString(__ctx.inPos, var358 - 1, null);
                            __ctx.inPos += var358 - 1;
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
            var var408: Int = var392 - 1;
            for (var409 in 0...var408) {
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
            var var432: Int = var416 - 1;
            for (var433 in 0...var432) {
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
            var var456: Int = var440 - 1;
            for (var457 in 0...var456) {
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
            var63 = new haxe.ds.StringMap<Dynamic>();
            while (true) {
                var486--;
                if (var486 <= 0) {
                    break;
                }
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
                    k0 = __ctx.input.getString(__ctx.inPos, var493 - 1, null);
                    __ctx.inPos += var493 - 1;
                }
                var input28: haxe.io.Bytes;
                input28 = __ctx.input;
                var get2: Int;
                get2 = input28.get(__ctx.inPos++);
                var63.set(k0, get2 != 0);
            }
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
            v01 = __ctx.input.getString(__ctx.inPos, var532 - 1, null);
            __ctx.inPos += var532 - 1;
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
            var var585: Int = var569 - 1;
            for (var586 in 0...var585) {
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
            var var634: Int = var618 - 1;
            for (var635 in 0...var634) {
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
                    e04 = __ctx.input.getString(__ctx.inPos, var640 - 1, null);
                    __ctx.inPos += var640 - 1;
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
