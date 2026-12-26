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

    public static function alloc(level_: pr.Level, n: Int): Void {
        if (level_.onionSkins != null) {
            for (e in level_.onionSkins) {
                e.dispose();
            }
        }
        var var17: Array<tool.OnionSkin> = ([] : Array<tool.OnionSkin>);
        if (n > 0) {
            var17[n - 1] = cast null;
        }
        level_.onionSkins = var17;
        for (i in 0...n) {
            level_.onionSkins[i] = new tool.OnionSkin(level_);
        }
    }

    public static function getOne(level_: pr.Level): tool.OnionSkin {
        var oldest: tool.OnionSkin = null;
        for (e in level_.onionSkins) {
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
        var var128: h2d.Tile;
        if (custTile == null) {
            var eSpr: HSprite = e.spr;
            var var28: h2d.col.IPoint;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData2: FrameData;
                frameData2 = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData2.x, frameData2.y);
                eSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var28 = new h2d.col.IPoint();
                var pivot2: libs.heaps.slib.SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    var28.x = -Std.int(eSpr.pivot.coordX + realX2);
                    var28.y = -Std.int(eSpr.pivot.coordY + realY2);
                } else {
                    var pivot3: libs.heaps.slib.SpritePivot = eSpr.pivot;
                    if (!pivot3.isUndefined && pivot3.usingFactor) {
                        var28.x = -Std.int(realWid2 * eSpr.pivot.centerFactorX + realX2);
                        var28.y = -Std.int(realHei2 * eSpr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = eSpr.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = eSpr.rawTile.height;
                var28 = new h2d.col.IPoint();
                var pivot4: libs.heaps.slib.SpritePivot = eSpr.pivot;
                if (!pivot4.isUndefined && !pivot4.usingFactor) {
                    var28.x = -Std.int(eSpr.pivot.coordX);
                    var28.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    var pivot5: libs.heaps.slib.SpritePivot = eSpr.pivot;
                    if (!pivot5.isUndefined && pivot5.usingFactor) {
                        var28.x = -Std.int(rawTileWidth * eSpr.pivot.centerFactorX);
                        var28.y = -Std.int(rawTileHeight * eSpr.pivot.centerFactorY);
                    }
                }
            }
            eSpr.rawTile.dx = var28.x;
            eSpr.rawTile.dy = var28.y;
            var128 = eSpr.rawTile.clone();
        } else {
            var128 = custTile;
        }
        o.init(var128, sec);
        if (fadeOutMovement) {
            o.dx = 24.0 * (e.dx + e.bdx) * (0.05 + Math.random() * 0.05);
            o.dy = 24.0 * (e.dy + e.bdy) * (0.05 + Math.random() * 0.05);
            o.ds = -(0.005 + Math.random() * 0.007);
        }
        o.posChanged = true;
        var var160: Float = (e.spr != null ? e.spr.x : (e.cx + e.xr) * 24.0);
        o.x = var160;
        o.posChanged = true;
        var var169: Float = (e.spr != null ? e.spr.y : (e.cy + e.yr) * 24.0);
        o.y = var169;
        o.posChanged = true;
        o.scaleX = e.spr.scaleX;
        o.posChanged = true;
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
                var var186: Int;
                var186 = cast(c, Int);
                var var196r: Int;
                var196r = var186 >> 16 & 255;
                var var199r: Int;
                var199r = var186 >> 8 & 255;
                var var202r: Int;
                var202r = var186 & 255;
                var var196: Float;
                var196 = var196r / 255.0;
                var var199: Float;
                var199 = var199r / 255.0;
                var var202: Float;
                var202 = var202r / 255.0;
                var var203: Float;
                if (var199 >= var196 && var202 >= var196) {
                    var203 = var196;
                } else {
                    if (var202 >= var199) {
                        var203 = var199;
                    } else {
                        var203 = var202;
                    }
                }
                var var204: Float;
                if (var196 >= var199 && var196 >= var202) {
                    var204 = var196;
                } else {
                    if (var199 >= var202) {
                        var204 = var199;
                    } else {
                        var204 = var202;
                    }
                }
                var var205: Float;
                var205 = var204 - var203;
                var var206: Float;
                var206 = 0.0;
                var var207: Float;
                var207 = 0.0;
                var var208: Float;
                var208 = 0.0;
                var var209: Float;
                var209 = 0.0;
                if (var205 != 0.0) {
                    var205 / var204;
                    var var212: Float;
                    var212 = ((var204 - var196) / 6.0 + var205 / 2.0) / var205;
                    var var218: Float;
                    var218 = ((var204 - var199) / 6.0 + var205 / 2.0) / var205;
                    var var224: Float;
                    var224 = ((var204 - var202) / 6.0 + var205 / 2.0) / var205;
                    if (var196 == var204) {
                        var206 = var224 - var218;
                    } else {
                        if (var199 == var204) {
                            var206 = 0.3333333333333333 + var212 - var224;
                        } else {
                            if (var202 == var204) {
                                var206 = 0.6666666666666666 + var218 - var212;
                            }
                        }
                    }
                    if (var206 < 0.0) {
                        var206 += 1.0;
                    }
                    if (var206 > 1.0) {
                        var206 -= 1.0;
                    }
                }
                var var52: { var alpha: Float; var color: Int; };
                var52 = { color: cast(c, Int), alpha: colorAdjustAlpha };
                var colorAdjust: { @:optional var contrast: Null<Float>; @:optional var gain: { var alpha: Float; var color: Int; }; @:optional var hue: Null<Float>; @:optional var lightness: Null<Float>; @:optional var saturation: Null<Float>; };
                colorAdjust = cast { gain: var52 };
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
                var var59: Null<Float>;
                var59 = alpha;
                if (var59 == null) {
                    var59 = 1.0;
                }
                var var252: Int;
                var252 = Std.int(cast(var59, Float) * 255.0) << 24 | cast(c, Int);
                oColor2.x = (var252 >> 16 & 255) / 255.0;
                oColor2.y = (var252 >> 8 & 255) / 255.0;
                oColor2.z = (var252 & 255) / 255.0;
                oColor2.w = (var252 >>> 24) / 255.0;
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
        skin.posChanged = true;
        skin.x += ox;
        skin.posChanged = true;
        skin.y += oy;
    }

    public function setCenterRatio(px: Float, py: Float): Void {
        var tile2: h2d.Tile = this.tile;
        tile2.dx = -Std.int(px * tile2.width);
        tile2.dy = -Std.int(py * tile2.height);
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
        var var14: Float = 1.0 + this.ds * dt;
        var skin = this;
        skin.posChanged = true;
        skin.scaleX *= var14;
        skin.posChanged = true;
        skin.scaleY *= var14;
        skin.posChanged = true;
        skin.x += this.dx * dt;
        skin.posChanged = true;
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
