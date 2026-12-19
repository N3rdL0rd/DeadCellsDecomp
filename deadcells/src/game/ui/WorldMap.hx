// This file has been completely decompiled.
package ui;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import steam.Api;
import ui.LevelCard;

class WorldMap {
    public static var _columnGap: Int = 525;
    public static var _baseX: Int = 150;
    public static var _rowGap: Int = 250;
    public static var _colOffsetY: Int = 125;
    public static var _bezierOffset: Int = 30;
    public static var _bezierSteps: Int = 20;

    public var curLevel: pr.Level;
    public var container: h2d.Layers;
    public var curSelect: { var column: Int; var row: Int; var special: Int; };
    public var baseSelect: { var column: Int; var row: Int; var special: Int; };
    public var lineContainer: h2d.Object<Dynamic>;
    public var specialFrameContainer: h2d.Object<Dynamic>;
    public var currentPathContainer: h2d.Object<Dynamic>;
    public var dlcLock: h2d.Object<Dynamic>;
    public var dlcLockIcon: HSprite;
    public var levels: Array<Array<LevelCard>>;
    public var levelObjects: Array<Array<h2d.Object<Dynamic>>>;
    public var specialLevelObjects: Array<h2d.Object<Dynamic>>;
    public var scale: Float;
    public var totalSize: { var height: Int; var width: Int; };

