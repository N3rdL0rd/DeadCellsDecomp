// This file has been completely decompiled.
package tool;

class TierDistribution implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.TierDistribution);

    public var droppedDef: Int;
    public var droppedWeapon: Int;
    public var droppedActive: Int;
    public var __uid: Int;

    public function new() {
        var var5: Int = hxbit.Serializer.SEQ << 24;
        var var8: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var8;
        this.__uid = var5 | var8;
        this.droppedDef = this.droppedWeapon = this.droppedActive = 0;
    }

    public function registerPick(k: String, n: Null<Int> = 1): Void {
        var i: Int = 0;
        while (i < cast(n, Int)) {
            i++;
            switch (k) {
                case "BrutalityUp":
                    this.droppedWeapon++;
                case "SurvivalUp":
                    this.droppedDef++;
                case "TacticUp":
                    this.droppedActive++;
                default:
                    throw "Unknown item " + k + " registered in TierDistrib";
            }
        }
    }

    public function getCLID(): Int {
        return tool.TierDistribution.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var droppedDef2: Int = this.droppedDef;
        if (droppedDef2 >= 0 && droppedDef2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = droppedDef2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), droppedDef2);
            @:privateAccess out4.pos += 4;
        }
        var droppedWeapon2: Int = this.droppedWeapon;
        if (droppedWeapon2 >= 0 && droppedWeapon2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = droppedWeapon2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), droppedWeapon2);
            @:privateAccess out7.pos += 4;
        }
        var droppedActive2: Int = this.droppedActive;
        if (droppedActive2 >= 0 && droppedActive2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = droppedActive2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), droppedActive2);
            @:privateAccess out10.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("droppedDef");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("droppedWeapon");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("droppedActive");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.TierDistribution.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.droppedDef = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.droppedWeapon = var21;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var30: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var32: Int = input4.get(inPos4);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.droppedActive = var32;
    }
}
