// This file has been completely decompiled.
package libs.heaps;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import shader.NormalMap;

class MultiTileObject_libs_heaps_slib_HSpriteBatch {
    public var spriteLibs: Array<SpriteLib>;
    public var objectsByTextureId: haxe.ds.IntMap<Dynamic>;

    public function new(libs_: Array<SpriteLib>, parent: h2d.Object<Dynamic>) {
        this.spriteLibs = libs_;
        this.objectsByTextureId = new haxe.ds.IntMap<Dynamic>();
        for (spriteLib in this.spriteLibs) {
            this.initObjects(spriteLib.pages, spriteLib.normalPages, parent);
        }
    }

    public function getObjects(): { function hasNext(): Bool; function next(): HSpriteBatch; } {
        return (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
    }

    public function getObjectFromTile(tile: h2d.Tile): HSpriteBatch {
        var objectsByTextureId2: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var textureId: Int = tile.innerTex.id;
        if ((cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).exists(textureId)) {
            objectsByTextureId2 = this.objectsByTextureId;
        } else {
            tool.log.LogUtils.logError("No object found with texture name " + tile.innerTex.name, cast { fileName: "libs/heaps/MultiTileObject.hx", lineNumber: 33, className: "libs.heaps.MultiTileObject", methodName: "getObjectFromTile" });
            return null;
        }
        return objectsByTextureId2.get(textureId);
    }

    public function remove(): Void {
        var object1: HSpriteBatch;
        var object: { function hasNext(): Bool; function next(): HSpriteBatch; } = (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
        while (object.hasNext()) {
            object1 = object.next();
            if (object1 != null && object1 != null && object1.parent != null) {
                object1.parent.removeChild(object1);
            }
        }
    }

    public function setBlendMode(blendMode: h2d.BlendMode): Void {
        var object: { function hasNext(): Bool; function next(): HSpriteBatch; } = (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
        while (object.hasNext()) {
            var object1: HSpriteBatch = object.next();
            object1.blendMode = blendMode;
        }
    }

    public function initObjects(tiles: Array<h2d.Tile>, normalTiles: Array<h2d.Tile>, parent: h2d.Object<Dynamic>): Void {
        var var29: Int;
        var tilesLength: Int;
        var var16: h2d.Tile;
        var tile: h2d.Tile;
        var object: HSpriteBatch;
        if (tiles != null && tiles.length != 0) {
            var29 = 0;
            tilesLength = tiles.length;
        } else {
            tool.log.LogUtils.logWarning("Try to create multi tile objects from empty tile collection.", cast { fileName: "libs/heaps/MultiTileObject.hx", lineNumber: 98, className: "libs.heaps.MultiTileObject", methodName: "initObjects" });
            return;
        }
        for (i in var29...tilesLength) {
            var16 = tiles[i];
            tile = var16;
            if (tile != null) {
                object = new HSpriteBatch(var16, parent);
                object.blendMode = h2d.BlendMode.None;
                if (normalTiles != null && i < normalTiles.length && normalTiles[i] != null) {
                    (cast object.addShader(new NormalMap(normalTiles[i].innerTex)) : NormalMap);
                }
                (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).set(tile.innerTex.id, object);
            }
        }
    }
}

class MultiTileObject_h2d_TileGroup {
    public var spriteLibs: Array<SpriteLib>;
    public var objectsByTextureId: haxe.ds.IntMap<Dynamic>;

    public function new(libs_: Array<SpriteLib>, parent: h2d.Object<Dynamic>) {
        this.spriteLibs = libs_;
        this.objectsByTextureId = new haxe.ds.IntMap<Dynamic>();
        for (spriteLib in this.spriteLibs) {
            this.initObjects(spriteLib.pages, spriteLib.normalPages, parent);
        }
    }

    public function getObjectFromTile(tile: h2d.Tile): h2d.TileGroup {
        var objectsByTextureId2: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var textureId: Int = tile.innerTex.id;
        if ((cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).exists(textureId)) {
            objectsByTextureId2 = this.objectsByTextureId;
        } else {
            tool.log.LogUtils.logError("No object found with texture name " + tile.innerTex.name, cast { fileName: "libs/heaps/MultiTileObject.hx", lineNumber: 33, className: "libs.heaps.MultiTileObject", methodName: "getObjectFromTile" });
            return null;
        }
        return objectsByTextureId2.get(textureId);
    }

    public function addShader(shader_: hxsl.Shader): Void {
        var object: { function hasNext(): Bool; function next(): h2d.TileGroup; } = (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
        while (object.hasNext()) {
            var object1: h2d.TileGroup = object.next();
            object1.addShader(shader_);
        }
    }

    public function setBlendMode(blendMode: h2d.BlendMode): Void {
        var object: { function hasNext(): Bool; function next(): h2d.TileGroup; } = (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
        while (object.hasNext()) {
            var object1: h2d.TileGroup = object.next();
            object1.blendMode = blendMode;
        }
    }

    public function setAlpha(alphaValue: Float): Void {
        var object: { function hasNext(): Bool; function next(): h2d.TileGroup; } = (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
        while (object.hasNext()) {
            var object1: h2d.TileGroup = object.next();
            object1.alpha = alphaValue;
        }
    }

    public function setVisibility(isVisible: Bool): Void {
        var object: { function hasNext(): Bool; function next(): h2d.TileGroup; } = (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).iterator();
        while (object.hasNext()) {
            var object1: h2d.TileGroup = object.next();
            object1.set_visible(isVisible);
        }
    }

    public function initObjects(tiles: Array<h2d.Tile>, normalTiles: Array<h2d.Tile>, parent: h2d.Object<Dynamic>): Void {
        var var29: Int;
        var tilesLength: Int;
        var var16: h2d.Tile;
        var tile: h2d.Tile;
        var object: h2d.TileGroup;
        if (tiles != null && tiles.length != 0) {
            var29 = 0;
            tilesLength = tiles.length;
        } else {
            tool.log.LogUtils.logWarning("Try to create multi tile objects from empty tile collection.", cast { fileName: "libs/heaps/MultiTileObject.hx", lineNumber: 98, className: "libs.heaps.MultiTileObject", methodName: "initObjects" });
            return;
        }
        for (i in var29...tilesLength) {
            var16 = tiles[i];
            tile = var16;
            if (tile != null) {
                object = new h2d.TileGroup(var16, parent);
                object.blendMode = h2d.BlendMode.None;
                if (normalTiles != null && i < normalTiles.length && normalTiles[i] != null) {
                    (cast object.addShader(new NormalMap(normalTiles[i].innerTex)) : NormalMap);
                }
                (cast this.objectsByTextureId : haxe.Constraints.IMap<Dynamic, Dynamic>).set(tile.innerTex.id, object);
            }
        }
    }
}
