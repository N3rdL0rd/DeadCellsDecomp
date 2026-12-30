// This file has been completely decompiled.
package spine;

class HeapsTextureLoader implements spine.support.graphics.TextureLoader {
    public var _tile: h2d.Tile;

    public function new(path: String, tile: h2d.Tile) {
        if (path != null && tile == null) {
            tile = hxd.Res.load(path).toImage().toTile();
        }
        this._tile = tile;
    }

    public function loadPage(page: spine.support.graphics.TextureAtlas.AtlasPage, path: String): Void {
        var tile: h2d.Tile = this._tile;
        if (tile == null) {
            throw "Image not found with name: " + path;
        }
        page.rendererObject = tile;
        var tileWidth: Float = tile.width;
        page.width = Std.int(tileWidth);
        var tileHeight: Float = tile.height;
        page.height = Std.int(tileHeight);
    }

    public function loadRegion(region: spine.support.graphics.TextureAtlas.AtlasRegion): Void {
    }

    public function unloadPage(page: spine.support.graphics.TextureAtlas.AtlasPage): Void {
    }
}
