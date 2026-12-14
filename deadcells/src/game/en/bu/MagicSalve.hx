// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MagicSalve extends en.Bullet {
    public static var __eclids: Array<Int> = [18619, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.MagicSalve);

    public var colorIn: Int;
    public var colorOut: Int;
    public var hasSound: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, cIn: Int, cOut: Int) {
        this.hasSound = true;
        super(from, atk, ang, spd, null);
        this.colorIn = cIn;
        this.colorOut = cOut;
        this.radius = 13.200000000000001;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var63: LibGroup;
        var var21: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "ballArrow") {
            spr2.groupName = "ballArrow";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var63 = lib2.currentGroup;
            } else {
                var63 = lib2.groups.get(groupName3);
            }
            if (var63 == null) {
                var21 = null;
            } else {
                var21 = var63.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        this.sprScaleX = 1.0;
        this.sprScaleY = 0.25;
        this.spr.blendMode = h2d.BlendMode.Add;
        var colorIn2: Int = this.colorIn;
        var var107: Float = colorIn2 >>> 16;
        var var31: Float = var107 + ((16777215 >>> 16) - var107) * 0.7;
        var var117: Float = colorIn2 >>> 8 & 255;
        var var125: Float = var117 + ((16777215 >>> 8 & 255) - var117) * 0.7;
        var var128: Float = colorIn2 & 255;
        var var134: Float = var128 + ((16777215 & 255) - var128) * 0.7;
        var var157: Int = Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) << 16 | Std.int((var125 > 0.0 ? var125 + 0.5 : (var125 < 0.0 ? var125 - 0.5 : 0.0))) << 8 | Std.int((var134 > 0.0 ? var134 + 0.5 : (var134 < 0.0 ? var134 - 0.5 : 0.0)));
        var sprColor: h3d.Vector = this.spr.color;
        var var40: Null<Float> = 1.0;
        if (var40 == null) {
            var40 = 1.0;
        }
        var var166: Int = Std.int(cast(var40, Float) * 255.0) << 24 | var157;
        sprColor.x = (var166 >> 16 & 255) / 255.0;
        sprColor.y = (var166 >> 8 & 255) / 255.0;
        sprColor.z = (var166 & 255) / 255.0;
        sprColor.w = (var166 >>> 24) / 255.0;
    }

    public override function doTail(): Void {
        this._level.fx.tailMagicSalve(this, this.colorIn, this.colorOut);
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var d: Float = 8.0 + Math.random() * 4.0;
        this._level.fx.electricHit((e.cx + e.xr) * 24.0 + Math.cos(a) * d, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.sin(a) * d, this.colorIn);
        super.onTouchValidTarget(e);
    }

    public override function playBlockSound(): Void {
        var var11: Float;
        var var24: Float;
        if (this.hasSound) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/magic_arrow_hit.wav", hxd.res.Sound) : hxd.res.Sound);
            if (this.spr != null) {
                var11 = this.spr.x;
            } else {
                var11 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var24 = this.spr.y;
            } else {
                var24 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(loadCache2, var11, var24, null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicSalve.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.MagicSalve.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var colorIn2: Int = this.colorIn;
        if (colorIn2 >= 0 && colorIn2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = colorIn2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), colorIn2);
            @:privateAccess out4.pos += 4;
        }
        var colorOut2: Int = this.colorOut;
        if (colorOut2 >= 0 && colorOut2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = colorOut2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), colorOut2);
            @:privateAccess out7.pos += 4;
        }
        var var66: Int = (this.hasSound ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var66;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("colorIn");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("colorOut");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hasSound");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.MagicSalve.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasSound = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.colorIn = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.colorOut = var21;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.hasSound = input4.get(inPos4) != 0;
    }
}
