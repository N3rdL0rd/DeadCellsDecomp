// This file has been completely decompiled.
package en.inter;

import cine.ClassicDiscreetDoor;
import level.GameplayMod;
import level.LevelMap;
import level.Platform;
import level.Room;
import ui.Confirmation;
import ui.HUD;
import ui.LightTip;
import ui.ModalPopUp;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import steam.Api;
class Exit extends en.Interactive {
    public static var __eclids: Array<Int> = [52268, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Exit);

    public var destLevel: String;
    public var destName: String;
    public var destColor: Null<Int>;
    public var locked: Bool;
    public var twitchIcon: HSprite;
    public var aboveIcon: h2d.Bitmap;
    public var explorationIncentive: Bool;
    public var cursed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>) {
        var var15: LevelMap;
        var var43: Bool;
        var pf2: Platform;
        var var84: Int;
        var pf: Platform;
        var var28: Bool;
        this.cursed = false;
        this.explorationIncentive = false;
        super(lvl, x, y);
        super.disableAllPhysics();
        this.locked = false;
        this.destLevel = destLevel;
        this.destName = _destName;
        this.destColor = _destColor;
        this.activationPriority = 1.0;
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.map;
        }
        var var17: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var15.infos.flagsProps;
        if (null != null) {
            var43 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var43 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var17 != null) {
                    var43 = infosFlagsProps.gameplayFlags & 1 << cast(var17, Int) != 0;
                } else {
                    if (null != null) {
                        var43 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var43 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var43 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var15.infos.group != 3 && var15.infos.group != 1) {
            if (super.get_pf() != null) {
                pf2 = super.get_pf();
                var84 = pf2.left + pf2.wid - 1 - this.cx;
                pf = super.get_pf();
                var28 = var84 > this.cx - pf.left;
            } else {
                var28 = true;
            }
            var lDir: Int = (var28 ? 1 : -1);
            var var32: Null<Bool> = true;
            if (var32 == null) {
                var32 = false;
            }
            (new en.inter.DarknessRemover(lvl, this.cx + 3 * lDir, this.cy, cast 5, var32)).init();
        }
    }

    public override function initGfx(): Void {
        var dest: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var37: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var destLevelData: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var game2: pr.Game;
        var data2: tool.GameData;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var tile: h2d.Tile;
        super.initGfx();
        if (this.destLevel == null) {
            dest = null;
        } else {
            var get3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
            if ((get3 : Data.Level).transitionTo != null) {
                var37 = (get3 : Data.Level).transitionTo;
            } else {
                var37 = get3;
            }
            dest = var37;
        }
        if (dest != null && this.destColor == null) {
            this.destColor = dest.props.doorColor;
        }
        if (dest != null && dest.id == "T_Bank" && (cast Data.level.byId.get(this._level.map.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor != null) {
            this.destColor = (cast Data.level.byId.get(this._level.map.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor;
        }
        var lightTip: LightTip = null;
        if (this.destLevel != null && this.destLevel != "IllegalLevel" && this.permanentLT == null) {
            lightTip = super.setPermanentLightTip(this.getDestName(), 16775057, Direction.Up);
        }
        if (this.destLevel != null) {
            var destHasBonusIncentive: Bool = this._level.game.data.isLevelIncentivized(this.destLevel);
            if (!destHasBonusIncentive) {
                destLevelData = Data.level.byId.get(this.destLevel);
                if (destLevelData.nextLevels != null) {
                    for (next in destLevelData.nextLevels) {
                        game2 = this._level.game;
                        data2 = game2.data;
                        if (game2.data.isLevelIncentivized(next.level)) {
                            destHasBonusIncentive = true;
                            break;
                        }
                    }
                }
            }
            if (destHasBonusIncentive) {
                this.explorationIncentive = true;
                get2 = Data.truelle.byId.get("CellBonusIncentiveRatio");
                tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                this.setAboveIcon(tile);
            }
        }
        if (this._level.game.nextCursedLevels.indexOf(this.getDestBasedOnNextLevels(), null) != -1) {
            this.cursed = true;
            var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
            this.setAboveIcon(tile);
        }
    }

    public function setAboveIcon(tile: h2d.Tile): Void {
        this._level.scroller.removeChild(this.aboveIcon);
        tile.dx = -Std.int(0.5 * tile.width);
        tile.dy = -Std.int(0.5 * tile.height);
        var spr: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        this.aboveIcon = new h2d.Bitmap(tile, spr);
        var aboveIcon2: h2d.Bitmap = this.aboveIcon;
        var headX: Float = super.get_headX();
        var headY: Float = super.get_headY();
        aboveIcon2.posChanged = true;
        aboveIcon2.x = headX;
        aboveIcon2.posChanged = true;
        aboveIcon2.y = headY;
        this._level.scroller.addChildAt(this.aboveIcon, Const.DP_ROOM_FRONT);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.twitchIcon != null) {
            var twitchIcon2: HSprite = this.twitchIcon;
            if (twitchIcon2 != null && twitchIcon2.parent != null) {
                twitchIcon2.parent.removeChild(twitchIcon2);
            }
            this.twitchIcon = null;
        }
        if (this.aboveIcon != null) {
            var aboveIcon2: h2d.Bitmap = this.aboveIcon;
            if (aboveIcon2 != null && aboveIcon2.parent != null) {
                aboveIcon2.parent.removeChild(aboveIcon2);
            }
            this.aboveIcon = null;
        }
    }

    public function close(delayMs: Int = 1200, offsetMs: Int = 0): Void {
    }

    public function lock(): Void {
        this.locked = true;
    }

    public function getDestBasedOnNextLevels(): String {
        var var11: { var gates: Int; var level: String; };
        if (this.destLevel == null) {
            return null;
        }
        var inf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
        if (inf.group == 1) {
            if (inf.nextLevels == null) {
                return null;
            }
            if (inf.nextLevels.length == 1) {
                var11 = inf.nextLevels[0];
            } else {
                return null;
            }
            return (var11 : Data.Level_nextLevels).level.id;
        }
        return this.destLevel;
    }

    public function getDestName(): String {
        var var3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var35: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var21: Bool;
        var var29: Bool;
        var var91: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var98: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        if (this.destLevel == null) {
            return null;
        }
        if (this.destLevel == null) {
            var3 = null;
        } else {
            var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
            if ((get2 : Data.Level).transitionTo != null) {
                var35 = (get2 : Data.Level).transitionTo;
            } else {
                var35 = get2;
            }
            var3 = var35;
        }
        if (var3.id == "ModedLevel" && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var var16: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
        if (null != null) {
            var21 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var21 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var21 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var16 != null) {
                        var21 = infosFlagsProps.metaFlags & 1 << cast(var16, Int) != 0;
                    } else {
                        var21 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var21) {
            var var24: Array<Room> = ([] : Array<Room>);
            for (var28 in this._level.map.rooms) {
                if (var28.rType == "Exit") {
                    var24.push(var28);
                }
            }
            var29 = var24.length <= 1;
        } else {
            var29 = false;
        }
        if (var29) {
            return GetText.inlineL113(Lang.t, "Next level", null);
        }
        var langT: GetText = Lang.t;
        if (this.destLevel == null) {
            var91 = null;
        } else {
            var get3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
            if ((get3 : Data.Level).transitionTo != null) {
                var98 = (get3 : Data.Level).transitionTo;
            } else {
                var98 = get3;
            }
            var91 = var98;
        }
        return langT.get(var91.name, null);
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.destLevel != null) {
            HUD.ME.minimap.track(this, 16744448, "minimapExit2", null, null, null, this.getDestName(), null);
        } else {
            HUD.ME.minimap.track(this, 16744448, "minimapStart", null, null, null, null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var5: LevelMap;
        var var30: LevelMap;
        var byCx: Int;
        var var32: Int;
        var byYr: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var56: LevelMap;
        var var58: Int;
        var var59: Int;
        var var89: Bool;
        if (super.canBeActivated(by) && this.destLevel != null) {
            if (by._level != null) {
                if (by._level == null) {
                    var5 = null;
                } else {
                    var5 = by._level.map;
                }
                if (var5 != null) {
                    if (by._level == null) {
                        var30 = null;
                    } else {
                        var30 = by._level.map;
                    }
                    byCx = by.cx;
                    var32 = by.cy + 1;
                    if (byCx < 0 || byCx >= var30.wid || var32 < 0 || var32 >= var30.hei || var30.collisions[byCx + var32 * var30.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var10 = null;
                        } else {
                            var10 = by._level.map;
                        }
                        groundYr = var10.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var56 = null;
                                } else {
                                    var56 = by._level.map;
                                }
                                var58 = by.cx;
                                var59 = by.cy;
                                var20 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var56 = null;
                            } else {
                                var56 = by._level.map;
                            }
                            var58 = by.cx;
                            var59 = by.cy;
                            var20 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20 && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo")) {
            var89 = this._level.game.isBossRush() && this._level.map.id != "BossRushHUB" && this._level.game.bossRush.hasBossRemaining(null);
        } else {
            return false;
        }
        return !var89;
    }

    public override function onFocus(): Void {
        if (this.destLevel == null) {
            return;
        }
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Sortir", null), null, null);
        if (this.explorationIncentive && this._level.game.user.tutorial.dones.get("explorationBonusIncentive") != true) {
            var msgBox: ModalPopUp = new ModalPopUp(true, null);
            msgBox.text(GetText.inlineL113(Lang.t, "Incentivized biomes || Incentive door desc", null), 16774541, true);
            var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("ExplorationBonusIncentiveLevelRand");
            msgBox.icon(Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
            msgBox.text("", null);
            msgBox.text(GetText.inlineL113(Lang.t, "You have visited this next biome way less than the other available from the current one.", null), null);
            msgBox.text(GetText.inlineL113(Lang.t, "Visiting it will provide a bonus to cells and gold drop.", null), null);
            this._level.game.user.tutorial.complete("explorationBonusIncentive", true);
        }
        if (this.cursed && this._level.game.user.tutorial.dones.get("seenCursedLevel") != true) {
            var msgBox1: ModalPopUp = new ModalPopUp(true, null);
            msgBox1.text(GetText.inlineL113(Lang.t, "U35_CURSED_LEVEL_POPUP_TITLE - Cursed Level", null), 16774541, true);
            var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            msgBox1.icon(Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size));
            msgBox1.text("", null);
            msgBox1.text(GetText.inlineL113(Lang.t, "U35_CURSED_LEVEL_POPUP_LINE1 - This level is cursed!", null), null);
            msgBox1.text(GetText.inlineL113(Lang.t, "U35_CURSED_LEVEL_POPUP_LINE2 - Cursed mobs will appear in it.", null), null);
            this._level.game.user.tutorial.complete("seenCursedLevel", true);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var count: Float;
        var typeof2: Type.ValueType;
        var var36: String;
        var var26: Array<Float>;
        var var93: Float;
        var var30: Float;
        var var103: Float;
        var var115: Float;
        var var128: Float;
        var var146: Float;
        var var162: Float;
        var var170: Float;
        var var206: Int;
        var var207: Int;
        var var247: Bool;
        var get2: String;
        var get3: String;
        var var255: pr.Game;
        var var263: Bool;
        var dataGameTimePerLevel: Array<{ var id: String; var t: Float; }>;
        var lastMainLevel: { var id: String; var t: Float; };
        var lastMainLevelInfo: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var291: Float;
        var var75: User;
        var userStatsIncentivizedBiomesStats: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var lLevel: String;
        var var312: User;
        var var321: Float;
        super.onActivate(by, lp);
        if (by.inventory.hasItem("ASP_Damned")) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("ASP_Damned");
            var propsCount: Null<Int> = inf.props.count;
            if (propsCount == null) {
                count = 0.0;
            } else {
                typeof2 = Type.typeof(propsCount);
                switch (typeof2) {
                    case TInt, TFloat:
                        count = cast(propsCount, Float);
                    case TBool:
                        count = (cast(propsCount, Bool) == true ? 1.0 : 0.0);
                    case TClass(var23):
                        if (var23 != hl.types.ArrayBase) {
                            if (var23 != String) {
                                count = 0.0;
                            } else {
                                if (propsCount == null) {
                                    var36 = null;
                                } else {
                                    var36 = Std.string(propsCount);
                                }
                                count = cast(Std.parseInt("0x" + var36.substr(1, 999)), Int);
                            }
                        } else {
                            var26 = cast cast propsCount;
                            if (var26.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var93 = var26[0];
                                    if (null == null) {
                                        var30 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var103 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var103;
                                        var30 = 0.9 + ((Std.int(var103) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var115 = var93 * var30;
                                    if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                                        var128 = Std.int((var115 > 0.0 ? var115 + 0.5 : (var115 < 0.0 ? var115 - 0.5 : 0.0)));
                                    } else {
                                        var128 = var115;
                                    }
                                    count = var128;
                                } else {
                                    count = var26[0];
                                }
                            } else {
                                if (false) {
                                    count = (var26[0] + var26[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var146 = var26[0];
                                        count = var146 + Math.random() * (var26[1] - var146);
                                    } else {
                                        var162 = var26[0];
                                        var170 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var170;
                                        count = var162 + ((Std.int(var170) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var162);
                                    }
                                }
                            }
                        }
                    default:
                        count = 0.0;
                }
            }
            this._level.game.cursedChestsSpawnMul = Std.int(count);
        }
        var dlcId: String = (cast Data.level.byId.get(this.destLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).dlc;
        if (dlcId != null) {
            var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlcId);
            tool.DLC.installMaskCacheDirty = true;
            var var205: Bool = tool.DLC.installMaskCacheDirty;
            if (var205) {
                var206 = 0;
                var207 = 1;
                for (var49 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var49))) {
                        var206 = var206 | var207;
                    }
                    var207 = var207 << 1;
                }
                tool.DLC.installMask = var206;
                var205 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (enumFromCdbId) {
                case RiseOfTheGiant:
                    var205 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var205 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var205 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var205 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var205 = tool.DLC.installMask & 16 != 0;
            }
            if (var205) {
                var247 = true;
            } else {
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(enumFromCdbId) });
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var255 = pr.Game.ME;
                if (var255 != null && tool.DLC.canShowStore()) {
                    var255.modalPause();
                    new Confirmation(null, get2, () -> {
        var255.resume();
        tool.DLC.showStore(enumFromCdbId);
        return;
    }, () -> var255.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                var247 = false;
            }
            var263 = !var247;
        } else {
            var263 = false;
        }
        if (var263) {
            return;
        }
        if (this.locked) {
            this.launchClosedDoorCine(by);
        } else {
            if (this.destLevel != null) {
                if (this._level.map.infos.group == 1 && this._level.map.infos.nextLevels != null) {
                    dataGameTimePerLevel = cast this._level.game.data.gameTimePerLevel;
                    lastMainLevel = dataGameTimePerLevel[dataGameTimePerLevel.length - 1];
                    if (lastMainLevel != null) {
                        lastMainLevelInfo = Data.level.byId.get(lastMainLevel.id);
                        var291 = 0.1 / lastMainLevelInfo.nextLevels.length;
                        for (levelTransition in lastMainLevelInfo.nextLevels) {
                            if ((levelTransition : Data.Level_nextLevels).level.nextLevels == null) {
                                continue;
                            }
                            for (l in (levelTransition : Data.Level_nextLevels).level.nextLevels) {
                                if (this._level == null) {
                                    var75 = null;
                                } else {
                                    var75 = this._level.game.user;
                                }
                                userStatsIncentivizedBiomesStats = var75.userStats.incentivizedBiomesStats;
                                lLevel = l.level;
                                if (this._level == null) {
                                    var312 = null;
                                } else {
                                    var312 = this._level.game.user;
                                }
                                var321 = cast(var312.userStats.incentivizedBiomesStats.get(l.level), Float) + (l.level == this.destLevel ? var291 : -var291);
                                userStatsIncentivizedBiomesStats.set(lLevel, (var321 < 0.0 ? 0.0 : (var321 > 1.0 ? 1.0 : var321)));
                            }
                        }
                    }
                }
                by.cancelMainSkills(null);
                by.cancelVelocities();
                this.startExitCinematic(by);
            }
        }
    }

    public function launchClosedDoorCine(by: en.Hero): Void {
        new ClassicDiscreetDoor(by, this, null);
    }

    public function startExitCinematic(hero: en.Hero): Void {
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var var29: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var twitchIcon3: HSprite;
        var var47: Float;
        super.postUpdate();
        if (this.twitchIcon != null) {
            var twitchIcon2: HSprite = this.twitchIcon;
            var headX: Float = super.get_headX();
            var headY: Float = super.get_headY();
            twitchIcon2.posChanged = true;
            twitchIcon2.x = headX;
            twitchIcon2.posChanged = true;
            twitchIcon2.y = headY;
            var s: Float = 2.0;
            var cd2: tool.Cooldown = this.cd;
            var var25: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(895483904)) {
                var11 = true;
            } else {
                var29 = Math.ffloor(var25 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(895483904);
                if (get2 == null || var29 >= get2.frames || !false) {
                    if (var29 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var29;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(895483904, var29);
                            cd2.fastCheck.set(895483904, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            if (!var11) {
                twitchIcon3 = this.twitchIcon;
                var47 = s + 0.8;
                twitchIcon3.posChanged = true;
                twitchIcon3.scaleX = var47;
                twitchIcon3.posChanged = true;
                twitchIcon3.scaleY = var47;
            }
            var twitchIcon4: HSprite = this.twitchIcon;
            twitchIcon4.posChanged = true;
            var scaleX2: Float = twitchIcon4.scaleX;
            var var56: Float = (s - this.twitchIcon.scaleX) * 0.3;
            twitchIcon4.scaleX = scaleX2 + var56;
            var twitchIcon5: HSprite = this.twitchIcon;
            twitchIcon5.posChanged = true;
            var scaleY2: Float = twitchIcon5.scaleY;
            var var65: Float = (s - this.twitchIcon.scaleY) * 0.3;
            twitchIcon5.scaleY = scaleY2 + var65;
        }
        if (this.aboveIcon != null) {
            var aboveIcon2: h2d.Bitmap = this.aboveIcon;
            var var75: Float = super.get_headY() + 3.0 * Math.cos(pr.Game.ME.ftime * 0.05);
            aboveIcon2.posChanged = true;
            aboveIcon2.y = var75;
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Null<Int>;
        var var11: Null<Float>;
        var var12: Null<Float>;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var twitchIcon2: HSprite;
        var twitchIcon3: HSprite;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var33: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var116: LibGroup;
        var var38: FrameData;
        var twitchIcon4: HSprite;
        var pivot4: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var180: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var185: LibGroup;
        var var188: FrameData;
        var var57: Bool;
        var var247: Float;
        var var248: Float;
        var var255: Float;
        var var268: Float;
        var var61: Bool;
        var var283: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var301: Bool;
        super.fixedUpdate();
        if (this._level.game.data._twitchMode && this.destLevel != null) {
            if (this.twitchIcon == null && tool.vote.NextLevel.isRunning()) {
                var9 = 0;
                var11 = 0.5;
                var12 = 0.5;
                if (var12 == null) {
                    var12 = 0.0;
                }
                if (var11 == null) {
                    var11 = 0.0;
                }
                if (var9 == null) {
                    var9 = 0;
                }
                hSprite = new HSprite(Assets.gameElements, "ok", var9, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = cast(var11, Float);
                pivot2.centerFactorY = cast(var12, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                this.twitchIcon = hSprite;
                this._level.scroller.addChildAt(this.twitchIcon, Const.DP_CTX_UI);
            }
            if (this.twitchIcon != null && !tool.vote.NextLevel.isRunning()) {
                twitchIcon2 = this.twitchIcon;
                if (twitchIcon2 != null && twitchIcon2.parent != null) {
                    twitchIcon2.parent.removeChild(twitchIcon2);
                }
                this.twitchIcon = null;
            }
            if (this.twitchIcon != null) {
                if (tool.vote.NextLevel.isBestLevelId(this.destLevel)) {
                    twitchIcon3 = this.twitchIcon;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (twitchIcon3.allocated && twitchIcon3.lib != null) {
                            twitchIcon3.lib.removeChild(twitchIcon3);
                        }
                        twitchIcon3.lib = null;
                        if (twitchIcon3.allocated) {
                            twitchIcon3.lib.addChild(twitchIcon3);
                        }
                        if (twitchIcon3.pivot.isUndefined) {
                            pivot3 = twitchIcon3.pivot;
                            pivot3.centerFactorX = twitchIcon3.lib.defaultCenterX;
                            pivot3.centerFactorY = twitchIcon3.lib.defaultCenterY;
                            pivot3.usingFactor = true;
                            pivot3.isUndefined = false;
                        }
                    }
                    if (twitchIcon3.groupName != "ok") {
                        twitchIcon3.groupName = "ok";
                    }
                    if (!twitchIcon3.destroyed && twitchIcon3.lib != null && twitchIcon3.groupName != null) {
                        lib3 = twitchIcon3.lib;
                        groupName2 = twitchIcon3.groupName;
                        if (groupName2 == null) {
                            var33 = lib3.currentGroup;
                        } else {
                            var33 = lib3.groups.get(groupName2);
                        }
                        twitchIcon3.group = var33;
                        lib2 = twitchIcon3.lib;
                        groupName3 = twitchIcon3.groupName;
                        if (groupName3 == null) {
                            var116 = lib2.currentGroup;
                        } else {
                            var116 = lib2.groups.get(groupName3);
                        }
                        if (var116 == null) {
                            var38 = null;
                        } else {
                            var38 = var116.frames[0];
                        }
                        twitchIcon3.frameData = var38;
                        if (twitchIcon3.frameData == null) {
                            throw 'Unknown frame: ${twitchIcon3.groupName}(${0})';
                        }
                        if (twitchIcon3.rawTile == null) {
                            twitchIcon3.rawTile = twitchIcon3.lib.pages[twitchIcon3.frameData.page].clone();
                        } else {
                            twitchIcon3.rawTile.setTexture(twitchIcon3.lib.pages[twitchIcon3.frameData.page].innerTex);
                        }
                        if (twitchIcon3.lastPage != twitchIcon3.frameData.page && twitchIcon3.onPageChange != null) {
                            twitchIcon3.onPageChange();
                        }
                        twitchIcon3.lastPage = twitchIcon3.frameData.page;
                        twitchIcon3.setFrame(0);
                    } else {
                        twitchIcon3.setEmptyTexture();
                    }
                } else {
                    twitchIcon4 = this.twitchIcon;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (twitchIcon4.allocated && twitchIcon4.lib != null) {
                            twitchIcon4.lib.removeChild(twitchIcon4);
                        }
                        twitchIcon4.lib = null;
                        if (twitchIcon4.allocated) {
                            twitchIcon4.lib.addChild(twitchIcon4);
                        }
                        if (twitchIcon4.pivot.isUndefined) {
                            pivot4 = twitchIcon4.pivot;
                            pivot4.centerFactorX = twitchIcon4.lib.defaultCenterX;
                            pivot4.centerFactorY = twitchIcon4.lib.defaultCenterY;
                            pivot4.usingFactor = true;
                            pivot4.isUndefined = false;
                        }
                    }
                    if (twitchIcon4.groupName != "affectNoPower") {
                        twitchIcon4.groupName = "affectNoPower";
                    }
                    if (!twitchIcon4.destroyed && twitchIcon4.lib != null && twitchIcon4.groupName != null) {
                        lib4 = twitchIcon4.lib;
                        groupName4 = twitchIcon4.groupName;
                        if (groupName4 == null) {
                            var180 = lib4.currentGroup;
                        } else {
                            var180 = lib4.groups.get(groupName4);
                        }
                        twitchIcon4.group = var180;
                        lib5 = twitchIcon4.lib;
                        groupName5 = twitchIcon4.groupName;
                        if (groupName5 == null) {
                            var185 = lib5.currentGroup;
                        } else {
                            var185 = lib5.groups.get(groupName5);
                        }
                        if (var185 == null) {
                            var188 = null;
                        } else {
                            var188 = var185.frames[0];
                        }
                        twitchIcon4.frameData = var188;
                        if (twitchIcon4.frameData == null) {
                            throw 'Unknown frame: ${twitchIcon4.groupName}(${0})';
                        }
                        if (twitchIcon4.rawTile == null) {
                            twitchIcon4.rawTile = twitchIcon4.lib.pages[twitchIcon4.frameData.page].clone();
                        } else {
                            twitchIcon4.rawTile.setTexture(twitchIcon4.lib.pages[twitchIcon4.frameData.page].innerTex);
                        }
                        if (twitchIcon4.lastPage != twitchIcon4.frameData.page && twitchIcon4.onPageChange != null) {
                            twitchIcon4.onPageChange();
                        }
                        twitchIcon4.lastPage = twitchIcon4.frameData.page;
                        twitchIcon4.setFrame(0);
                    } else {
                        twitchIcon4.setEmptyTexture();
                    }
                }
            }
        }
        if (!this.locked && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null))) {
            var57 = false;
        } else {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var247 = 99999.0;
            } else {
                if (gameHero == null) {
                    var248 = 99999.0;
                } else {
                    var255 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var268 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var248 = var255 * var255 + var268 * var268;
                }
                var247 = Math.sqrt(var248);
            }
            var57 = var247 <= 10.0;
        }
        if (var57) {
            var cd2: tool.Cooldown = this.cd;
            var var276: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(901775360)) {
                var61 = true;
            } else {
                var283 = Math.ffloor(var276 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(901775360);
                if (get2 == null || var283 >= get2.frames || !false) {
                    if (var283 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var283;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(901775360, var283);
                            cd2.fastCheck.set(901775360, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var61 = false;
            }
            var301 = !var61;
        } else {
            var301 = false;
        }
        if (var301) {
            this.close();
        }
        if (!this.locked && this.destLevel != null) {
            super.setAffectS(31, 1.0, 0.0, null);
        }
        if (this.permanentLT != null) {
            this.permanentLT.offY = -40.0 * this._level.scroller.scaleY;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Exit.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Exit.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var destLevel2: String = this.destLevel;
        if (destLevel2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(destLevel2, null);
            var var19: Int = ofString2.length + 1;
            if (var19 >= 0 && var19 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var19;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var19);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var destName2: String = this.destName;
        if (destName2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(destName2, null);
            var var67: Int = ofString3.length + 1;
            if (var67 >= 0 && var67 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var67;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var67);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var var102: Int = (this.locked ? 1 : 0);
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
            (@:privateAccess out10.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out10.b);
        var pos8: Int = (@:privateAccess out10.pos);
        @:privateAccess out10.pos = pos8 + 1;
        b8[pos8] = var102;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("destLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("destName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("locked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Exit.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.explorationIncentive = false;
        this.cursed = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        var var8: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var12 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var12 - 1, null);
            __ctx.inPos += var12 - 1;
        }
        this.destLevel = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var27: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var29: Int = input3.get(inPos3);
        if (var29 == 128) {
            var29 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var29 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var29 - 1, null);
            __ctx.inPos += var29 - 1;
        }
        this.destName = var8;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.locked = input4.get(inPos4) != 0;
    }
}
