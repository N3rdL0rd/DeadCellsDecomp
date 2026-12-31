// This file has been completely decompiled.
package tool;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;

class OnionSkin extends h2d.Bitmap {
    public var level: pr.Level;
    public var createTime: Float;
    public var curLifeF: Float;
    public var maxLifeF: Float;
    public var maxAlpha: Float;
    public var additionnalShaders: Array<hxsl.Shader>;
    public var dx: Float;
    public var dy: Float;
    public var ds: Float;
    public var frict: Float;

    public dynamic function onKill(): Void {
    }

    public function new(lvl: pr.Level) {
        super(null, null);
        this.level = lvl;
        this.level.scroller.addChildAt(this, Const.DP_ROOM_BACK_FX);
        this.additionnalShaders = ([] : Array<hxsl.Shader>);
    }

    public static function alloc(level: pr.Level, n: Int): Void {
        if (level.onionSkins != null) {
            for (e in level.onionSkins) {
                e.dispose();
            }
        }
        var onionSkins: Array<tool.OnionSkin> = ([] : Array<tool.OnionSkin>);
        if (n > 0) {
            onionSkins[n - 1] = cast null;
        }
        level.onionSkins = onionSkins;
        for (i in 0...n) {
            level.onionSkins[i] = new tool.OnionSkin(level);
        }
    }

    public static function getOne(level: pr.Level): tool.OnionSkin {
        var oldest: tool.OnionSkin = null;
        for (e in level.onionSkins) {
            if (!e.visible) {
                return e;
            }
            if (oldest == null || oldest.createTime > e.createTime) {
                oldest = e;
            }
        }
        return oldest;
    }

