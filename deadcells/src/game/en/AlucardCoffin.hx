// This file has been completely decompiled.
package en;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;

class AlucardCoffin extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.AlucardCoffin);
    public static var __eclids: Array<Int> = [16246, 38538];

    public var glow: HSprite;
    public var glow_wireframe: HSprite;
    public var shatterCount: Int;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.shatterCount = 12;
        super(lvl, x, y);
        super.setAffectS(21, 99999.0, 0.0, null);
        super.setAffectS(18, 99999.0, 0.0, null);
        super.disableAllPhysics();
        this.radius = 24.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.lDisp.level.slib, "ukood_coffin", 0.5, cast 1, Const.DP_ROOM_MAIN, false, null, null);
    }

    public function startDisappearing(): Void {
        var var39: (Void -> Float);
        var var41: ((Float) -> Void);
        var reverse2: AnimManager = this.spr.get_anim().play("ukood_coffin", null, null).reverse();
        if (!reverse2.destroyed && reverse2.stack.length > 0) {
            reverse2.stack[reverse2.stack.length - 1].speed = 0.5;
        }
        this.spr.get_anim().stopOnLastFrame();
        var atlas: SpriteLib = this._level.lDisp.level.slib;
        var baseY: Float = (this.cy + this.yr) * 24.0;
        var hSprite: HSprite = new HSprite(atlas, "ukood_coffin_glowWireframe", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow_wireframe = hSprite;
        var glow_wireframePivot: SpritePivot = this.glow_wireframe.pivot;
        glow_wireframePivot.centerFactorX = 0.5;
        glow_wireframePivot.centerFactorY = 1.0;
        glow_wireframePivot.usingFactor = true;
        glow_wireframePivot.isUndefined = false;
        this.glow_wireframe.blendMode = h2d.BlendMode.Add;
        var glow_wireframe2: HSprite = this.glow_wireframe;
        glow_wireframe2.posChanged = true;
        glow_wireframe2.x = this.spr.x;
        glow_wireframe2.posChanged = true;
        glow_wireframe2.y = this.spr.y;
        this.glow_wireframe.alpha = 0.0;
        var var81: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var81[0] = cast { inner: 16777215 };
        var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var81);
        var glowSDR: GlowKey = new GlowKey(glowColorsData);
        (cast this.glow_wireframe.addShader(glowSDR) : GlowKey);
        this._level.scroller.addChildAt(this.glow_wireframe, Const.DP_ROOM_MAIN);
        var tw2: Tweenie = this.tw;
        var var38: (Void -> Dynamic) = () -> (this.cy + this.yr) * 24.0;
        if (var38 == null) {
            var39 = null;
        } else {
            var39 = () -> cast(var38(), Float);
        }
        var var40: ((Dynamic) -> Void) = (_setV) -> this.setPosPixel((this.cx + this.xr) * 24.0, cast(_setV, Float));
        var41 = var40;
        var _tween: Tween = tw2.create_(var39, var41, baseY, baseY - 40.0, TType.TEaseIn, 1200.0);
        _tween.onEnd = function() {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        var var28: (Void -> Float);
        var var30: ((Float) -> Void);
        var arg0Glow_wireframe: HSprite = this.glow_wireframe;
        var var19: Float = this.cy + this.yr;
        arg0Glow_wireframe.posChanged = true;
        arg0Glow_wireframe.y = var19 * 24.0;
        var arg0Tw: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.glow_wireframe.alpha;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.glow_wireframe.alpha = cast(_setV, Float);
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var10, var12, cast 0, 1.0, 1500.0);
        var arg0Tw2: Tweenie = this.tw;
        var var27: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var27 == null) {
            var28 = null;
        } else {
            var28 = () -> cast(var27(), Float);
        }
        var var29: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var30 = var29;
        _tween = Tweenie.inlineL357(arg0Tw2, var28, var30, cast 1, 0.0, cast 1000);
        _tween.onEnd = function() {
        this.set_sprAlpha(0.0);
        this.flash();
        };
    };
    }

    public function flash(): Void {
        var var32: (Void -> Float);
        var var34: ((Float) -> Void);
        var atlas: SpriteLib = this._level.lDisp.level.slib;
        var hSprite: HSprite = new HSprite(atlas, "ukood_coffin_glow", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        var glowPivot: SpritePivot = this.glow.pivot;
        glowPivot.centerFactorX = 0.5;
        glowPivot.centerFactorY = 1.0;
        glowPivot.usingFactor = true;
        glowPivot.isUndefined = false;
        this.glow.blendMode = h2d.BlendMode.Add;
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        glow2.x = this.spr.x;
        glow2.posChanged = true;
        glow2.y = this.spr.y;
        this.glow.alpha = 0.0;
        var var19: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var19[0] = cast { inner: 16777215 };
        var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var19);
        var glowSDR: GlowKey = new GlowKey(glowColorsData);
        (cast this.glow.addShader(glowSDR) : GlowKey);
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_MAIN);
        var tw2: Tweenie = this.tw;
        var var31: (Void -> Dynamic) = () -> this.glow.alpha;
        if (var31 == null) {
            var32 = null;
        } else {
            var32 = () -> cast(var31(), Float);
        }
        var var33: ((Dynamic) -> Void) = (_setV) -> this.glow.alpha = cast(_setV, Float);
        var34 = var33;
        var _tween: Tween = Tweenie.inlineL357(tw2, var32, var34, cast 0, 1.0, 700.0);
        _tween.onEnd = () -> this.disappear();
    }

    public function disappear(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.glow.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.glow.alpha = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, 700.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var tw2: (Void -> Dynamic) = () -> this.glow_wireframe.alpha;
        if (tw2 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(tw2(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.glow_wireframe.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 1, 0.0, 1000.0);
        _tween.onEnd = () -> this.destroy();
    };
    }

    public override function getCLID(): Int {
        return en.AlucardCoffin.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shatterCount = 12;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.AlucardCoffin.__eclids;
    }
}
