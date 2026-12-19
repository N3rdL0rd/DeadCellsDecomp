// This file has been completely decompiled.
package libs.heaps;

import libs.heaps.MultiTileObject.MultiTileObject_h2d_TileGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.TileFlipMode;

class StaticGeometryGroup extends MultiTileObject_h2d_TileGroup {
    public function new(libs_: Array<SpriteLib>, parent: h2d.Object<Dynamic>) {
        super(libs_, parent);
    }

    public function add(x: Int, y: Int, tile: h2d.Tile): Void {
        if (tile == null) {
            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 14, className: "libs.heaps.StaticGeometryGroup", methodName: "add" });
            return;
        }
        var tileGroup: h2d.TileGroup = super.getObjectFromTile(tile);
        if (tileGroup != null) {
            tileGroup.content.add(x, y, tileGroup.curColor.x, tileGroup.curColor.y, tileGroup.curColor.z, tileGroup.curColor.w, tile);
        }
    }

    public function getTileGroups(): { function hasNext(): Bool; function next(): h2d.TileGroup; } {
        return this.objectsByTextureId.iterator();
    }

    public function exists(spriteName: String, frame: Int, useNoBloodIfExist: Bool = false): Bool {
        for (spriteLib in this.spriteLibs) {
            if (useNoBloodIfExist) {
                var noBloodSpriteName: String;
                noBloodSpriteName = "" + spriteName + "_noblood";
                var zero: Int = 0;
                var var18: Bool;
                if (noBloodSpriteName != null && zero >= 0 && spriteLib.groups.exists(noBloodSpriteName)) {
                    var get2: LibGroup;
                    get2 = spriteLib.groups.get(noBloodSpriteName);
                    var18 = get2.frames.length > 0 && get2.frames[0] != null;
                } else {
                    var18 = false;
                }
                if (var18) {
                    return true;
                }
            }
            if (spriteName != null && frame >= 0 && spriteLib.groups.exists(spriteName) && frame < (spriteLib.groups.get(spriteName) : LibGroup).frames.length) {
                return true;
            }
        }
        return false;
    }

    public function getTile(spriteName: String, frame: Int, pivotX: Float = 0.0, pivotY: Float = 0.0, flipMode: Null<TileFlipMode> = TileFlipMode.None, useNoBloodIfExist: Bool = false): h2d.Tile {
        var var11: Int = 0;
        var spriteLibs2: Array<SpriteLib> = cast this.spriteLibs;
        while (var11 < spriteLibs2.length) {
            var length2: Int = spriteLibs2.length;
            var spriteLib: SpriteLib;
            spriteLib = spriteLibs2[var11];
            var11++;
            if (useNoBloodIfExist) {
                var noBloodSpriteName: String = "" + spriteName + "_noblood";

                var var25: Bool;
                if (noBloodSpriteName != null && 0 >= 0 && spriteLib.groups.exists(noBloodSpriteName)) {
                    var get2: LibGroup;
                    get2 = spriteLib.groups.get(noBloodSpriteName);
                    var25 = get2.frames.length > 0 && get2.frames[0] != null;
                } else {
                    var25 = false;
                }
                if (var25) {
                    return spriteLib.getTile(noBloodSpriteName, frame, pivotX, pivotY, flipMode);
                }
            }
            if (spriteName != null && frame >= 0 && spriteLib.groups.exists(spriteName) && frame < (spriteLib.groups.get(spriteName) : LibGroup).frames.length) {
                return spriteLib.getTile(spriteName, frame, pivotX, pivotY, flipMode);
            }
        }
        tool.log.LogUtils.logError('Could not find sprite $spriteName at frame $frame in sprite libs registered in static geometry group.', cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 87, className: "libs.heaps.StaticGeometryGroup", methodName: "getTile" });
        return null;
    }

    public function getTileRandom(spriteName: String, pivotX: Float = 0.0, pivotY: Float = 0.0, rndFunc: ((Int) -> Int), flipMode: TileFlipMode, useNoBloodIfExist: Bool = false): h2d.Tile {
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        for (spriteLib in this.spriteLibs) {
            if (useNoBloodIfExist) {
                var noBloodSpriteName: String;
                noBloodSpriteName = "" + spriteName + "_noblood";
                var zero: Int = 0;
                var var25: Bool;
                if (noBloodSpriteName != null && zero >= 0 && spriteLib.groups.exists(noBloodSpriteName)) {
                    var get2: LibGroup;
                    get2 = spriteLib.groups.get(noBloodSpriteName);
                    var25 = get2.frames.length > 0 && get2.frames[0] != null;
                } else {
                    var25 = false;
                }
                if (var25) {
                    return spriteLib.getTileRandom(noBloodSpriteName, pivotX, pivotY, rndFunc, flipMode);
                }
            }
            var zero: Int = 0;
            if (spriteName != null && zero >= 0 && spriteLib.groups.exists(spriteName) && (spriteLib.groups.get(spriteName) : LibGroup).frames.length > zero) {
                return spriteLib.getTileRandom(spriteName, pivotX, pivotY, rndFunc, flipMode);
            }
        }
        tool.log.LogUtils.logError("Could not find sprite " + spriteName + " in sprite libs registered in static geometry group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 134, className: "libs.heaps.StaticGeometryGroup", methodName: "getTileRandom" });
        return null;
    }

    public function getTileCount(): Int {
        var count: Int = 0;
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = this.objectsByTextureId.iterator();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            count += tileGroup1.count();
        }
        return count;
    }

    public function invalidate(): Void {
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = this.objectsByTextureId.iterator();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            tileGroup1.invalidate();
        }
    }

    public function clear(): Void {
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = this.objectsByTextureId.iterator();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            tileGroup1.clear();
        }
    }

    public function dispose(): Void {
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = this.objectsByTextureId.iterator();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup;
            tileGroup1 = tileGroup.next();
            if (tileGroup1 != null && tileGroup1.parent != null) {
                tileGroup1.parent.removeChild(tileGroup1);
            }
        }
    }
}
