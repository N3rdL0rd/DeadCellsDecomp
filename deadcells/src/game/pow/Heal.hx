// This file has been completely decompiled.
package pow;

import Power;
class Heal extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Heal);

    public var remain: Int;
    public var hps: Float;
    public var tick: Float;

    public function new(owner: Entity, totalHeal: Int, durationS: Null<Float> = 1.0, tick: Null<Float> = 0.1) {
        super(owner, null);
        this.tick = cast(tick, Float);
        if (Std.is(owner, en.Hero) && (cast owner : en.Hero).inventory.hasItem("P_Health")) {
            totalHeal = 0;
        }
        this.hps = totalHeal / cast(durationS, Float);
        this.remain = totalHeal;
        super.setDurationS(99.0);
        owner.customStatuses.remove("affectHeal");
        owner.refreshIcons();
        owner.customStatuses.push("affectHeal");
        owner.refreshIcons();
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.onEnd();
        var owner2: Entity = this.owner;
        owner2.customStatuses.remove("affectHeal");
        owner2.refreshIcons();
        this.onFinish();
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Int;
        var var16: Int;
        var var52: Int;
        var v: Int;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = this.tick * this.cd.baseFps;
        if (cd2.fastCheck.exists(1463812096)) {
            var9 = true;
        } else {
            var var25: Float = Math.ffloor(var22 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1463812096);
            if (get2 == null || var25 >= get2.frames || !false) {
                if (var25 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var25;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1463812096, var25);
                        cd2.fastCheck.set(1463812096, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var var43: Float = this.hps * this.tick;
            if (var43 > 0.0) {
                var47 = Std.int(var43 + 0.5);
                var16 = (var47 < var43 ? var47 + 1 : var47);
            } else {
                if (var43 < 0.0) {
                    var52 = Std.int(var43 - 0.5);
                    var16 = (var52 < var43 ? var52 + 1 : var52);
                } else {
                    var16 = 0;
                }
            }
            var remain2: Int = this.remain;
            if (var16 < remain2) {
                v = var16;
            } else {
                v = remain2;
            }
            this.owner.heal(v);
            this.remain -= v;
            if (this.remain <= 0 && !this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
        }
    }

    public override function getCLID(): Int {
        return pow.Heal.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var remain2: Int = this.remain;
        if (remain2 >= 0 && remain2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = remain2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), remain2);
            @:privateAccess out4.pos += 4;
        }
        var hps2: Float = this.hps;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), hps2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, hps2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var tick2: Float = this.tick;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), tick2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, tick2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("remain");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hps");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tick");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.Heal.__clid);
        return schema;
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
        this.remain = var10;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hps = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tick = float2;
    }

    public dynamic function onFinish(): Void {
    }
}
