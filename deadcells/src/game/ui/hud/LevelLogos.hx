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
        var canLevelBeDisplayed = WorldMap.canLevelBeDisplayed;
        var levels: Array<Rows.LevelRow2> = ([] : Array<Rows.LevelRow2>);
        for (item in (cast (cast (Data.level.all)) : Array<Rows.LevelRow2>)) {
            if (canLevelBeDisplayed(item)) {
                levels.push(item);
            }
        }
        var validLevels: Array<Rows.LevelRow2> = levels;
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
            var levelId = level_.id;
            levelPixels = this.getLevelBannerPixels(levelId);
            if (levelPixels != null) {
                if (i != 0 && i % (LevelLogos.TEXTURE_COLUMN_COUNT : Int) == 0) {
                    yOffset++;
                }
                levelPixels = levelPixels.sub(Std.int(LevelCard.CARD_MAX_WIDTH / 2.0), 0, LevelCard.CARD_MAX_WIDTH, LevelCard.CARD_MAX_HEIGHT);
                var xTextureCoordinate = LevelCard.CARD_MAX_WIDTH * i % (LevelLogos.TEXTURE_COLUMN_COUNT : Int);
                var yTextureCoordinate = LevelCard.CARD_MAX_HEIGHT * yOffset;
                finalPixels.blit(xTextureCoordinate, yTextureCoordinate, levelPixels, 0, 0, LevelCard.CARD_MAX_WIDTH, LevelCard.CARD_MAX_HEIGHT);
                if (this.textureCoordinateByLevelKind.exists(levelId)) {
                    var textureCoordinate = { x: xTextureCoordinate, y: yTextureCoordinate };
                    this.textureCoordinateByLevelKind.set(levelId, textureCoordinate);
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
            var loadedImage: hxd.res.Image = (cast Type.createInstance(hxd.res.Image, [hxd.Res.load(texturePath).entry]) : hxd.res.Image);
            return loadedImage.getPixels(hxd.PixelFormat.RGBA, null);
        }
        tool.log.LogUtils.logError("Could not find texture at location : " + texturePath + ".", cast { fileName: "src/ui/hud/LevelLogos.hx", lineNumber: 92, className: "ui.hud.LevelLogos", methodName: "getLevelBannerPixels" });
        return null;
    }
}
