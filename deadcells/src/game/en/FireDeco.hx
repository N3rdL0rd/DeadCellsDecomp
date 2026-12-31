// This file has been completely decompiled.
package en;

import level.LevelDisp;
import level.LevelTypes.Marker;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import light.PointLight;
import shader.GradientHiLo;

class FireDeco extends en.LoreDeco {
    public var light: PointLight;

    public function new(lDisp: LevelDisp, m: Marker, casePosX: Int, casePosY: Int, xr: Float, yr: Float, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = true) {
        super(lDisp, m, casePosX, casePosY, xr, yr, setFlags, abortFlags, onBounds, _templateFlip, dir, ratio, reload);
        this.addLight();
    }

    public override function getAtlas(): SpriteLib {
        return Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
    }

    public override function addNormalMap(): Void {
    }

    public override function colorizeSprite(): Void {
        var darkColor: String = this.m.color;
        var lightColor: String = (this.m.color2 == null ? this.m.color : this.m.color2);
        var sprite: HSprite = this.sprite;
        if (darkColor.charAt(0) != "#") {
            throw "Missing # at the beginning";
        }
        var substr2: String = darkColor.substr(1, null);
        if (substr2.length != 6 && substr2.length != 8) {
            throw "Invalid color code length (should be 6 or 8)";
        }
        var parseInt2: Null<Int> = Std.parseInt("0x" + substr2);
        if (Math.isNaN(cast(parseInt2, Int))) {
            throw "Invalid color code " + substr2;
        }
        var parseInt: Int = cast(parseInt2, Int);
        if (lightColor.charAt(0) != "#") {
            throw "Missing # at the beginning";
        }
        var substr3: String = lightColor.substr(1, null);
        if (substr3.length != 6 && substr3.length != 8) {
            throw "Invalid color code length (should be 6 or 8)";
        }
        var parseInt3: Null<Int> = Std.parseInt("0x" + substr3);
        if (Math.isNaN(cast(parseInt3, Int))) {
            throw "Invalid color code " + substr3;
        }
        (cast sprite.addShader(new GradientHiLo(parseInt, cast(parseInt3, Int), null)) : GradientHiLo);
    }

