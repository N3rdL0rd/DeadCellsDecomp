// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class GreenhouseFountain extends en.Deco {
    public static var __eclids: Array<Int> = [1039, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.GreenhouseFountain);

    public var cont: h2d.Object<Dynamic>;
    public var water: h2d.Bitmap;
    public var smallWater: h2d.Bitmap;
    public var top: HSprite;
    public var spec: HSprite;
    public var heiWater: Int;
    public var widWater: Int;
    public var speedWater: Float;
    public var waterSurfaceY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, h: Int) {
        super(lvl, x, y);
        super.setPosCase(x, y, 0.0, 0.0);
        this.hei = 24 * (h + 4);
        this.heiWater = 34;
        this.waterSurfaceY = 24.0 * (this.cy + 4.3);
        this.onScreenPadding = 144;
        this._level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/garden_fountain.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.2);
    }

    public override function initGfx(): Void {
        var var30: LevelMap;
        var var72: Float;
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var var4: Int = Const.DP_ROOM_WALLS;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(slib2, "fountainWall", 0.5, 0.0, var4, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/greenhouse_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var smallTileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        this.widWater = tileWater.width;
        if (this._level == null) {
            var30 = null;
        } else {
            var30 = this._level.map;
        }
        var color: Int = var30.biome.water;
        this.cont = new h2d.Object<Dynamic>(null);
        var cont2: h2d.Object<Dynamic> = this.cont;
        cont2.posChanged = true;
        if (this.spr != null) {
            var72 = this.spr.x;
        } else {
            var72 = (this.cx + this.xr) * 24.0;
        }
        cont2.x = var72;
        cont2.posChanged = true;
        cont2.y = this.waterSurfaceY - this.heiWater;
        var cont3: h2d.Object<Dynamic> = this.cont;
        var var83: Float = 0.4 + Math.random() * 0.19999999999999996;
        cont3.posChanged = true;
        cont3.scaleX = var83;
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(this.widWater, this.heiWater);
        this.water = new h2d.Bitmap(tileWater, this.cont);
        this.water.set_tileWrap(true);
        var var93: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.water.alpha = var93;
        var water2: h2d.Bitmap = this.water;
        water2.posChanged = true;
        water2.x = -25.0;
        var waterColor: h3d.Vector = this.water.color;
        var var98: pr.Level = this._level;
        var var34: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (var34 >> 16 & 255) / 255.0;
        waterColor.y = (var34 >> 8 & 255) / 255.0;
        waterColor.z = (var34 & 255) / 255.0;
        waterColor.w = (var34 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.water, "MainBackWalls", true);
        smallTileWater.setSize(6, 12);
        this.smallWater = new h2d.Bitmap(smallTileWater, this.cont);
        this.smallWater.set_tileWrap(true);
        var var137: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.smallWater.alpha = var137;
        var smallWater2: h2d.Bitmap = this.smallWater;
        smallWater2.posChanged = true;
        smallWater2.y = -12.0;
        var smallWaterColor: h3d.Vector = this.smallWater.color;
        var var143: pr.Level = this._level;
        var34 = Std.int(255.0) << 24 | color;
        smallWaterColor.x = (var34 >> 16 & 255) / 255.0;
        smallWaterColor.y = (var34 >> 8 & 255) / 255.0;
        smallWaterColor.z = (var34 & 255) / 255.0;
        smallWaterColor.w = (var34 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.smallWater, "MainBackWalls", true);
        var var177: Null<Float> = 0.5;
        var var179: Null<Float> = 0.5;
        if (var179 == null) {
            var179 = 0.0;
        }
        if (var177 == null) {
            var177 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "pipeWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var177, Float);
        pivot2.centerFactorY = cast(var179, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.spec = hSprite;
        this.spec.get_anim().play("pipeWaterSpec", null, null).loop(null);
        this.spec.get_anim().genSpeed = 0.2;
        var spec2: HSprite = this.spec;
        spec2.posChanged = true;
        spec2.x = this.cont.x + 6.0;
        spec2.posChanged = true;
        spec2.y = this.cont.y + 7.0;
        var spec3: HSprite = this.spec;
        spec3.posChanged = true;
        spec3.scaleX = this.cont.scaleX + 0.1;
        var specColor: h3d.Vector = this.spec.color;
        var var220: Null<Float> = 1.0;
        if (var220 == null) {
            var220 = 1.0;
        }
        var var228: Int = Std.int(cast(var220, Float) * 255.0) << 24 | color;
        specColor.x = (var228 >> 16 & 255) / 255.0;
        specColor.y = (var228 >> 8 & 255) / 255.0;
        specColor.z = (var228 & 255) / 255.0;
        specColor.w = (var228 >>> 24) / 255.0;
        this._level.scroller.addChildAt(this.spec, Const.DP_ROOM_BACK_DECO);
        this.speedWater = 3.0 + Math.random() * 2.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.top != null) {
            this.top.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.spec != null) {
            this.spec.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.water != null) {
            this.water.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.cont != null) {
            this.cont.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function postUpdate(): Void {
        var var16: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        this.water.tile.setPosition(0, Std.int(pr.Game.ME.ftime * -this.speedWater));
        this.smallWater.tile.setPosition(0, Std.int(pr.Game.ME.ftime * -this.speedWater));
        var cd2: tool.Cooldown = this.cd;
        var var40: Float = 0.15 * this.cd.baseFps;
        if (cd2.fastCheck.exists(411041792)) {
            var16 = true;
        } else {
            var var44: Float = Math.ffloor(var40 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(411041792);
            if (get2 == null || var44 >= get2.frames || !false) {
                if (var44 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var44;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(411041792, var44);
                        cd2.fastCheck.set(411041792, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var16 = false;
        }
        if (!var16) {
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + 0.0 * (this.widWater * 0.25), this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + this.widWater * 0.25, this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + 2.0 * (this.widWater * 0.25), this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.3 + 3.0 * (this.widWater * 0.25), this.waterSurfaceY);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.GreenhouseFountain.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.GreenhouseFountain.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var heiWater2: Int = this.heiWater;
        if (heiWater2 >= 0 && heiWater2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = heiWater2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), heiWater2);
            @:privateAccess out4.pos += 4;
        }
        var widWater2: Int = this.widWater;
        if (widWater2 >= 0 && widWater2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = widWater2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), widWater2);
            @:privateAccess out7.pos += 4;
        }
        var speedWater2: Float = this.speedWater;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), speedWater2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speedWater2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var waterSurfaceY2: Float = this.waterSurfaceY;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), waterSurfaceY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, waterSurfaceY2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("heiWater");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("widWater");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("speedWater");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("waterSurfaceY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.GreenhouseFountain.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.heiWater = var11;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var20: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var22: Int = input3.get(inPos3);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.widWater = var22;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speedWater = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.waterSurfaceY = float2;
    }
}
