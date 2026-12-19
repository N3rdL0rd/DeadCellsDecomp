// This file has been completely decompiled.
package ui.hud;

import ui.LevelCard;
import ui.WorldMap;

class LevelLogos {
    public static var TEXTURE_COLUMN_COUNT: Int = 5;

    public var textureCoordinateByLevelKind: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var levelLogoTexture: h3d.mat.Texture;

    public function new() {
        this.levelLogoTexture = null;
        this.textureCoordinateByLevelKind = new haxe.ds.StringMap<Dynamic>();
        this.initLogoTexture();
    }

    public function getLevelLogo(levelId: String): h2d.Tile {
        if (this.levelLogoTexture == null) {
            tool.log.LogUtils.logError("Level logo texture has not been initialized.", cast { fileName: "src/ui/hud/LevelLogos.hx", lineNumber: 17, className: "ui.hud.LevelLogos", methodName: "getLevelLogo" });
            return null;
        }
        if (levelId != null && this.textureCoordinateByLevelKind.exists(levelId)) {
            var levelLogoCoordinate: { var x: Int; var y: Int; } = this.textureCoordinateByLevelKind.get(levelId);
            var levelLogoTile: h2d.Tile = h2d.Tile.fromTexture(this.levelLogoTexture);
            levelLogoTile.setPosition(levelLogoCoordinate.x, levelLogoCoordinate.y);
            levelLogoTile.setSize(LevelCard.CARD_MAX_WIDTH, LevelCard.CARD_MAX_HEIGHT);
            return levelLogoTile;
        }
        tool.log.LogUtils.logWarning("Level " + levelId + " is not part of valid levels.", cast { fileName: "src/ui/hud/LevelLogos.hx", lineNumber: 22, className: "ui.hud.LevelLogos", methodName: "getLevelLogo" });
        return null;
    }

    public function preventAutoDispose(): Void {
        this.levelLogoTexture.preventAutoDispose();
    }

    public function initLogoTexture(): Void {
        var columnCount: Int;
        var levelId: String;
        var sub2: hxd.Pixels;
        var xTextureCoordinate: Int;
        var yTextureCoordinate: Int;
        var var3: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = ([] : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>);
        for (var14 in (cast (cast (Data.level.all)) : Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }>)) {
            if (WorldMap.canLevelBeDisplayed(var14)) {
                var3.push(var14);
            }
        }
        var validLevels: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = var3;
        var i: Int = 0;
        var yOffset: Int = 0;
        var levelPixels: hxd.Pixels = null;
        var logoCount: Int = validLevels.length;
        if (logoCount < LevelLogos.TEXTURE_COLUMN_COUNT) {
            columnCount = logoCount;
        } else {
            columnCount = LevelLogos.TEXTURE_COLUMN_COUNT;
        }
        var rowCount: Int = Math.ceil(logoCount / LevelLogos.TEXTURE_COLUMN_COUNT);
        var finalPixels: hxd.Pixels = hxd.Pixels.alloc(LevelCard.CARD_MAX_WIDTH * columnCount, LevelCard.CARD_MAX_HEIGHT * rowCount, hxd.PixelFormat.RGBA);
        this.levelLogoTexture = new h3d.mat.Texture(LevelCard.CARD_MAX_WIDTH * columnCount, LevelCard.CARD_MAX_HEIGHT * rowCount, null, null, null);
        this.levelLogoTexture.setName("levelLogosTexture");
        for (level_ in validLevels) {
            levelId = level_.id;
            levelPixels = this.getLevelBannerPixels(levelId);
            if (levelPixels != null) {
                if (i != 0 && i % (LevelLogos.TEXTURE_COLUMN_COUNT : Int) == 0) {
                    yOffset++;
                }
                sub2 = levelPixels.sub(Std.int(LevelCard.CARD_MAX_WIDTH / 2.0), 0, LevelCard.CARD_MAX_WIDTH, LevelCard.CARD_MAX_HEIGHT);
                levelPixels = sub2;
                xTextureCoordinate = LevelCard.CARD_MAX_WIDTH * i % (LevelLogos.TEXTURE_COLUMN_COUNT : Int);
                yTextureCoordinate = LevelCard.CARD_MAX_HEIGHT * yOffset;
                finalPixels.blit(xTextureCoordinate, yTextureCoordinate, levelPixels, 0, 0, LevelCard.CARD_MAX_WIDTH, LevelCard.CARD_MAX_HEIGHT);
                if (this.textureCoordinateByLevelKind.exists(levelId)) {
                    this.textureCoordinateByLevelKind.set(levelId, { x: xTextureCoordinate, y: yTextureCoordinate });
                } else {
                    this.textureCoordinateByLevelKind.set(levelId, { x: xTextureCoordinate, y: yTextureCoordinate });
                }
                levelPixels.dispose();
            }
            i++;
        }
        this.levelLogoTexture.uploadPixels(finalPixels);
        finalPixels.dispose();
    }

    public function getLevelBannerPixels(levelId: String): hxd.Pixels {
        var texturePath: String = "textures/loadingScreens/" + levelId + ".png";
        if (hxd.Res.get_loader().exists(texturePath)) {
            var var8 = hxd.res.Image;
            var var10: hl.NativeArray<Dynamic> = new hl.NativeArray<Dynamic>(1);
            var load2: hxd.res.Any = hxd.Res.load(texturePath);
            var10[0] = load2.entry;
            var loadedImage: hxd.res.Image = (cast Type.createInstance(var8, cast hl.types.ArrayDyn.alloc((@:privateAccess (cast cast hl.types.ArrayObj.alloc(var10) : hl.types.ArrayDyn).array), true)) : hxd.res.Image);
            return loadedImage.getPixels(hxd.PixelFormat.RGBA, null);
        }
        tool.log.LogUtils.logError("Could not find texture at location : " + texturePath + ".", cast { fileName: "src/ui/hud/LevelLogos.hx", lineNumber: 92, className: "ui.hud.LevelLogos", methodName: "getLevelBannerPixels" });
        return null;
    }
}
