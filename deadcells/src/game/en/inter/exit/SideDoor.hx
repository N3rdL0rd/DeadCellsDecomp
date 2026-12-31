// This file has been completely decompiled.
package en.inter.exit;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.GlowKey;
import shader.NormalMap;

class SideDoor extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [24146, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    @:s public var lockFactor: Float;
    public var front: HSprite;
    public var grid: HSprite;
    public var gadd: HSpriteBE;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 120.0;
    }

    public override function close(delayMs: Int = 600, offsetMs: Int = 0): Void {
        this.lockFactor = 1.0;
        var _tween = this.tw.create_(function():Dynamic { return this.fxLockFactor; },
            function(value:Dynamic):Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TElasticEnd, delayMs);
        _tween.delayMs(offsetMs);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.fxLockFactor = this.lockFactor;
        super.initSprite(this._level.slib, "enterDoorBack", 0.5, cast 1, Const.DP_ROOM_WALLS, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        var rtSpriteSmooth14: Null<Bool> = null;
        var rtSpriteParent14: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "enterDoorFront", 0);
        if (rtSpriteParent14 != null) {
            rtSpriteParent14.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSpriteSmooth14 != null) {
            hSprite.smooth = rtSpriteSmooth14;
        }
        this.front = hSprite;
        (cast this.front.addShader(new DefLighted(0.85)) : DefLighted);
        var nrmShader: NormalMap = new NormalMap(this._level.norm);
        var nrmShaderScale__: h3d.Vector = nrmShader.scale;
        nrmShaderScale__.x = (this.dir < 0 ? -1.0 : 1.0);
        nrmShaderScale__.y = 1.0;
        nrmShaderScale__.z = 1.0;
        nrmShaderScale__.w = 1.0;
        (cast this.front.addShader(nrmShader) : NormalMap);
        this._level.scroller.addChildAt(this.front, Const.DP_ROOM_FRONT_HERO);
        this.front.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.front, "MainBackWalls");
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        var rtSpriteSmooth46: Null<Bool> = null;
        var rtSpriteParent46: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "enterDoorGrid", 0);
        if (rtSpriteParent46 != null) {
            rtSpriteParent46.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rtSpriteSmooth46 != null) {
            hSprite2.smooth = rtSpriteSmooth46;
        }
        this.grid = hSprite2;
        nrmShader = new NormalMap(this._level.norm);
        var nrmShaderScale__2: h3d.Vector = nrmShader.scale;
        nrmShaderScale__2.x = (this.dir < 0 ? -1.0 : 1.0);
        nrmShaderScale__2.y = 1.0;
        nrmShaderScale__2.z = 1.0;
        nrmShaderScale__2.w = 1.0;
        (cast this.grid.addShader(nrmShader) : NormalMap);
        this._level.scroller.addChildAt(this.grid, Const.DP_ROOM_WALLS);
        this.grid.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.grid, "MainBackWalls");
        if (this.destColor != null) {
            var light_: tool.EntityLight = super.createConfLight("Exit");
            var destColor2: Int = cast(this.destColor, Int);
            light_.invalidateDebug = true;
            light_.l.setColor(destColor2);
            var destColor3: Int = cast(this.destColor, Int);
            var rtChannelScale: Float = 0.00392156862745098;
            var value: Float = (destColor3 >> 16 & 255) * rtChannelScale;
            var value2: Float = (destColor3 >> 8 & 255) * rtChannelScale;
            var value3: Float = (destColor3 & 255) * rtChannelScale;
            var value4: Float = (destColor3 >>> 24) * rtChannelScale;
            var value5: Float = value * 0.3;
            var value6: Float = value2 * 0.3;
            var value7: Float = value3 * 0.3;
            var value8: Float;
            if (value4 < 0.0) {
                value8 = 0.0;
            } else {
                if (value4 > 1.0) {
                    value8 = 1.0;
                } else {
                    value8 = value4;
                }
            }
            var n: Int = Std.int(value8 * 255.0 + 0.499) << 24;
            var value9: Float;
            if (!(value5 < 0.0)) {
                if (value5 > 1.0) {
                    value9 = 1.0;
                } else {
                    value9 = value5;
                }
            } else {
                value9 = 0.0;
            }
            var n2: Int = n | Std.int(value9 * 255.0 + 0.499) << 16;
            var value10: Float;
            if (value6 < 0.0) {
                value10 = 0.0;
            } else {
                if (value6 > 1.0) {
                    value10 = 1.0;
                } else {
                    value10 = value6;
                }
            }
            var n3: Int = n2 | Std.int(value10 * 255.0 + 0.499) << 8;
            var value11: Float;
            if (value7 < 0.0) {
                value11 = 0.0;
            } else {
                if (value7 > 1.0) {
                    value11 = 1.0;
                } else {
                    value11 = value7;
                }
            }
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: n3 | Std.int(value11 * 255.0 + 0.499) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(glow) : GlowKey);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var n4: Null<Int> = 0;
            var centerFactorX3: Null<Float> = 0.5;
            var centerFactorY3: Null<Float> = 1.0;
            if (centerFactorY3 == null) {
                centerFactorY3 = 0.0;
            }
            if (centerFactorX3 == null) {
                centerFactorX3 = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorGodray", n4);
            var pivot4: SpritePivot = hSpriteBE.pivot;
            pivot4.centerFactorX = cast(centerFactorX3, Float);
            pivot4.centerFactorY = cast(centerFactorY3, Float);
            pivot4.usingFactor = true;
            pivot4.isUndefined = false;
            hSpriteBE.updateTile();
            this.gadd = hSpriteBE;
            var gadd2: HSpriteBE = this.gadd;
            gadd2.x = (this.cx + this.xr) * 24.0;
            gadd2.y = (this.cy + this.yr) * 24.0;
            var gadd3: HSpriteBE = this.gadd;
            var destColor4: Int = cast(this.destColor, Int);
            var rtChannelWeight: Float = 1.0;
            var value12: Float = (((16777215 : UInt) >>> 16) : UInt);
            gadd3.r = libs.MLib.round(value12 + (((destColor4 >>> 16) : UInt) - value12) * rtChannelWeight) / 255.0;
            var value13: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            gadd3.g = libs.MLib.round(value13 + (((destColor4 >>> 8 & 255) : UInt) - value13) * rtChannelWeight) / 255.0;
            var value14: Float = (((16777215 : UInt) & 255) : UInt);
            gadd3.b = libs.MLib.round(value14 + (((destColor4 & 255) : UInt) - value14) * rtChannelWeight) / 255.0;
            this.gadd.a = 1.0;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.grid != null) {
            this.grid.set_visible(this.fxLockFactor > 0.0 && !this.isOutOfGame && this.visible);
        }
        if (this.gadd != null) {
            this.gadd.visible = !this.isOutOfGame && this.visible;
        }
        if (this.front != null) {
            this.front.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.destColor != null) {
            this._level.fx.exitDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.destColor, Int));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var front: HSprite = this.front;
        front.x = this.spr.x;
        front.y = this.spr.y;
        if (this.grid != null) {
            var grid: HSprite = this.grid;
            grid.x = this.spr.x;
            grid.y = this.spr.y;
            this.grid.set_visible(this.fxLockFactor > 0.0);
            var l: Int = this.grid.group.anim.length - 1;
            var n: Int = Math.round(l * this.fxLockFactor);
            var f: Int;
            if (n < 0) {
                f = 0;
            } else {
                if (l < n) {
                    f = l;
                } else {
                    f = n;
                }
            }
            if (f != this.grid.frame) {
                this.grid.setFrame(f);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.SideDoor.__eclids;
    }
}
