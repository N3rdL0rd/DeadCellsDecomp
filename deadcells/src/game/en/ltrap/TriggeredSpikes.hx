// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;

class TriggeredSpikes extends en.ltrap.Spikes {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.TriggeredSpikes);
    public static var __eclids: Array<Int> = [38199, 22462, 41441, 38538];

    public var triggerId: String;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float, spikeDirection: Int, natural: Null<Bool> = false, inGround: Null<Bool> = true, variant: String) {
        super(l, x, y, ang, spikeDirection, natural, inGround, variant);
        this.triggerId = null;
    }

    public override function goIn(instant: Bool): Void {
        var var16: Bool;
        var var18: LevelMap;
        var var66: LevelMap;
        var var73: LevelMap;
        super.goIn(instant);
        var var5: Float = this.ang;
        while (var5 < -3.141592653589793) {
            var5 += 6.283185307179586;
        }
        while (var5 > 3.141592653589793) {
            var5 -= 6.283185307179586;
        }
        var var29: Float = 1.57;
        while (var29 < -3.141592653589793) {
            var29 += 6.283185307179586;
        }
        while (var29 > 3.141592653589793) {
            var29 -= 6.283185307179586;
        }
        var var35: Float = var5 - var29;
        while (var35 < -3.141592653589793) {
            var35 += 6.283185307179586;
        }
        while (var35 > 3.141592653589793) {
            var35 -= 6.283185307179586;
        }
        if (!(0.2 >= (var35 < 0.0 ? -var35 : var35))) {
            var var11: Float = this.ang;
            while (var11 < -3.141592653589793) {
                var11 += 6.283185307179586;
            }
            while (var11 > 3.141592653589793) {
                var11 -= 6.283185307179586;
            }
            var var50: Float = 3.14;
            while (var50 < -3.141592653589793) {
                var50 += 6.283185307179586;
            }
            while (var50 > 3.141592653589793) {
                var50 -= 6.283185307179586;
            }
            var var56: Float = var11 - var50;
            while (var56 < -3.141592653589793) {
                var56 += 6.283185307179586;
            }
            while (var56 > 3.141592653589793) {
                var56 -= 6.283185307179586;
            }
            var16 = (var56 < 0.0 ? -var56 : var56) <= -1.57;
        } else {
            var16 = true;
        }
        if (var16) {
            if (this._level == null) {
                var18 = null;
            } else {
                var18 = this._level.map;
            }
            var18.removeSpot(21, this.cx, this.cy);
            if (this._level == null) {
                var66 = null;
            } else {
                var66 = this._level.map;
            }
            var66.removeSpot(21, this.cx, this.cy + 1);
            if (this._level == null) {
                var73 = null;
            } else {
                var73 = this._level.map;
            }
            var73.removeSpot(21, this.cx, this.cy + 2);
        }
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        var var19: Bool;
        var var21: LevelMap;
        var var71: LevelMap;
        var var80: LevelMap;
        super.goOut(instant, ignoreOnOut);
        var var8: Float = this.ang;
        while (var8 < -3.141592653589793) {
            var8 += 6.283185307179586;
        }
        while (var8 > 3.141592653589793) {
            var8 -= 6.283185307179586;
        }
        var var31: Float = 1.57;
        while (var31 < -3.141592653589793) {
            var31 += 6.283185307179586;
        }
        while (var31 > 3.141592653589793) {
            var31 -= 6.283185307179586;
        }
        var var37: Float = var8 - var31;
        while (var37 < -3.141592653589793) {
            var37 += 6.283185307179586;
        }
        while (var37 > 3.141592653589793) {
            var37 -= 6.283185307179586;
        }
        if (!(0.2 >= (var37 < 0.0 ? -var37 : var37))) {
            var var14: Float = this.ang;
            while (var14 < -3.141592653589793) {
                var14 += 6.283185307179586;
            }
            while (var14 > 3.141592653589793) {
                var14 -= 6.283185307179586;
            }
            var var52: Float = 3.14;
            while (var52 < -3.141592653589793) {
                var52 += 6.283185307179586;
            }
            while (var52 > 3.141592653589793) {
                var52 -= 6.283185307179586;
            }
            var var58: Float = var14 - var52;
            while (var58 < -3.141592653589793) {
                var58 += 6.283185307179586;
            }
            while (var58 > 3.141592653589793) {
                var58 -= 6.283185307179586;
            }
            var19 = (var58 < 0.0 ? -var58 : var58) <= -1.57;
        } else {
            var19 = true;
        }
        if (var19) {
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var21.addSpot(21, this.cx, this.cy);
            if (this._level == null) {
                var71 = null;
            } else {
                var71 = this._level.map;
            }
            var71.addSpot(21, this.cx, this.cy + 1);
            if (this._level == null) {
                var80 = null;
            } else {
                var80 = this._level.map;
            }
            var80.addSpot(21, this.cx, this.cy + 2);
        }
    }

    public function toggle(instant: Bool, ignoreOnOut: Bool = false): Bool {
        if (this.inGround) {
            this.goOut(instant, ignoreOnOut);
            this._level.fx.triggerSpikes((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.ang + Math.PI / 2.0);
        } else {
            this.goIn(instant);
        }
        return this.inGround;
    }

    public override function getCLID(): Int {
        return en.ltrap.TriggeredSpikes.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var triggerId2: String = this.triggerId;
        if (triggerId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(triggerId2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("triggerId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.TriggeredSpikes.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: String;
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
        if (var11 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var11 - 1, null);
            __ctx.inPos += var11 - 1;
        }
        this.triggerId = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggeredSpikes.__eclids;
    }
}