    public function new(curLevel: pr.Level) {
        var depth: Int;
        this.scale = 0.0;
        this.baseSelect = { column: 0, row: 0, special: -1 };
        this.curSelect = { column: 0, row: 0, special: -1 };
        this.curLevel = curLevel;
        this.totalSize = { width: 0, height: 0 };
        this.levels = new Array();
        var var41: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = ([] : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>);
        for (var19 in (cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
            if (WorldMap.canLevelBeDisplayed(var19)) {
                var41.push(var19);
            }
        }
        for (level_ in var41) {
            depth = 0;
            try {
                depth = level_.mapDepth;
            } catch (var20:Dynamic) {
                depth = level_.worldDepth;
                tool.log.LogUtils.logWarning("No mapDepth for this level, probably because of a mod", cast { fileName: "src/ui/WorldMap.hx", lineNumber: 102, className: "ui.WorldMap", methodName: "new" });
            }
            if (depth >= this.levels.length) {
                this.levels.resize(depth + 1);
            }
            if (this.levels[depth] == null) {
                this.levels[depth] = [];
            }
            this.levels[depth].push(new LevelCard(level_, Assets.levelLogos.getLevelLogo(level_.id)));
        }
        this.levelObjects = new Array();
        this.specialLevelObjects = new Array();
        this.lineContainer = new h2d.Object<Dynamic>(null);
        this.specialFrameContainer = new h2d.Object<Dynamic>(null);
        this.currentPathContainer = new h2d.Object<Dynamic>(null);
        this.dlcLock = new h2d.Object<Dynamic>(null);
        var hSprite: HSprite = new HSprite(Assets.ui, "locked");
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.dlcLockIcon = hSprite;
        var dlcLockIconPivot: SpritePivot = this.dlcLockIcon.pivot;
        dlcLockIconPivot.centerFactorX = 0.5;
        dlcLockIconPivot.centerFactorY = 0.5;
        dlcLockIconPivot.usingFactor = true;
        dlcLockIconPivot.isUndefined = false;
        this.dlcLock.addChild(this.dlcLockIcon);
    }

    public static function canLevelBeDisplayed(level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): Bool {
        var var15: Bool;
        if (level_.group == 0) {
            var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(level_.id);
            var var12: Null<Int> = 2;
            var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = get2.flagsProps;
            var zzShiftGen0: Null<Int> = null;
            var zzShiftLoot0: Null<Int> = null;
            var zzShiftGameplay0: Null<Int> = null;
            var zzShiftVisual0: Null<Int> = null;
            if (zzShiftGen0 != null) {
                var15 = flagsProps2.genFlags & 1 << cast(zzShiftGen0, Int) != 0;
            } else {
                if (zzShiftLoot0 != null) {
                    var15 = flagsProps2.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0;
                } else {
                    if (zzShiftGameplay0 != null) {
                        var15 = flagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0;
                    } else {
                        if (var12 != null) {
                            var15 = flagsProps2.metaFlags & 1 << cast(var12, Int) != 0;
                        } else {
                            var15 = zzShiftVisual0 == null || flagsProps2.visualFlags & 1 << cast(zzShiftVisual0, Int) != 0;
                        }
                    }
                }
            }
        } else {
            return false;
        }
        return !var15;
    }

    public function get_levelLinks(): Array<{ var from: String; var to: String; }> {
        return this.curLevel.game.user.userStats.biomesTransitions;
    }

    public function getCurrentPath(): Array<String> {
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var1: Array<{ var id: String; var t: Float; }> = ([] : Array<{ var id: String; var t: Float; }>);
        for (var12 in this.curLevel.game.data.gameTimePerLevel) {
            dataLevel = Data.level;
            byId2 = dataLevel.byId;
            if ((cast dataLevel.byId.get(var12.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group == 0) {
                var1.push(var12);
            }
        }
        var completePath: Array<String> = ([] : Array<String>);
        for (var32 in var1) {
            completePath.push(var32.id);
        }
        if (this.curLevel.map.infos.group == 0) {
            completePath.push(this.curLevel.map.id);
        }
        return completePath;
    }

    public function get_bannerWidth(): Int {
        return Std.int(LevelCard.CARD_MAX_WIDTH * this.scale);
    }

    public function get_bannerHeight(): Int {
        return Std.int(LevelCard.CARD_MAX_HEIGHT * this.scale);
    }

    public function get_columnGap(): Int {
        return Std.int(WorldMap._columnGap * this.scale);
    }

    public function get_baseX(): Int {
        return Std.int(WorldMap._baseX * this.scale);
    }

    public function get_rowGap(): Int {
        return Std.int(WorldMap._rowGap * this.scale);
    }

    public function get_colOffsetY(): Int {
        return Std.int(WorldMap._colOffsetY * this.scale);
    }

    public function get_bezierOffset(): Int {
        return Std.int(WorldMap._bezierOffset * this.scale);
    }

    public function get_bezierSteps(): Int {
        return Std.int(WorldMap._bezierSteps * this.scale);
    }

    public function getSelectionDLCIfLocked(): tool.DLCId {
        var selName: String = this.getSelectedLevelObject().name;
        for (levelCol in this.levels) {
            for (level_ in levelCol) {
                if (level_.id == selName) {
                    var dlcId: String;
                    dlcId = level_.level.dlc;
                    var var71: Bool;
                    if (dlcId != null) {
                        var enumFromCdbId: tool.DLCId;
                        enumFromCdbId = tool.DLC.getEnumFromCdbId(dlcId);
                        var var16: Bool;
                        var16 = tool.DLC.installMaskCacheDirty;
                        if (var16) {
                            var var30: Int;
                            var30 = 0;
                            var var31: Int;
                            var31 = 1;
                            for (var23 in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(var23))) {
                                    var30 = var30 | var31;
                                }
                                var31 = var31 << 1;
                            }
                            tool.DLC.installMask = var30;
                            var16 = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                var16 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                var16 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                var16 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                var16 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                var16 = tool.DLC.installMask & 16 != 0;
                        }
                        var71 = !var16;
                    } else {
                        var71 = false;
                    }
                    if (var71) {
                        return tool.DLC.getEnumFromCdbId(dlcId);
                    }
                    return null;
                }
            }
        }
        return null;
    }

    public function changeSelection(dir: Direction): Void {
        if (this.levelObjects.length == 0) {
            return;
        }
        var posPct: Float;
        if (this.curSelect.special != -1) {
            posPct = 1.0;
        } else {
            if (this.levelObjects[this.curSelect.column].length == 1) {
                posPct = 0.5;
            } else {
                posPct = this.curSelect.row / (this.levelObjects[this.curSelect.column].length - 1);
            }
        }
        if (dir != null) {
            var curSelectRow: Int;
            var var68: Int;
            var var82: { var column: Int; var row: Int; var special: Int; };
            var curSelectColumn: Int;
            var curSelectColumn2: Int;
            switch (dir) {
                case Up:
                    curSelectRow = this.curSelect.row;
                    if (curSelectRow > 0 && this.curSelect.special == -1) {
                        var curSelect2: { var column: Int; var row: Int; var special: Int; };
                        curSelect2 = this.curSelect;
                        curSelect2.row--;
                    }
                    this.curSelect.special = -1;
                case Down:
                    if (tool.BankTool.hasGeneratedBank() && this.curSelect.column == tool.BankTool.getBankDepth()) {
                        if (this.curSelect.row == this.levelObjects[this.curSelect.column].length - 1) {
                            this.curSelect.special = 0;
                        } else {
                            var68 = this.curSelect.row;
                            if (var68 < this.levelObjects[this.curSelect.column].length - 1 && this.curSelect.special == -1) {
                                var82 = this.curSelect;
                                var82.row++;
                            }
                            this.curSelect.special = -1;
                        }
                    } else {
                        var68 = this.curSelect.row;
                        if (var68 < this.levelObjects[this.curSelect.column].length - 1 && this.curSelect.special == -1) {
                            var82 = this.curSelect;
                            var82.row++;
                        }
                        this.curSelect.special = -1;
                    }
                case Left:
                    curSelectColumn = this.curSelect.column;
                    if (curSelectColumn > 0) {
                        var curSelect3: { var column: Int; var row: Int; var special: Int; };
                        curSelect3 = this.curSelect;
                        curSelect3.column--;
                        var curSelect4: { var column: Int; var row: Int; var special: Int; };
                        curSelect4 = this.curSelect;
                        posPct *= this.levelObjects[this.curSelect.column].length - 1;
                        curSelect4.row = Math.floor(posPct);
                        this.curSelect.special = -1;
                    }
                case Right:
                    curSelectColumn2 = this.curSelect.column;
                    if (curSelectColumn2 < this.levelObjects.length - 1) {
                        var curSelect5: { var column: Int; var row: Int; var special: Int; };
                        curSelect5 = this.curSelect;
                        curSelect5.column++;
                        var curSelect6: { var column: Int; var row: Int; var special: Int; };
                        curSelect6 = this.curSelect;
                        posPct *= this.levelObjects[this.curSelect.column].length - 1;
                        curSelect6.row = Math.ceil(posPct);
                        this.curSelect.special = -1;
                    }
            }
        }
        this.drawConnections();
        var dlcId: tool.DLCId = this.getSelectionDLCIfLocked();
        if (dlcId != null) {
            var dlcObject: h2d.Object<Dynamic> = this.getSelectedLevelObject();
            var dlcLock2: h2d.Object<Dynamic> = this.dlcLock;
            var var135: Float = dlcObject.x + this.get_bannerWidth() * 0.5;
            dlcLock2.posChanged = true;
            dlcLock2.x = var135;
            var dlcLock3: h2d.Object<Dynamic> = this.dlcLock;
            var var143: Float = dlcObject.y + this.get_bannerHeight() * 0.5;
            dlcLock3.posChanged = true;
            dlcLock3.y = var143;
            this.dlcLock.set_visible(true);
        } else {
            this.dlcLock.set_visible(false);
        }
    }

    public function onValidate(): Void {
    }

    public function getObjectVpX(object: h2d.Object<Dynamic>, curVpX: Float, containerWidth: Int): Int {
        if (object == null) {
            return Std.int(curVpX);
        }
        if (object.x < curVpX + this.get_columnGap() + this.get_baseX()) {
            return Std.int(object.x - this.get_columnGap() - this.get_baseX());
        }
        if (object.x > curVpX + containerWidth - this.get_columnGap() - this.get_baseX()) {
            return Std.int(object.x + this.get_bannerWidth() + this.get_columnGap() + this.get_baseX() - containerWidth);
        }
        return Std.int(curVpX);
    }

    public function getObjectVpY(object: h2d.Object<Dynamic>, curVpY: Float, containerHeight: Int): Int {
        if (object == null) {
            return Std.int(curVpY);
        }
        if (object.y - this.get_rowGap() / 2.0 < curVpY - containerHeight / 2.0) {
            return Std.int(object.y + containerHeight / 2.0 - this.get_rowGap() / 2.0);
        }
        var var34: Float = object.y + this.get_bannerHeight() + this.get_rowGap() / 2.0;
        if (curVpY + containerHeight / 2.0 < var34) {
            return Std.int(object.y + this.get_bannerHeight() - containerHeight / 2.0 + this.get_rowGap() / 2.0);
        }
        return Std.int(curVpY);
    }

    public function isLevelVisible(id: String): Bool {
        if (this.curLevel.map.id != id && this.getCurrentPath().indexOf(id, null) == -1 && this.curLevel.game.user.userStats.getReachedBiomeCount(id) <= 0) {
            return false;
        }
        var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(id);
        var var19: Null<Int> = 2;
        var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = get2.flagsProps;
        var zzShiftGen1: Null<Int> = null;
        var zzShiftLoot1: Null<Int> = null;
        var zzShiftGameplay1: Null<Int> = null;
        var zzShiftVisual1: Null<Int> = null;
        var var22: Bool;
        if (zzShiftGen1 != null) {
            var22 = flagsProps2.genFlags & 1 << cast(zzShiftGen1, Int) != 0;
        } else {
            if (zzShiftLoot1 != null) {
                var22 = flagsProps2.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
            } else {
                if (zzShiftGameplay1 != null) {
                    var22 = flagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                } else {
                    if (var19 != null) {
                        var22 = flagsProps2.metaFlags & 1 << cast(var19, Int) != 0;
                    } else {
                        var22 = zzShiftVisual1 == null || flagsProps2.visualFlags & 1 << cast(zzShiftVisual1, Int) != 0;
                    }
                }
            }
        }
        return !var22;
    }

    public function drawLevel(level_: LevelCard, x: Int, y: Int, visible: Bool): h2d.Object<Dynamic> {
        var levelCard: h2d.Object<Dynamic> = level_.getLevelCardObject(this.get_bannerWidth(), this.get_bannerHeight(), this.scale, !visible, true);
        if (levelCard == null) {
            return new h2d.Object<Dynamic>(null);
        }
        levelCard.posChanged = true;
        levelCard.x = x;
        var var61: Float = this.get_bannerHeight() * 0.5;
        var var62: Float = y - var61;
        levelCard.posChanged = true;
        levelCard.y = var62;
        levelCard.name = level_.id;
        this.container.addChildAt(levelCard, 2);
        var showFlame: Bool = level_.id == this.curLevel.map.id;
        var showBossIcon: Bool;
        if (visible) {
            var var25: Null<Int> = 0;
            var levelFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = level_.level.flagsProps;
            var zzShiftGen0: Null<Int> = null;
            var zzShiftLoot0: Null<Int> = null;
            var zzShiftGameplay0: Null<Int> = null;
            var zzShiftVisual0: Null<Int> = null;
            var var29: Bool;
            if (zzShiftGen0 != null) {
                var29 = levelFlagsProps.genFlags & 1 << cast(zzShiftGen0, Int) != 0;
            } else {
                if (zzShiftLoot0 != null) {
                    var29 = levelFlagsProps.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0;
                } else {
                    if (zzShiftGameplay0 != null) {
                        var29 = levelFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0;
                    } else {
                        if (var25 != null) {
                            var29 = levelFlagsProps.metaFlags & 1 << cast(var25, Int) != 0;
                        } else {
                            var29 = zzShiftVisual0 == null || levelFlagsProps.visualFlags & 1 << cast(zzShiftVisual0, Int) != 0;
                        }
                    }
                }
            }
            showBossIcon = var29;
        } else {
            showBossIcon = false;
        }
        if (showFlame) {
            var var70: Null<Int> = 0;
            var var31: Null<Float> = 0.5;
            var var32: Null<Float> = 0.5;
            if (var32 == null) {
                var32 = 0.0;
            }
            if (var31 == null) {
                var31 = 0.0;
            }
            if (var70 == null) {
                var70 = 0;
            }
            var beheadedFlame: HSprite = new HSprite(Assets.ui, "worldMapBeheaded", var70);
            var zzParent1: h2d.Object<Dynamic> = null;
            if (zzParent1 != null) {
                zzParent1.addChild(beheadedFlame);
            }
            var beheadedFlamePivot: SpritePivot = beheadedFlame.pivot;
            beheadedFlamePivot.centerFactorX = cast(var31, Float);
            beheadedFlamePivot.centerFactorY = cast(var32, Float);
            beheadedFlamePivot.usingFactor = true;
            beheadedFlamePivot.isUndefined = false;
            var zzSmooth1: Null<Bool> = null;
            if (zzSmooth1 != null) {
                beheadedFlame.smooth = zzSmooth1;
            }
            var loop2: AnimManager = beheadedFlame.get_anim().play("worldMapBeheaded", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.16;
            }
            var var97: Float = 4.0 * this.scale;
            beheadedFlame.posChanged = true;
            beheadedFlame.scaleX = var97;
            beheadedFlame.posChanged = true;
            beheadedFlame.scaleY = var97;
            beheadedFlame.name = "BeheadedFlame";
            var bannerWidth: Int = this.get_bannerWidth();
            beheadedFlame.posChanged = true;
            beheadedFlame.x = bannerWidth * (showBossIcon ? 0.35 : 0.5);
            var var107: Float = this.get_bannerHeight() * 0.33;
            beheadedFlame.posChanged = true;
            beheadedFlame.y = var107;
            levelCard.addChild(beheadedFlame);
        }
        if (showBossIcon) {
            var var109: Null<Int> = 0;
            var var111: Null<Float> = 0.5;
            var var113: Null<Float> = 0.5;
            if (var113 == null) {
                var113 = 0.0;
            }
            if (var111 == null) {
                var111 = 0.0;
            }
            if (var109 == null) {
                var109 = 0;
            }
            var bossIcon: HSprite = new HSprite(Assets.ui, "worldMapBoss", var109);
            var zzParent2: h2d.Object<Dynamic> = null;
            if (zzParent2 != null) {
                zzParent2.addChild(bossIcon);
            }
            var bossIconPivot: SpritePivot = bossIcon.pivot;
            bossIconPivot.centerFactorX = cast(var111, Float);
            bossIconPivot.centerFactorY = cast(var113, Float);
            bossIconPivot.usingFactor = true;
            bossIconPivot.isUndefined = false;
            var zzSmooth2: Null<Bool> = null;
            if (zzSmooth2 != null) {
                bossIcon.smooth = zzSmooth2;
            }
            var var133: Float = 3.0 * this.scale;
            bossIcon.posChanged = true;
            bossIcon.scaleX = var133;
            bossIcon.posChanged = true;
            bossIcon.scaleY = var133;
            var bannerWidth2: Int = this.get_bannerWidth();
            bossIcon.posChanged = true;
            bossIcon.x = bannerWidth2 * (showFlame ? 0.6 : 0.5);
            var var144: Float = this.get_bannerHeight() * 0.33;
            bossIcon.posChanged = true;
            bossIcon.y = var144;
            levelCard.addChild(bossIcon);
        }
        var tile: h2d.Tile;
        if (this.curLevel.game.data.isLevelIncentivized(level_.id)) {
            var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("ExplorationBonusIncentiveLevelRand");
            tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
            this.addChildIcon(levelCard, tile);
        }
        if (this.curLevel.game.nextCursedLevels.indexOf(level_.id, null) != -1) {
            var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
            this.addChildIcon(levelCard, tile);
        }
        return levelCard;
    }

    public function addChildIcon(levelCard: h2d.Object<Dynamic>, tile: h2d.Tile): Void {
        tile.dx = -Std.int(0.5 * tile.width);
        tile.dy = -Std.int(0.5 * tile.height);
        var spr: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        var bmp: h2d.Bitmap = new h2d.Bitmap(tile, spr);
        var var22: Float = 4.0 * this.scale;
        bmp.posChanged = true;
        bmp.scaleX = var22;
        bmp.posChanged = true;
        bmp.scaleY = var22;
        var var27: Float = this.get_bannerWidth() * 0.5;
        bmp.posChanged = true;
        bmp.x = var27;
        var var32: Float = this.get_bannerHeight() * 0.3;
        bmp.posChanged = true;
        bmp.y = var32;
        levelCard.addChild(bmp);
    }

    public function drawLine(x1: Float, y1: Float, x2: Float, y2: Float, container: h2d.Object<Dynamic>, color: Int, alpha: Float): Void {
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent3: h2d.Object<Dynamic> = null;
        if (zzParent3 != null) {
            zzParent3.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            line.smooth = zzSmooth3;
        }
        line.posChanged = true;
        line.x = x1;
        line.posChanged = true;
        line.y = y1;
        var var38: Float = Math.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1));
        line.posChanged = true;
        line.scaleX = var38;
        line.posChanged = true;
        line.scaleY = 5.0;
        var var44: Float = Math.atan2(y2 - y1, x2 - x1);
        line.posChanged = true;
        line.rotation = var44;
        var lineColor: h3d.Vector = line.color;
        var var24: Null<Float> = 1.0;
        if (var24 == null) {
            var24 = 1.0;
        }
        var var52: Int = Std.int(cast(var24, Float) * 255.0) << 24 | color;
        lineColor.x = (var52 >> 16 & 255) / 255.0;
        lineColor.y = (var52 >> 8 & 255) / 255.0;
        lineColor.z = (var52 & 255) / 255.0;
        lineColor.w = (var52 >>> 24) / 255.0;
        line.alpha = alpha;
        container.addChild(line);
    }

    public function drawConnection(from: h2d.Object<Dynamic>, to: h2d.Object<Dynamic>, container: h2d.Object<Dynamic>, color: Int, alpha: Float): Void {
        var x1: Float = from.x + this.get_bannerWidth();
        var y1: Float = from.y + this.get_bannerHeight() * 0.5;
        var x6: Float = to.x;
        var y6: Float = to.y + this.get_bannerHeight() * 0.5;
        if (Math.abs(y1 - y6) < this.get_rowGap() * 0.1) {
            this.drawLine(x1, y1, x6, y6, container, color, alpha);
        } else {
            var verticalSectionX: Float = x6 - (this.get_columnGap() - this.get_bannerWidth()) * 0.5;
            var x3: Float = verticalSectionX;
            var x4: Float = verticalSectionX;
            x4 = verticalSectionX;
            var x2: Float = verticalSectionX - this.get_bezierOffset();
            var y3: Float = y1 + this.get_bezierOffset() * (y1 < y6 ? 1 : -1);
            var y4: Float = y6 + this.get_bezierOffset() * (y1 < y6 ? -1 : 1);
            var y5: Float = y4;
            var x5: Float = verticalSectionX + this.get_bezierOffset();
            this.drawLine(x1, y1, x2, y1, container, color, alpha);
            this.drawBezier(x2, y1, verticalSectionX, y1, verticalSectionX, y3, container, color, alpha);
            this.drawLine(verticalSectionX, y3, verticalSectionX, y4, container, color, alpha);
            this.drawBezier(verticalSectionX, y4, verticalSectionX, y6, x5, y6, container, color, alpha);
            this.drawLine(x5, y6, x6, y6, container, color, alpha);
        }
    }

    public function bezier(t: Float, a: Float, b: Float, c: Float): Float {
        return (1.0 - t) * (1.0 - t) * a + 2.0 * (1.0 - t) * t * b + t * t * c;
    }

    public function drawBezier(x1: Float, y1: Float, x2: Float, y2: Float, x3: Float, y3: Float, container: h2d.Object<Dynamic>, color: Int, alpha: Float): Void {
        var xp: Float = x1;
        var yp: Float = y1;
        var bezierSteps: Int = this.get_bezierSteps();
        for (t in 0...bezierSteps) {
            var xn: Float;
            xn = this.bezier(t / this.get_bezierSteps(), x1, x2, x3);
            var yn: Float;
            yn = this.bezier(t / this.get_bezierSteps(), y1, y2, y3);
            this.drawLine(xp, yp, xn, yn, container, color, alpha);
            xp = xn;
            yp = yn;
        }
        this.drawLine(xp, yp, x3, y3, container, color, alpha);
    }

    public function drawBankCard(size: { var height: Int; var width: Int; }): { var height: Int; var width: Int; } {
        var bankId: String = "Bank";
        var bankCard: h2d.Object<Dynamic> = this.container.getObjectByName(bankId);
        if (tool.BankTool.hasGeneratedBank() && bankCard != null) {
            bankCard.set_visible(true);
            var bankDepth: Int = tool.BankTool.getBankDepth();
            if (bankDepth >= this.levelObjects.length) {
                tool.log.LogUtils.logWarning("Should not generate bank at depth " + bankDepth + " : no other level discovered at that depth", cast { fileName: "src/ui/WorldMap.hx", lineNumber: 439, className: "ui.WorldMap", methodName: "drawBankCard" });
                return size;
            }
            var lastBankColumnY: Float = 0.0;
            for (levelObject in this.levelObjects[bankDepth]) {
                if (lastBankColumnY < levelObject.y) {
                    lastBankColumnY = levelObject.y;
                }
            }
            var var47: Int = this.get_baseX() + this.get_columnGap() * bankDepth;
            bankCard.posChanged = true;
            bankCard.x = var47;
            var var51: Float = lastBankColumnY + this.get_rowGap();
            bankCard.posChanged = true;
            bankCard.y = var51;
            var bankCardY: Float = bankCard.y;
            var var58: Float = (size.height - this.get_rowGap()) / 2.0;
            if (var58 < bankCardY) {
                size.height += this.get_rowGap();
            }
            return size;
        }
        if (bankCard != null) {
            bankCard.set_visible(false);
        }
        return size;
    }

    public function drawBankConnections(curLevelName: String): Void {
        var bankId: String = "Bank";
        var bank: h2d.Object<Dynamic> = this.container.getObjectByName(bankId);
        if (!tool.BankTool.hasGeneratedBank() || bank == null) {
            return;
        }
        var bankIsCurrent: Bool = curLevelName == bankId;
        for (levelId in tool.BankTool.getTransitionsFromBank()) {
            if (this.isLevelVisible(levelId) && (bankIsCurrent || curLevelName == levelId)) {
                var to: h2d.Object<Dynamic>;
                to = this.container.getObjectByName(levelId);
                this.drawConnection(bank, to, this.lineContainer, 5419220, 1.0);
                var var21: Null<Int>;
                var21 = 0;
                var var22: Null<Float>;
                var22 = 0.5;
                var var23: Null<Float>;
                var23 = 0.5;
                if (var23 == null) {
                    var23 = 0.0;
                }
                if (var22 == null) {
                    var22 = 0.0;
                }
                if (var21 == null) {
                    var21 = 0;
                }
                var frame: HSprite;
                frame = new HSprite(Assets.ui, "worldMapFrameHighlight", var21);
                var zzParent4: h2d.Object<Dynamic> = null;
                if (zzParent4 != null) {
                    zzParent4.addChild(frame);
                }
                var framePivot: SpritePivot;
                framePivot = frame.pivot;
                framePivot.centerFactorX = cast(var22, Float);
                framePivot.centerFactorY = cast(var23, Float);
                framePivot.usingFactor = true;
                framePivot.isUndefined = false;
                var zzSmooth4: Null<Bool> = null;
                if (zzSmooth4 != null) {
                    frame.smooth = zzSmooth4;
                }
                if (bankIsCurrent) {
                    var var49: Float;
                    var49 = to.x + this.get_bannerWidth() * 0.5;
                    frame.posChanged = true;
                    frame.x = var49;
                    var var56: Float;
                    var56 = to.y + this.get_bannerHeight() * 0.5;
                    frame.posChanged = true;
                    frame.y = var56;
                } else {
                    var var63: Float;
                    var63 = bank.x + this.get_bannerWidth() * 0.5;
                    frame.posChanged = true;
                    frame.x = var63;
                    var var70: Float;
                    var70 = bank.y + this.get_bannerHeight() * 0.5;
                    frame.posChanged = true;
                    frame.y = var70;
                }
                LevelCard.scaleFrame(frame, this.get_bannerWidth(), this.get_bannerHeight());
                this.specialFrameContainer.addChild(frame);
            }
        }
    }

    public function getSelectedLevelObject(): h2d.Object<Dynamic> {
        if (this.levelObjects == null) {
            return null;
        }
        if (this.levelObjects[this.curSelect.column] == null) {
            return null;
        }
        if (tool.BankTool.hasGeneratedBank() && tool.BankTool.getBankDepth() == this.curSelect.column && this.curSelect.special != -1 && this.curSelect.special < this.specialLevelObjects.length) {
            return this.specialLevelObjects[this.curSelect.special];
        }
        return this.levelObjects[this.curSelect.column][this.curSelect.row];
    }

    public function linkExists(link: { var from: String; var to: String; }): Bool {
        var fromDat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(link.from);
        for (transition in fromDat.nextLevels) {
            for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                if (link.to == next.level) {
                    return true;
                }
            }
        }
        return false;
    }

    public function drawConnections(): Void {
        this.lineContainer.removeChildren();
        this.specialFrameContainer.removeChildren();
        var curLevelObj: h2d.Object<Dynamic> = this.getSelectedLevelObject();
        if (curLevelObj == null) {
            return;
        }
        var curLevelName: String = curLevelObj.name;
        for (link in this.get_levelLinks()) {
            var from: h2d.Object<Dynamic>;
            var to: h2d.Object<Dynamic>;
            if (!this.linkExists(link) || link.from != curLevelName && link.to != curLevelName || !this.isLevelVisible(link.from) || !this.isLevelVisible(link.to)) {
                continue;
            }
            from = this.container.getObjectByName(link.from);
            to = this.container.getObjectByName(link.to);
            this.drawConnection(from, to, this.lineContainer, 5419220, 1.0);
            var var21: Null<Int>;
            var21 = 0;
            var var22: Null<Float>;
            var22 = 0.5;
            var var23: Null<Float>;
            var23 = 0.5;
            if (var23 == null) {
                var23 = 0.0;
            }
            if (var22 == null) {
                var22 = 0.0;
            }
            if (var21 == null) {
                var21 = 0;
            }
            var frame: HSprite;
            frame = new HSprite(Assets.ui, "worldMapFrameHighlight", var21);
            var zzParent5: h2d.Object<Dynamic> = null;
            if (zzParent5 != null) {
                zzParent5.addChild(frame);
            }
            var framePivot: SpritePivot;
            framePivot = frame.pivot;
            framePivot.centerFactorX = cast(var22, Float);
            framePivot.centerFactorY = cast(var23, Float);
            framePivot.usingFactor = true;
            framePivot.isUndefined = false;
            var zzSmooth5: Null<Bool> = null;
            if (zzSmooth5 != null) {
                frame.smooth = zzSmooth5;
            }
            if (link.from == curLevelName) {
                var var62: Float;
                var62 = to.x + this.get_bannerWidth() * 0.5;
                frame.posChanged = true;
                frame.x = var62;
                var var69: Float;
                var69 = to.y + this.get_bannerHeight() * 0.5;
                frame.posChanged = true;
                frame.y = var69;
            } else {
                var var76: Float;
                var76 = from.x + this.get_bannerWidth() * 0.5;
                frame.posChanged = true;
                frame.x = var76;
                var var83: Float;
                var83 = from.y + this.get_bannerHeight() * 0.5;
                frame.posChanged = true;
                frame.y = var83;
            }
            LevelCard.scaleFrame(frame, this.get_bannerWidth(), this.get_bannerHeight());
            this.specialFrameContainer.addChild(frame);
        }
        this.drawSpecialConnections(curLevelName);
        var var87: Null<Int> = 0;
        var var89: Null<Float> = 0.5;
        var var91: Null<Float> = 0.5;
        if (var91 == null) {
            var91 = 0.0;
        }
        if (var89 == null) {
            var89 = 0.0;
        }
        if (var87 == null) {
            var87 = 0;
        }
        var frame1: HSprite = new HSprite(Assets.ui, "worldMapFrameSelect", var87);
        var zzParent6: h2d.Object<Dynamic> = null;
        if (zzParent6 != null) {
            zzParent6.addChild(frame1);
        }
        var frame1Pivot: SpritePivot = frame1.pivot;
        frame1Pivot.centerFactorX = cast(var89, Float);
        frame1Pivot.centerFactorY = cast(var91, Float);
        frame1Pivot.usingFactor = true;
        frame1Pivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            frame1.smooth = zzSmooth6;
        }
        var loop2: AnimManager = frame1.get_anim().play("worldMapFrameSelect", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.05;
        }
        frame1.name = "SelectionFrame";
        var level_: h2d.Object<Dynamic> = this.container.getObjectByName(curLevelName);
        var var131: Float = level_.x + this.get_bannerWidth() * 0.5;
        frame1.posChanged = true;
        frame1.x = var131;
        var var138: Float = level_.y + this.get_bannerHeight() * 0.5;
        frame1.posChanged = true;
        frame1.y = var138;
        LevelCard.scaleFrame(frame1, this.get_bannerWidth(), this.get_bannerHeight());
        this.specialFrameContainer.addChild(frame1);
    }

    public function drawSpecialConnections(curLevelName: String): Void {
        this.drawBankConnections(curLevelName);
    }

    public function drawCurrentPath(): Void {
        this.currentPathContainer.removeChildren();
        var currentPath: Array<String> = this.getCurrentPath();
        if (currentPath.length == 0) {
            return;
        }
        var from: h2d.Object<Dynamic> = this.container.getObjectByName(currentPath[0]);
        var currentPathLength: Int = currentPath.length;
        for (i in 1...currentPathLength) {
            if (!this.isLevelVisible(currentPath[i])) {
                from = null;
            } else {
                var to: h2d.Object<Dynamic>;
                to = this.container.getObjectByName(currentPath[i]);
                if (from != null && to != null) {
                    this.drawConnection(from, to, this.currentPathContainer, 16777215, 0.5);
                }
                from = to;
            }
        }
    }

    public function drawLevelCards(): { var height: Int; var width: Int; } {
        var colX: Int = this.get_baseX();
        var maxY: Int = 0;
        var specialLevelObjects2: Array<h2d.Object<Dynamic>> = cast this.specialLevelObjects;
        specialLevelObjects2.splice(0, specialLevelObjects2.length);
        for (levelCol in this.levels) {
            var objects: Array<h2d.Object<Dynamic>>;
            objects = new Array();
            var nonSpecialLevelCount: Int;
            nonSpecialLevelCount = 0;
            var rowY: Int;
            rowY = 0;
            for (level_ in levelCol) {
                var visible: Bool;
                visible = this.isLevelVisible(level_.id);
                var linkedToVisible: Bool;
                linkedToVisible = false;
                var var95: Bool;
                if (!visible) {
                    var var24: Null<Int>;
                    var24 = 1;
                    var levelFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    levelFlagsProps = level_.level.flagsProps;
                    var zzShiftGen1: Null<Int> = null;
                    var zzShiftLoot1: Null<Int> = null;
                    var zzShiftGameplay1: Null<Int> = null;
                    var zzShiftVisual1: Null<Int> = null;
                    var var28: Bool;
                    if (zzShiftGen1 != null) {
                        var28 = levelFlagsProps.genFlags & 1 << cast(zzShiftGen1, Int) != 0;
                    } else {
                        if (zzShiftLoot1 != null) {
                            var28 = levelFlagsProps.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
                        } else {
                            if (zzShiftGameplay1 != null) {
                                var28 = levelFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                            } else {
                                if (var24 != null) {
                                    var28 = levelFlagsProps.metaFlags & 1 << cast(var24, Int) != 0;
                                } else {
                                    var28 = zzShiftVisual1 == null || levelFlagsProps.visualFlags & 1 << cast(zzShiftVisual1, Int) != 0;
                                }
                            }
                        }
                    }
                    var95 = !var28;
                } else {
                    var95 = false;
                }
                if (var95) {
                    var var16: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>;
                    var16 = ([] : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>);
                    for (var101 in (cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
                        if (var101.group == 0) {
                            var16.push(var101);
                        }
                    }
                    for (other in var16) {
                        if (other.nextLevels == null) {
                            continue;
                        }
                        if (other.id != level_.id) {
                            if (this.isLevelVisible(other.id)) {
                                for (transition in other.nextLevels) {
                                    if ((cast transition : Data.Level_nextLevels).level.nextLevels == null) {
                                        continue;
                                    }
                                    for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                                        if (next.level == level_.id) {
                                            linkedToVisible = true;
                                            break;
                                        }
                                    }
                                }
                            }
                        } else {
                            for (transition in other.nextLevels) {
                                if ((cast transition : Data.Level_nextLevels).level.nextLevels == null) {
                                    continue;
                                }
                                for (next in (cast transition : Data.Level_nextLevels).level.nextLevels) {
                                    if (this.isLevelVisible(next.level)) {
                                        linkedToVisible = true;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                    if (level_.id == "Bank" && tool.BankTool.hasGeneratedBank()) {
                        linkedToVisible = true;
                    }
                }
                if (tool.DLC.levelIsPressHidden(level_.level.id)) {
                    linkedToVisible = false;
                    visible = false;
                }
                if (!visible && !linkedToVisible) {
                    continue;
                }
                var levelCard: h2d.Object<Dynamic>;
                levelCard = this.drawLevel(level_, colX, rowY, visible);
                var var164: Null<Int>;
                var164 = 3;
                var levelFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                levelFlagsProps3 = level_.level.flagsProps;
                var zzShiftGen2: Null<Int> = null;
                var zzShiftLoot2: Null<Int> = null;
                var zzShiftGameplay2: Null<Int> = null;
                var zzShiftVisual2: Null<Int> = null;
                var var174: Bool;
                if (zzShiftGen2 != null) {
                    var174 = levelFlagsProps3.genFlags & 1 << cast(zzShiftGen2, Int) != 0;
                } else {
                    if (zzShiftLoot2 != null) {
                        var174 = levelFlagsProps3.lootFlags & 1 << cast(zzShiftLoot2, Int) != 0;
                    } else {
                        if (zzShiftGameplay2 != null) {
                            var174 = levelFlagsProps3.gameplayFlags & 1 << cast(zzShiftGameplay2, Int) != 0;
                        } else {
                            if (var164 != null) {
                                var174 = levelFlagsProps3.metaFlags & 1 << cast(var164, Int) != 0;
                            } else {
                                var174 = zzShiftVisual2 == null || levelFlagsProps3.visualFlags & 1 << cast(zzShiftVisual2, Int) != 0;
                            }
                        }
                    }
                }
                if (var174) {
                    this.specialLevelObjects.push(levelCard);
                } else {
                    rowY += this.get_rowGap();
                    nonSpecialLevelCount++;
                    objects.push(levelCard);
                }
                if (level_.id == this.curLevel.map.id) {
                    this.curSelect.column = this.levelObjects.length;
                    this.curSelect.row = objects.length - 1;
                    var var51: Null<Int>;
                    var51 = 3;
                    var levelFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    levelFlagsProps2 = level_.level.flagsProps;
                    var zzShiftGen3: Null<Int> = null;
                    var zzShiftLoot3: Null<Int> = null;
                    var zzShiftGameplay3: Null<Int> = null;
                    var zzShiftVisual3: Null<Int> = null;
                    var var220: Bool;
                    if (zzShiftGen3 != null) {
                        var220 = levelFlagsProps2.genFlags & 1 << cast(zzShiftGen3, Int) != 0;
                    } else {
                        if (zzShiftLoot3 != null) {
                            var220 = levelFlagsProps2.lootFlags & 1 << cast(zzShiftLoot3, Int) != 0;
                        } else {
                            if (zzShiftGameplay3 != null) {
                                var220 = levelFlagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay3, Int) != 0;
                            } else {
                                if (var51 != null) {
                                    var220 = levelFlagsProps2.metaFlags & 1 << cast(var51, Int) != 0;
                                } else {
                                    var220 = zzShiftVisual3 == null || levelFlagsProps2.visualFlags & 1 << cast(zzShiftVisual3, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var220) {
                        this.curSelect.special = this.specialLevelObjects.length - 1;
                    }
                    this.baseSelect.column = this.curSelect.column;
                    this.baseSelect.row = this.curSelect.row;
                    this.baseSelect.special = this.curSelect.special;
                }
            }
            if (maxY < rowY) {
                maxY = rowY;
            }
            if (objects.length > 0) {
                for (object in objects) {
                    var offsetY: Int;
                    offsetY = Std.int(this.get_rowGap() * (nonSpecialLevelCount - 1) * 0.5);
                    if (object.name == "PrisonDepths") {
                        var var275: Float;
                        var275 = -this.get_bannerHeight() * 0.5;
                        object.posChanged = true;
                        object.y = var275;
                        offsetY = this.get_colOffsetY() * 2;
                    } else {
                        if (object.name == "PrisonCorrupt") {
                            var var288: Float;
                            var288 = 2 * this.get_rowGap() - this.get_bannerHeight() * 0.5;
                            object.posChanged = true;
                            object.y = var288;
                            offsetY = this.get_colOffsetY() * 2;
                        } else {
                            if (object.name == "Astrolab") {
                                var var299: Float;
                                var299 = -this.get_bannerHeight() * 0.5;
                                object.posChanged = true;
                                object.y = var299;
                                offsetY = this.get_colOffsetY();
                            }
                        }
                    }
                    object.posChanged = true;
                    object.y -= offsetY;
                }
                this.levelObjects.push(objects);
                colX += this.get_columnGap();
            }
        }
        var size: { var height: Int; var width: Int; } = { width: colX + this.get_bannerWidth() + this.get_baseX() - this.get_columnGap(), height: maxY + this.get_rowGap() };
        size = this.drawSpecialCards(size);
        return size;
    }

    public function drawSpecialCards(size: { var height: Int; var width: Int; }): { var height: Int; var width: Int; } {
        size = this.drawBankCard(size);
        return size;
    }

    public function draw(container: h2d.Layers, innerWidth: Int, force: Bool = false): { var height: Int; var width: Int; } {
        var newscale: Float = innerWidth / 2176.0;
        if (force || this.scale != newscale || this.container != container) {
            container.removeChildren();
            for (col in this.levelObjects) {
                col.splice(0, col.length);
            }
            var levelObjects2 = this.levelObjects;
            levelObjects2.splice(0, levelObjects2.length);
            this.container = container;
            this.scale = newscale;
            this.totalSize = this.drawLevelCards();
            container.addChildAt(this.currentPathContainer, 1);
            this.drawCurrentPath();
            container.addChildAt(this.lineContainer, 2);
            container.addChildAt(this.specialFrameContainer, 3);
            this.drawConnections();
            var dlcLockIcon2: HSprite = this.dlcLockIcon;
            var var36: Float = this.scale * 4.0;
            dlcLockIcon2.posChanged = true;
            dlcLockIcon2.scaleX = var36;
            dlcLockIcon2.posChanged = true;
            dlcLockIcon2.scaleY = var36;
            container.addChildAt(this.dlcLock, 2);
            this.dlcLock.set_visible(false);
        }
        return this.totalSize;
    }
}
