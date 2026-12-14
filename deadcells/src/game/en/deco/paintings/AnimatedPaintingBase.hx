// This file has been completely decompiled.
package en.deco.paintings;

class AnimatedPaintingBase extends en.Deco {
    public static var __eclids: Array<Int> = [19924, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.paintings.AnimatedPaintingBase);

    public var speed: Float;
    public var group: String;
    public var hasNorm: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, _group: String, _speed: Float, _hasNorm: Bool = false) {
        super(lvl, x, y);
        this.group = _group;
        this.speed = _speed;
        this.hasNorm = _hasNorm;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.hasNorm) {
            super.initSprite(this._level.slib, this.group, 0.5, 0.5, Const.DP_ROOM_WALLS, true, null, this._level.norm);
        } else {
            super.initSprite(this._level.slib, this.group, 0.5, 0.5, Const.DP_ROOM_WALLS, null, null, null);
        }
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.AnimatedPaintingBase.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.paintings.AnimatedPaintingBase.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out5: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out6: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var speed2: Float = this.speed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var group2: String = this.group;
        if (group2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(group2, null);
            var var46: Int = ofString2.length + 1;
            if (var46 >= 0 && var46 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b3 = (@:privateAccess out4.b);
                pos3 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos3 + 1;
                b3[pos3] = var46;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b4 = (@:privateAccess out5.b);
                pos4 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos4 + 1;
                b4[pos4] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var46);
                @:privateAccess out6.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var var80: Int = (this.hasNorm ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out7.b);
        var pos5: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos5 + 1;
        b5[pos5] = var80;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("group");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("hasNorm");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.paintings.AnimatedPaintingBase.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: String;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var16: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var18: Int = input2.get(inPos2);
        if (var18 == 128) {
            var18 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var18 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var18 - 1, null);
            __ctx.inPos += var18 - 1;
        }
        this.group = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.hasNorm = input3.get(inPos3) != 0;
    }
}
