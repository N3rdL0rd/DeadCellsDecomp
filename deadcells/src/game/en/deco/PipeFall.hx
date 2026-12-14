// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class PipeFall extends en.Deco {
    public static var __eclids: Array<Int> = [33483, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.PipeFall);

    public var cont: h2d.Object<Dynamic>;
    public var water: h2d.Bitmap;
    public var top: HSprite;
    public var spec: HSprite;
    public var heiWater: Int;
    public var widWater: Int;
    public var speedWater: Float;
    public var waterSurfaceY: Float;
    public var forCastle: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, h: Int, _bForCastle: Bool = false) {
        var var19: LevelMap;
        this.forCastle = false;
        super(lvl, x, y);
        if (!_bForCastle) {
            this.hei = 24 * (h + 4);
            this.heiWater = Std.int(24.0 * (1.0 + Math.random() * (h - 3 - 1.0)));
        } else {
            this.heiWater = h * 24;
            this.forCastle = true;
        }
        if (this._level == null) {
            var19 = null;
        } else {
            var19 = this._level.map;
        }
        this.waterSurfaceY = var19.getWaterSurfaceY(this.cx, this.cy);
    }

    public override function initGfx(): Void {
        var var7: Null<Float>;
        var var26: LevelMap;
        var var68: Float;
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var var6: Null<Float> = 0.5;
        if (this.forCastle) {
            var7 = 0.5;
        } else {
            var7 = cast 1;
        }
        super.initSprite(slib2, "pipeFront", var6, var7, Const.DP_ROOM_WALLS, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        this.widWater = tileWater.width;
        if (this._level == null) {
            var26 = null;
        } else {
            var26 = this._level.map;
        }
        var color: Int = var26.biome.water;
        this.cont = new h2d.Object<Dynamic>(null);
        var cont2: h2d.Object<Dynamic> = this.cont;
        cont2.posChanged = true;
        if (this.spr != null) {
            var68 = this.spr.x;
        } else {
            var68 = (this.cx + this.xr) * 24.0;
        }
        cont2.x = var68;
        cont2.posChanged = true;
        cont2.y = this.waterSurfaceY - this.heiWater;
        var cont3: h2d.Object<Dynamic> = this.cont;
        var var79: Float = 0.6 + Math.random() * 0.20000000000000007;
        cont3.posChanged = true;
        cont3.scaleX = var79;
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(this.widWater, this.heiWater);
        this.water = new h2d.Bitmap(tileWater, this.cont);
        this.water.set_tileWrap(true);
        var var89: Float = 0.5 + Math.random() * 0.19999999999999996;
        this.water.alpha = var89;
        var water2: h2d.Bitmap = this.water;
        water2.posChanged = true;
        water2.x = -32.0;
        var waterColor: h3d.Vector = this.water.color;
        var var94: pr.Level = this._level;
        var var29: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (var29 >> 16 & 255) / 255.0;
        waterColor.y = (var29 >> 8 & 255) / 255.0;
        waterColor.z = (var29 & 255) / 255.0;
        waterColor.w = (var29 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(this.water, "MainBackWalls", true);
        var var120: Null<Float> = 0.5;
        var var122: Null<Float> = cast 1;
        if (var122 == null) {
            var122 = 0.0;
        }
        if (var120 == null) {
            var120 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "pipeWaterTop", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var120, Float);
        pivot2.centerFactorY = cast(var122, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.top = hSprite;
        var top2: HSprite = this.top;
        top2.posChanged = true;
        top2.x = this.cont.x;
        top2.posChanged = true;
        top2.y = this.cont.y;
        var top3: HSprite = this.top;
        top3.posChanged = true;
        top3.scaleX = this.cont.scaleX;
        this.top.alpha = this.water.alpha;
        var topColor: h3d.Vector = this.top.color;
        var var153: Null<Float> = 1.0;
        if (var153 == null) {
            var153 = 1.0;
        }
        var var33: Int = Std.int(cast(var153, Float) * 255.0) << 24 | color;
        topColor.x = (var33 >> 16 & 255) / 255.0;
        topColor.y = (var33 >> 8 & 255) / 255.0;
        topColor.z = (var33 & 255) / 255.0;
        topColor.w = (var33 >>> 24) / 255.0;
        this._level.scroller.addChildAt(this.top, Const.DP_ROOM_BACK_DECO);
        var var187: Null<Float> = 0.5;
        var var189: Null<Float> = 0.5;
        if (var189 == null) {
            var189 = 0.0;
        }
        if (var187 == null) {
            var187 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "pipeWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var187, Float);
        pivot3.centerFactorY = cast(var189, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.spec = hSprite2;
        this.spec.get_anim().play("pipeWaterSpec", null, null).loop(null);
        this.spec.get_anim().genSpeed = 0.2;
        var spec2: HSprite = this.spec;
        spec2.posChanged = true;
        spec2.x = this.cont.x + 3.0;
        spec2.posChanged = true;
        spec2.y = this.cont.y + 8.0;
        var spec3: HSprite = this.spec;
        spec3.posChanged = true;
        spec3.scaleX = this.cont.scaleX;
        var specColor: h3d.Vector = this.spec.color;
        var var229: Null<Float> = 1.0;
        if (var229 == null) {
            var229 = 1.0;
        }
        var var237: Int = Std.int(cast(var229, Float) * 255.0) << 24 | color;
        specColor.x = (var237 >> 16 & 255) / 255.0;
        specColor.y = (var237 >> 8 & 255) / 255.0;
        specColor.z = (var237 & 255) / 255.0;
        specColor.w = (var237 >>> 24) / 255.0;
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
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y = this.cont.y + 31.0;
        this.water.tile.setPosition(0, Std.int(pr.Game.ME.ftime * -this.speedWater));
        var cd2: tool.Cooldown = this.cd;
        var var35: Float = 0.15 * this.cd.baseFps;
        if (cd2.fastCheck.exists(411041792)) {
            var17 = true;
        } else {
            var var40: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(411041792);
            if (get2 == null || var40 >= get2.frames || !false) {
                if (var40 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var40;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(411041792, var40);
                        cd2.fastCheck.set(411041792, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17) {
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.35 + 0.0 * (this.widWater / 3.0), this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.35 + this.widWater / 3.0, this.waterSurfaceY);
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.widWater * 0.35 + 2.0 * (this.widWater / 3.0), this.waterSurfaceY);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.PipeFall.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.PipeFall.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.PipeFall.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.forCastle = false;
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
