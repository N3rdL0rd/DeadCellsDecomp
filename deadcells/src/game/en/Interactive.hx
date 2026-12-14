// This file has been completely decompiled.
package en;

class Interactive extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Interactive);
    public static var __eclids: Array<Int> = [47977, 38538];

    public var triggerability: Triggerability;
    public var triggerId: String;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 24.0;
        this.baseWeight = 0.0;
        this.triggerability = Triggerability.Never;
        this.triggerId = null;
        this.setAffectS(21, 99999.0, 0.0, null);
        this.setAffectS(18, 99999.0, 0.0, null);
        this.colLayer = 4;
    }

    public function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 8, 23, 88, 89, 90, 91, 92, 93, 94, 95, 102, 103, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 137:
            case 96, 97, 98, 99, 100, 101, 104, 105:
                super.setAffectS(x, sec, val, ignoreResist);
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (by.collisionMode != CollisionMode.Ladder && by.collisionMode != CollisionMode.WallGrab) {
            return !by.cd.fastCheck.exists(354418688);
        }
        return false;
    }

    public function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return false;
    }

    public function onActivateHomunculus(by: en.Homunculus): Void {
    }

    public function onFocusHomunculus(by: en.Homunculus): Void {
    }

    public override function getCLID(): Int {
        return en.Interactive.__clid;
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
        hxbit.enumSer.Macros.Triggerability.doSerialize(__ctx, this.triggerability);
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
            var var19: Int = ofString2.length + 1;
            if (var19 >= 0 && var19 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var19;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var19);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("triggerability");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("Triggerability"));
        schema.fieldsNames.push("triggerId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Interactive.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: String;
        super.unserialize(__ctx);
        var __e: Triggerability = hxbit.enumSer.Macros.Triggerability.doUnserialize(__ctx);
        this.triggerability = __e;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var6: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var12 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var12 - 1, null);
            __ctx.inPos += var12 - 1;
        }
        this.triggerId = var9;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Interactive.__eclids;
    }
}
