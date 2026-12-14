// This file has been completely decompiled.
package en.inter.exit;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.GlowKey;
import shader.NormalMap;

class SideDoor extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.SideDoor);
    public static var __eclids: Array<Int> = [24146, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    public var lockFactor: Float;
    public var front: HSprite;
    public var grid: HSprite;
    public var gadd: HSpriteBE;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 120.0;
    }

    public override function close(delayMs: Int = 600, offsetMs: Int = 0): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        this.lockFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.fxLockFactor;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var12 = var11;
        var _tween: Tween = tw2.create_(var10, var12, null, this.lockFactor, TType.TElasticEnd, (delayMs : Float));
        var closeTw: Tween = _tween;
        _tween.delayMs(offsetMs);
    }

    public override function initGfx(): Void {
        var var52: Float;
        var var56: Float;
        var var62: Float;
        var var67: Float;
        super.initGfx();
        this.fxLockFactor = this.lockFactor;
        super.initSprite(this._level.slib, "enterDoorBack", 0.5, cast 1, Const.DP_ROOM_WALLS, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var105: Null<Float> = 0.5;
        var var107: Null<Float> = cast 1;
        if (var107 == null) {
            var107 = 0.0;
        }
        if (var105 == null) {
            var105 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "enterDoorFront", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var105, Float);
        pivot2.centerFactorY = cast(var107, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.front = hSprite;
        (cast this.front.addShader(new DefLighted(0.85)) : DefLighted);
        var nrmShader: NormalMap = new NormalMap(this._level.norm);
        var nrmShaderScale__: h3d.Vector = nrmShader.scale__;
        nrmShaderScale__.x = (this.dir < 0 ? -1.0 : 1.0);
        nrmShaderScale__.y = 1.0;
        nrmShaderScale__.z = 1.0;
        nrmShaderScale__.w = 1.0;
        (cast this.front.addShader(nrmShader) : NormalMap);
        this._level.scroller.addChildAt(this.front, Const.DP_ROOM_FRONT_HERO);
        this.front.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.front, "MainBackWalls");
        var var144: Null<Float> = 0.5;
        var var35: Null<Float> = cast 1;
        if (var35 == null) {
            var35 = 0.0;
        }
        if (var144 == null) {
            var144 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "enterDoorGrid", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var144, Float);
        pivot3.centerFactorY = cast(var35, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.grid = hSprite2;
        nrmShader = new NormalMap(this._level.norm);
        var nrmShaderScale__2: h3d.Vector = nrmShader.scale__;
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
            var var192: Float = (destColor3 >> 16 & 255) * 0.00392156862745098;
            var var197: Float = (destColor3 >> 8 & 255) * 0.00392156862745098;
            var var200: Float = (destColor3 & 255) * 0.00392156862745098;
            var var203: Float = (destColor3 >>> 24) * 0.00392156862745098;
            var var204: Float = var192 * 0.3;
            var var207: Float = var197 * 0.3;
            var var210: Float = var200 * 0.3;
            if (var203 < 0.0) {
                var52 = 0.0;
            } else {
                if (var203 > 1.0) {
                    var52 = 1.0;
                } else {
                    var52 = var203;
                }
            }
            var var217: Int = Std.int(var52 * 255.0 + 0.499) << 24;
            if (var204 < 0.0) {
                var56 = 0.0;
            } else {
                if (var204 > 1.0) {
                    var56 = 1.0;
                } else {
                    var56 = var204;
                }
            }
            var var222: Int = var217 | Std.int(var56 * 255.0 + 0.499) << 16;
            if (var207 < 0.0) {
                var62 = 0.0;
            } else {
                if (var207 > 1.0) {
                    var62 = 1.0;
                } else {
                    var62 = var207;
                }
            }
            var var226: Int = var222 | Std.int(var62 * 255.0 + 0.499) << 8;
            if (var210 < 0.0) {
                var67 = 0.0;
            } else {
                if (var210 > 1.0) {
                    var67 = 1.0;
                } else {
                    var67 = var210;
                }
            }
            var var70: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var70[0] = cast { inner: var226 | Std.int(var67 * 255.0 + 0.499) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var70);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(glow) : GlowKey);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var var236: Null<Int> = 0;
            var var238: Null<Float> = 0.5;
            var var80: Null<Float> = 1.0;
            if (var80 == null) {
                var80 = 0.0;
            }
            if (var238 == null) {
                var238 = 0.0;
            }
            if (var236 == null) {
                var236 = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorGodray", var236);
            var pivot4: SpritePivot = hSpriteBE.pivot;
            pivot4.centerFactorX = cast(var238, Float);
            pivot4.centerFactorY = cast(var80, Float);
            pivot4.usingFactor = true;
            pivot4.isUndefined = false;
            hSpriteBE.updateTile();
            this.gadd = hSpriteBE;
            var gadd2: HSpriteBE = this.gadd;
            gadd2.x = (this.cx + this.xr) * 24.0;
            gadd2.y = (this.cy + this.yr) * 24.0;
            var gadd3: HSpriteBE = this.gadd;
            var destColor4: Int = cast(this.destColor, Int);
            var var272: Float = 16777215 >>> 16;
            var var90: Float = var272 + ((destColor4 >>> 16) - var272) * 1.0;
            gadd3.r = Std.int((var90 > 0.0 ? var90 + 0.5 : (var90 < 0.0 ? var90 - 0.5 : 0.0))) / 255.0;
            var var290: Float = 16777215 >>> 8 & 255;
            var var297: Float = var290 + ((destColor4 >>> 8 & 255) - var290) * 1.0;
            gadd3.g = Std.int((var297 > 0.0 ? var297 + 0.5 : (var297 < 0.0 ? var297 - 0.5 : 0.0))) / 255.0;
            var var309: Float = 16777215 & 255;
            var var314: Float = var309 + ((destColor4 & 255) - var309) * 1.0;
            gadd3.b = Std.int((var314 > 0.0 ? var314 + 0.5 : (var314 < 0.0 ? var314 - 0.5 : 0.0))) / 255.0;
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
        var f: Int;
        super.postUpdate();
        var front2: HSprite = this.front;
        front2.posChanged = true;
        front2.x = this.spr.x;
        front2.posChanged = true;
        front2.y = this.spr.y;
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            grid2.posChanged = true;
            grid2.x = this.spr.x;
            grid2.posChanged = true;
            grid2.y = this.spr.y;
            this.grid.set_visible(this.fxLockFactor > 0.0);
            var l: Int = this.grid.group.anim.length - 1;
            var var33: Int = Math.round(l * this.fxLockFactor);
            if (var33 < 0) {
                f = 0;
            } else {
                if (l < var33) {
                    f = l;
                } else {
                    f = var33;
                }
            }
            if (f != this.grid.frame) {
                this.grid.setFrame(f);
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.exit.SideDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var lockFactor2: Float = this.lockFactor;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), lockFactor2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, lockFactor2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("lockFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.exit.SideDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lockFactor = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.SideDoor.__eclids;
    }
}
