// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.AnimManager;
class RandomLoopPainting extends en.deco.paintings.AnimatedPaintingBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.paintings.RandomLoopPainting);
    public static var __eclids: Array<Int> = [46756, 19924, 56110, 38538];

    public var minDelayS: Float;
    public var maxDelayS: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, _group: String, _minDelayS: Float, _maxDelayS: Float, _speed: Float, _hasNorm: Bool = false) {
        super(lvl, x, y, _group, _speed, _hasNorm);
        this.minDelayS = _minDelayS;
        this.maxDelayS = _maxDelayS;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.randomAnimCheck();
    }

    public function randomAnimCheck(): Void {
        var var22: Float;
        var cdInst: tool.Cooldown.CdInst;
        if (this.cd.fastCheck.exists(828375040)) {
            return;
        }
        this.spr.get_anim().play(this.group, null, null).onEnd(() -> this.spr.setFrame(0));
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        var minDelayS2: Float = this.minDelayS;
        var var39: Float = this.maxDelayS - minDelayS2;
        if (null == null) {
            var22 = Math.random();
        } else {
            var22 = (null : () -> Dynamic)();
        }
        var delay: Float = minDelayS2 + var39 * var22;
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = Math.ffloor(delay * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(828375040);
        if (get2 == null || !(var47 < get2.frames) || !false) {
            if (var47 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var47;
                } else {
                    cdInst = new tool.Cooldown.CdInst(828375040, var47);
                    cd2.fastCheck.set(828375040, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.deco.paintings.RandomLoopPainting.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var minDelayS2: Float = this.minDelayS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), minDelayS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, minDelayS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var maxDelayS2: Float = this.maxDelayS;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), maxDelayS2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, maxDelayS2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("minDelayS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("maxDelayS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.paintings.RandomLoopPainting.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.minDelayS = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxDelayS = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.RandomLoopPainting.__eclids;
    }
}