    public static function fromEntity(e: Entity, custTile: h2d.Tile, c: Null<Int>, alpha: Float = 0.3, sec: Float = 1.0, fadeOutMovement: Bool = true, useColorAdjust: Bool = false, colorAdjustAlpha: Float = 1.0): tool.OnionSkin {
        var o: tool.OnionSkin = tool.OnionSkin.getOne(e._level);
        var custTile2: h2d.Tile;
        if (custTile == null) {
            var eSpr: HSprite = e.spr;
            var iPoint: h2d.col.IPoint;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData: FrameData;
                frameData = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData.x, frameData.y);
                eSpr.rawTile.setSize(frameData.wid, frameData.hei);
                var realX2: Float;
                realX2 = frameData.realX;
                var realY2: Float;
                realY2 = frameData.realY;
                var realWid: Float;
                realWid = frameData.realWid;
                var realHei: Float;
                realHei = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var pivot2: libs.heaps.slib.SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    iPoint.x = -Std.int(eSpr.pivot.coordX + realX2);
                    iPoint.y = -Std.int(eSpr.pivot.coordY + realY2);
                } else {
                    var pivot3: libs.heaps.slib.SpritePivot = eSpr.pivot;
                    if (!pivot3.isUndefined && pivot3.usingFactor) {
                        iPoint.x = -Std.int(realWid * eSpr.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * eSpr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = eSpr.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = eSpr.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var pivot4: libs.heaps.slib.SpritePivot = eSpr.pivot;
                if (!pivot4.isUndefined && !pivot4.usingFactor) {
                    iPoint.x = -Std.int(eSpr.pivot.coordX);
                    iPoint.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    var pivot5: libs.heaps.slib.SpritePivot = eSpr.pivot;
                    if (!pivot5.isUndefined && pivot5.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * eSpr.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * eSpr.pivot.centerFactorY);
                    }
                }
            }
            eSpr.rawTile.dx = iPoint.x;
            eSpr.rawTile.dy = iPoint.y;
            custTile2 = eSpr.rawTile.clone();
        } else {
            custTile2 = custTile;
        }
        o.init(custTile2, sec);
        if (fadeOutMovement) {
            o.dx = 24.0 * (e.dx + e.bdx) * (0.05 + Math.random() * 0.05);
            o.dy = 24.0 * (e.dy + e.bdy) * (0.05 + Math.random() * 0.05);
            o.ds = -(0.005 + Math.random() * 0.007);
        }
        o.x = (e.spr != null ? e.spr.x : (e.cx + e.xr) * 24.0);
        o.y = (e.spr != null ? e.spr.y : (e.cy + e.yr) * 24.0);
        o.scaleX = e.spr.scaleX;
        o.scaleY = e.spr.scaleY;
        var hasC: Bool;
        hasC = c != null;
        if (hasC) {
            if (useColorAdjust) {
                var oColor: h3d.Vector;
                oColor = o.color;
                oColor.x = 1.0;
                oColor.y = 1.0;
                oColor.z = 1.0;
                oColor.w = 1.0;
                o.blendMode = h2d.BlendMode.Alpha;
                o.maxAlpha = alpha;
                var n: Int;
                n = cast(c, Int);
                var red: Int;
                red = n >> 16 & 255;
                var green: Int;
                green = n >> 8 & 255;
                var n4: Int;
                n4 = n & 255;
                var value: Float;
                value = red / 255.0;
                var value2: Float;
                value2 = green / 255.0;
                var value3: Float;
                value3 = n4 / 255.0;
                var value4: Float;
                if (value2 >= value && value3 >= value) {
                    value4 = value;
                } else {
                    if (value3 >= value2) {
                        value4 = value2;
                    } else {
                        value4 = value3;
                    }
                }
                var value5: Float;
                if (value >= value2 && value >= value3) {
                    value5 = value;
                } else {
                    if (value2 >= value3) {
                        value5 = value2;
                    } else {
                        value5 = value3;
                    }
                }
                var diff: Float;
                diff = value5 - value4;
                var value7: Float;
                value7 = 0.0;
                var value8: Float;
                value8 = 0.0;
                var value9: Float;
                value9 = 0.0;
                var value10: Float;
                value10 = 0.0;
                if (diff != 0.0) {
                    diff / value5;
                    var value11: Float;
                    value11 = ((value5 - value) / 6.0 + diff / 2.0) / diff;
                    var value12: Float;
                    value12 = ((value5 - value2) / 6.0 + diff / 2.0) / diff;
                    var value13: Float;
                    value13 = ((value5 - value3) / 6.0 + diff / 2.0) / diff;
                    if (value == value5) {
                        value7 = value13 - value12;
                    } else {
                        if (value2 == value5) {
                            value7 = 0.3333333333333333 + value11 - value13;
                        } else {
                            if (value3 == value5) {
                                value7 = 0.6666666666666666 + value12 - value11;
                            }
                        }
                    }
                    if (value7 < 0.0) {
                        value7 += 1.0;
                    }
                    if (value7 > 1.0) {
                        value7 -= 1.0;
                    }
                }
                var info: { var alpha: Float; var color: Int; };
                info = { color: cast(c, Int), alpha: colorAdjustAlpha };
                var colorAdjust: { @:optional var contrast: Null<Float>; @:optional var gain: { var alpha: Float; var color: Int; }; @:optional var hue: Null<Float>; @:optional var lightness: Null<Float>; @:optional var saturation: Null<Float>; };
                colorAdjust = cast { gain: info };
                if (o.get_colorMatrix() == null) {
                    var colorMatrixShader: h3d.shader.ColorMatrix;
                    colorMatrixShader = new h3d.shader.ColorMatrix(null);
                    colorMatrixShader.setPriority(10);
                    (cast o.superAddShader(colorMatrixShader) : h3d.shader.ColorMatrix);
                }
                o.adjustColor(colorAdjust);
            } else {
                o.set_colorMatrix(null);
                o.blendMode = h2d.BlendMode.Add;
                o.maxAlpha = 1.0;
                var oColor2: h3d.Vector;
                oColor2 = o.color;
                var alpha2: Null<Float>;
                alpha2 = alpha;
                if (alpha2 == null) {
                    alpha2 = 1.0;
                }
                var color: Int;
                color = Std.int(cast(alpha2, Float) * 255.0) << 24 | cast(c, Int);
                oColor2.x = (color >> 16 & 255) / 255.0;
                oColor2.y = (color >> 8 & 255) / 255.0;
                oColor2.z = (color & 255) / 255.0;
                oColor2.w = (color >>> 24) / 255.0;
            }
        }
        return o;
    }

    public function init(t: h2d.Tile, sec: Float): Void {
        this.createTime = Sys.time();
        this.dx = this.dy = 0.0;
        this.ds = 0.0;
        this.frict = 0.96;
        this.alpha = 1.0;
        this.maxAlpha = 1.0;
        this.blendMode = h2d.BlendMode.Add;
        this.color.x = this.color.y = this.color.z = this.color.w = 1.0;
        this.tile = t;
        super.set_visible(true);
        this.curLifeF = this.maxLifeF = 60.0 * sec;
        this.cleanAdditionnalShaders();
    }

    public function cleanAdditionnalShaders(): Void {
        for (s in this.additionnalShaders) {
            super.removeShader(s);
        }
        this.additionnalShaders = ([] : Array<hxsl.Shader>);
    }

    public function addAdditionnalShader(s: hxsl.Shader): Void {
        super.addShader(s);
        this.additionnalShaders.push(s);
    }

    public override function addShader<T:hxsl.Shader>(s: T): T {
        return super.addShader(s);
    }

    public function superAddShader(s: hxsl.Shader): hxsl.Shader {
        return super.addShader(s);
    }

    public function offset(ox: Float, oy: Float): Void {
        var skin = this;
        skin.x += ox;
        skin.y += oy;
    }

    public function setCenterRatio(px: Float, py: Float): Void {
        var tile: h2d.Tile = this.tile;
        tile.dx = -Std.int(px * tile.width);
        tile.dy = -Std.int(py * tile.height);
    }

    public function dispose(): Void {
        if (this.parent != null) {
            this.parent.removeChild(this);
        }
        this.level = null;
    }

    public function update(dt: Float): Void {
        super.set_visible(true);
        this.alpha = this.curLifeF / this.maxLifeF * this.maxAlpha;
        var value: Float = 1.0 + this.ds * dt;
        var skin = this;
        skin.scaleX *= value;
        skin.scaleY *= value;
        skin.x += this.dx * dt;
        skin.y += this.dy * dt;
        this.dx *= Math.pow(this.frict, dt);
        this.dy *= Math.pow(this.frict, dt);
        this.ds *= Math.pow(0.96, dt);
        if (this.onUpdate != null) {
            this.onUpdate();
        }
        this.curLifeF -= dt;
        if (this.curLifeF <= 0.0) {
            super.set_visible(false);
            this.onKill();
        }
    }

    public dynamic function onUpdate(): Void {
    }
}