    public function addLight(): Void {
        if (this.m.lightId == null) {
            return;
        }
        var spriteX: Float = this.sprite.x;
        var sprite: HSprite = this.sprite;
        var offset: h2d.col.IPoint;
        if (!sprite.destroyed && sprite.lib != null && sprite.groupName != null && sprite.frameData != null) {
            var frameData: FrameData = sprite.frameData;
            sprite.rawTile.setPosition(frameData.x, frameData.y);
            sprite.rawTile.setSize(frameData.wid, frameData.hei);
            var realX: Float = frameData.realX;
            var realY: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            offset = new h2d.col.IPoint();
            if (sprite.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite.pivot.coordX + realX);
                offset.y = -Std.int(sprite.pivot.coordY + realY);
            } else {
                if (sprite.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid * sprite.pivot.centerFactorX + realX);
                    offset.y = -Std.int(realHei * sprite.pivot.centerFactorY + realY);
                }
            }
        } else {
            var rawTileWidth: Float = sprite.rawTile.width;
            var rawTileHeight: Float = sprite.rawTile.height;
            offset = new h2d.col.IPoint();
            if (sprite.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite.pivot.coordX);
                offset.y = -Std.int(sprite.pivot.coordY);
            } else {
                if (sprite.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth * sprite.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight * sprite.pivot.centerFactorY);
                }
            }
        }
        sprite.rawTile.dx = offset.x;
        sprite.rawTile.dy = offset.y;
        var value: Float = spriteX + sprite.rawTile.width / 2.0;
        var sprite2: HSprite = this.sprite;
        if (!sprite2.destroyed && sprite2.lib != null && sprite2.groupName != null && sprite2.frameData != null) {
            var frameData2: FrameData = sprite2.frameData;
            sprite2.rawTile.setPosition(frameData2.x, frameData2.y);
            sprite2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            offset = new h2d.col.IPoint();
            if (sprite2.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite2.pivot.coordX + realX2);
                offset.y = -Std.int(sprite2.pivot.coordY + realY2);
            } else {
                if (sprite2.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid2 * sprite2.pivot.centerFactorX + realX2);
                    offset.y = -Std.int(realHei2 * sprite2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth2: Float = sprite2.rawTile.width;
            var rawTileHeight2: Float = sprite2.rawTile.height;
            offset = new h2d.col.IPoint();
            if (sprite2.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite2.pivot.coordX);
                offset.y = -Std.int(sprite2.pivot.coordY);
            } else {
                if (sprite2.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth2 * sprite2.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight2 * sprite2.pivot.centerFactorY);
                }
            }
        }
        sprite2.rawTile.dx = offset.x;
        sprite2.rawTile.dy = offset.y;
        var lightX: Float = value + sprite2.rawTile.dx;
        var spriteY: Float = this.sprite.y;
        var sprite3: HSprite = this.sprite;
        if (!sprite3.destroyed && sprite3.lib != null && sprite3.groupName != null && sprite3.frameData != null) {
            var frameData3: FrameData = sprite3.frameData;
            sprite3.rawTile.setPosition(frameData3.x, frameData3.y);
            sprite3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            offset = new h2d.col.IPoint();
            if (sprite3.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite3.pivot.coordX + realX3);
                offset.y = -Std.int(sprite3.pivot.coordY + realY3);
            } else {
                if (sprite3.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid3 * sprite3.pivot.centerFactorX + realX3);
                    offset.y = -Std.int(realHei3 * sprite3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth3: Float = sprite3.rawTile.width;
            var rawTileHeight3: Float = sprite3.rawTile.height;
            offset = new h2d.col.IPoint();
            if (sprite3.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite3.pivot.coordX);
                offset.y = -Std.int(sprite3.pivot.coordY);
            } else {
                if (sprite3.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth3 * sprite3.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight3 * sprite3.pivot.centerFactorY);
                }
            }
        }
        sprite3.rawTile.dx = offset.x;
        sprite3.rawTile.dy = offset.y;
        var value2: Float = spriteY + sprite3.rawTile.height / 2.0;
        var sprite4: HSprite = this.sprite;
        if (!sprite4.destroyed && sprite4.lib != null && sprite4.groupName != null && sprite4.frameData != null) {
            var frameData4: FrameData = sprite4.frameData;
            sprite4.rawTile.setPosition(frameData4.x, frameData4.y);
            sprite4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            offset = new h2d.col.IPoint();
            if (sprite4.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite4.pivot.coordX + realX4);
                offset.y = -Std.int(sprite4.pivot.coordY + realY4);
            } else {
                if (sprite4.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid4 * sprite4.pivot.centerFactorX + realX4);
                    offset.y = -Std.int(realHei4 * sprite4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth4: Float = sprite4.rawTile.width;
            var rawTileHeight4: Float = sprite4.rawTile.height;
            offset = new h2d.col.IPoint();
            if (sprite4.pivot.isUsingCoord()) {
                offset.x = -Std.int(sprite4.pivot.coordX);
                offset.y = -Std.int(sprite4.pivot.coordY);
            } else {
                if (sprite4.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth4 * sprite4.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight4 * sprite4.pivot.centerFactorY);
                }
            }
        }
        sprite4.rawTile.dx = offset.x;
        sprite4.rawTile.dy = offset.y;
        var lightY: Float = value2 + sprite4.rawTile.dy;
        this.light = this.lDisp.addDecoLight(lightX, lightY, this.m.lightId);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.light != null) {
            var light2: PointLight = this.light;
            if (light2 != null && light2.parent != null) {
                light2.parent.removeChild(light2);
            }
        }
    }
}
