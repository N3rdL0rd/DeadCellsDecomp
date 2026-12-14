// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class GodRay extends en.Deco {
    public static var __eclids: Array<Int> = [41179, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.GodRay);

    public var godRays: HSpriteBE;
    public var baseAlpha: Float;
    public var offsetAlpha: Float;
    public var speedAlpha: Float;
    public var dust: en.deco.Dust;
    public var dustColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, baseAlpha: Float, offsetAlpha: Float, speedAlpha: Float, dust: en.deco.Dust, dustColor: Int) {
        super(lvl, x, y);
        this.speedAlpha = speedAlpha;
        this.offsetAlpha = offsetAlpha;
        this.baseAlpha = baseAlpha;
        this.dust = dust;
        this.dustColor = dustColor;
    }

    public override function initGfx(): Void {
        var var28: LevelMap;
        super.initGfx();
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var var8: Null<Int> = 0;
        var var10: Null<Float> = 0.5;
        var var11: Null<Float> = cast 0;
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var10 == null) {
            var10 = 0.0;
        }
        if (var8 == null) {
            var8 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", var8);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var10, Float);
        pivot2.centerFactorY = cast(var11, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        this.godRays.x = (this.cx + this.xr) * 24.0;
        if (this._level == null) {
            var28 = null;
        } else {
            var28 = this._level.map;
        }
        var var60: Float = var28.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var60 * 24.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.godRays != null) {
            this.godRays.visible = !this.isOutOfGame && this.visible;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.godRays.a = this.baseAlpha + this.offsetAlpha * Math.cos(pr.Game.ME.ftime * this.speedAlpha);
        var var9: Int = Type.enumIndex(this.dust);
        switch (var9) {
            case 0:
                this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, this.dustColor);
            case 1:
                this._level.fx.collectorDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dustColor);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.GodRay.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.GodRay.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var baseAlpha2: Float = this.baseAlpha;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), baseAlpha2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseAlpha2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var offsetAlpha2: Float = this.offsetAlpha;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), offsetAlpha2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, offsetAlpha2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var speedAlpha2: Float = this.speedAlpha;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), speedAlpha2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, speedAlpha2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        hxbit.enumSer.Macros.En_deco_Dust.doSerialize(__ctx, this.dust);
        var dustColor2: Int = this.dustColor;
        if (dustColor2 >= 0 && dustColor2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = dustColor2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), dustColor2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("baseAlpha");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offsetAlpha");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("speedAlpha");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dust");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.deco.Dust"));
        schema.fieldsNames.push("dustColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.GodRay.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseAlpha = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.offsetAlpha = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speedAlpha = float3;
        var __e: en.deco.Dust = hxbit.enumSer.Macros.En_deco_Dust.doUnserialize(__ctx);
        this.dust = __e;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var25: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var27: Int = input2.get(inPos2);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dustColor = var27;
    }
}
