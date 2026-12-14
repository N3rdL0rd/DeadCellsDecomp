// This file has been completely decompiled.
package tool.mv;

class MvFly extends tool.AutoMove {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mv.MvFly);

    public var target: tool.CPoint;
    public var linear: Bool;
    public var tx: Float;
    public var ty: Float;

    public function new(entity: Entity) {
        super(entity);
        var parent2: Entity = this.parent;
        this.tx = (parent2.cx + parent2.xr) * 24.0;
        var parent3: Entity = this.parent;
        this.ty = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
    }

    public override function goto(cx: Int, cy: Int): Bool {
        return this.gotoPixel(cx * 24, cy * 24);
    }

    public override function gotoPixel(x: Float, y: Float, linearSpeed: Bool = false): Bool {
        this.linear = linearSpeed;
        if (this.target == null) {
            this.target = new tool.CPoint(Std.int(x / 24.0), Std.int(y / 24.0));
        } else {
            this.target.cx = Std.int(x / 24.0);
            this.target.cy = Std.int(y / 24.0);
        }
        this.tx = x;
        this.ty = y;
        return true;
    }

    public override function canGoto(cx: Int, cy: Int): Bool {
        return true;
    }

    public override function getNextPoint(): tool.CPoint {
        return this.target;
    }

    public override function hasTarget(): Bool {
        return this.target != null;
    }

    public override function stop(): Void {
        this.target = null;
    }

    public override function update(): Void {
        var var60: Float;
        var var62: Float;
        var parent6: Entity;
        var parent7: Entity;
        if (this.target == null) {
            return;
        }
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        var a: Float = Math.atan2(this.ty - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5), this.tx - (parent3.cx + parent3.xr) * 24.0);
        var s: Float = 0.04 * this.speed;
        if (this.linear) {
            s = this.speed;
        }
        var parent4: Entity = this.parent;
        var var43: Float = (parent4.cx + parent4.xr) * 24.0;
        var parent5: Entity = this.parent;
        var var51: Float = (parent5.cy + parent5.yr) * 24.0 - parent5.hei * 0.5;
        var tx2: Float = this.tx;
        if ((var43 - tx2) * (var43 - tx2) + (var51 - this.ty) * (var51 - this.ty) >= 64.0) {
            if (this.linear) {
                var60 = Math.cos(a);
                this.parent.dx = s * var60;
                var62 = Math.sin(a);
                this.parent.dy = s * var62;
            } else {
                parent6 = this.parent;
                parent6.dx += s * Math.cos(a);
                parent7 = this.parent;
                parent7.dy += s * Math.sin(a);
            }
        } else {
            this.onTargetReached();
        }
    }

    public override function getCLID(): Int {
        return tool.mv.MvFly.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
        var var5: Int = (this.linear ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
        var tx2: Float = this.tx;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), tx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tx2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var ty2: Float = this.ty;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), ty2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ty2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("linear");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("tx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mv.MvFly.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.linear = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float2;
    }

    public dynamic function onTargetReached(): Void {
    }
}
