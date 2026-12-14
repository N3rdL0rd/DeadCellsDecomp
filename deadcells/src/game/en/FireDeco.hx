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
        var lightColor: String;
        var darkColor: String = this.m.color;
        if (this.m.color2 == null) {
            lightColor = this.m.color;
        } else {
            lightColor = this.m.color2;
        }
        var sprite2: HSprite = this.sprite;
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
        var var35: Int = cast(parseInt2, Int);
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
        (cast sprite2.addShader(new GradientHiLo(var35, cast(parseInt3, Int), null)) : GradientHiLo);
    }

    public function addLight(): Void {
        var var17: h2d.col.IPoint;
        var var128: h2d.col.IPoint;
        var var218: h2d.col.IPoint;
        var var308: h2d.col.IPoint;
        if (this.m.lightId == null) {
            return;
        }
        var spriteX: Float = this.sprite.x;
        var sprite4: HSprite = this.sprite;
        if (!sprite4.destroyed && sprite4.lib != null && sprite4.groupName != null && sprite4.frameData != null) {
            var frameData2: FrameData = sprite4.frameData;
            sprite4.rawTile.setPosition(frameData2.x, frameData2.y);
            sprite4.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var17 = new h2d.col.IPoint();
            if (!sprite4.pivot.isUndefined && !sprite4.pivot.usingFactor) {
                var17.x = -Std.int(sprite4.pivot.coordX + realX2);
                var17.y = -Std.int(sprite4.pivot.coordY + realY2);
            } else {
                if (!sprite4.pivot.isUndefined && sprite4.pivot.usingFactor) {
                    var17.x = -Std.int(realWid2 * sprite4.pivot.centerFactorX + realX2);
                    var17.y = -Std.int(realHei2 * sprite4.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = sprite4.rawTile.width;
            var rawTileHeight: Float = sprite4.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (!sprite4.pivot.isUndefined && !sprite4.pivot.usingFactor) {
                var17.x = -Std.int(sprite4.pivot.coordX);
                var17.y = -Std.int(sprite4.pivot.coordY);
            } else {
                if (!sprite4.pivot.isUndefined && sprite4.pivot.usingFactor) {
                    var17.x = -Std.int(rawTileWidth * sprite4.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight * sprite4.pivot.centerFactorY);
                }
            }
        }
        sprite4.rawTile.dx = var17.x;
        sprite4.rawTile.dy = var17.y;
        var var108: Float = spriteX + sprite4.rawTile.width / 2.0;
        var sprite2: HSprite = this.sprite;
        if (!sprite2.destroyed && sprite2.lib != null && sprite2.groupName != null && sprite2.frameData != null) {
            var frameData3: FrameData = sprite2.frameData;
            sprite2.rawTile.setPosition(frameData3.x, frameData3.y);
            sprite2.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var128 = new h2d.col.IPoint();
            if (!sprite2.pivot.isUndefined && !sprite2.pivot.usingFactor) {
                var128.x = -Std.int(sprite2.pivot.coordX + realX3);
                var128.y = -Std.int(sprite2.pivot.coordY + realY3);
            } else {
                if (!sprite2.pivot.isUndefined && sprite2.pivot.usingFactor) {
                    var128.x = -Std.int(realWid3 * sprite2.pivot.centerFactorX + realX3);
                    var128.y = -Std.int(realHei3 * sprite2.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = sprite2.rawTile.width;
            var rawTileHeight2: Float = sprite2.rawTile.height;
            var128 = new h2d.col.IPoint();
            if (!sprite2.pivot.isUndefined && !sprite2.pivot.usingFactor) {
                var128.x = -Std.int(sprite2.pivot.coordX);
                var128.y = -Std.int(sprite2.pivot.coordY);
            } else {
                if (!sprite2.pivot.isUndefined && sprite2.pivot.usingFactor) {
                    var128.x = -Std.int(rawTileWidth2 * sprite2.pivot.centerFactorX);
                    var128.y = -Std.int(rawTileHeight2 * sprite2.pivot.centerFactorY);
                }
            }
        }
        sprite2.rawTile.dx = var128.x;
        sprite2.rawTile.dy = var128.y;
        var lightX: Float = var108 + sprite2.rawTile.dx;
        var spriteY: Float = this.sprite.y;
        var sprite5: HSprite = this.sprite;
        if (!sprite5.destroyed && sprite5.lib != null && sprite5.groupName != null && sprite5.frameData != null) {
            var frameData4: FrameData = sprite5.frameData;
            sprite5.rawTile.setPosition(frameData4.x, frameData4.y);
            sprite5.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var218 = new h2d.col.IPoint();
            if (!sprite5.pivot.isUndefined && !sprite5.pivot.usingFactor) {
                var218.x = -Std.int(sprite5.pivot.coordX + realX4);
                var218.y = -Std.int(sprite5.pivot.coordY + realY4);
            } else {
                if (!sprite5.pivot.isUndefined && sprite5.pivot.usingFactor) {
                    var218.x = -Std.int(realWid4 * sprite5.pivot.centerFactorX + realX4);
                    var218.y = -Std.int(realHei4 * sprite5.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = sprite5.rawTile.width;
            var rawTileHeight3: Float = sprite5.rawTile.height;
            var218 = new h2d.col.IPoint();
            if (!sprite5.pivot.isUndefined && !sprite5.pivot.usingFactor) {
                var218.x = -Std.int(sprite5.pivot.coordX);
                var218.y = -Std.int(sprite5.pivot.coordY);
            } else {
                if (!sprite5.pivot.isUndefined && sprite5.pivot.usingFactor) {
                    var218.x = -Std.int(rawTileWidth3 * sprite5.pivot.centerFactorX);
                    var218.y = -Std.int(rawTileHeight3 * sprite5.pivot.centerFactorY);
                }
            }
        }
        sprite5.rawTile.dx = var218.x;
        sprite5.rawTile.dy = var218.y;
        var var288: Float = spriteY + sprite5.rawTile.height / 2.0;
        var sprite3: HSprite = this.sprite;
        if (!sprite3.destroyed && sprite3.lib != null && sprite3.groupName != null && sprite3.frameData != null) {
            var frameData5: FrameData = sprite3.frameData;
            sprite3.rawTile.setPosition(frameData5.x, frameData5.y);
            sprite3.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var308 = new h2d.col.IPoint();
            if (!sprite3.pivot.isUndefined && !sprite3.pivot.usingFactor) {
                var308.x = -Std.int(sprite3.pivot.coordX + realX5);
                var308.y = -Std.int(sprite3.pivot.coordY + realY5);
            } else {
                if (!sprite3.pivot.isUndefined && sprite3.pivot.usingFactor) {
                    var308.x = -Std.int(realWid5 * sprite3.pivot.centerFactorX + realX5);
                    var308.y = -Std.int(realHei5 * sprite3.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = sprite3.rawTile.width;
            var rawTileHeight4: Float = sprite3.rawTile.height;
            var308 = new h2d.col.IPoint();
            if (!sprite3.pivot.isUndefined && !sprite3.pivot.usingFactor) {
                var308.x = -Std.int(sprite3.pivot.coordX);
                var308.y = -Std.int(sprite3.pivot.coordY);
            } else {
                if (!sprite3.pivot.isUndefined && sprite3.pivot.usingFactor) {
                    var308.x = -Std.int(rawTileWidth4 * sprite3.pivot.centerFactorX);
                    var308.y = -Std.int(rawTileHeight4 * sprite3.pivot.centerFactorY);
                }
            }
        }
        sprite3.rawTile.dx = var308.x;
        sprite3.rawTile.dy = var308.y;
        var lightY: Float = var288 + sprite3.rawTile.dy;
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
