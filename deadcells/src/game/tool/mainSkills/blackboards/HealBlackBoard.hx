// This file has been completely decompiled.
package tool.mainSkills.blackboards;

class HealBlackBoard extends tool.mainSkills.blackboards.MainSkillBlackBoard {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.blackboards.HealBlackBoard);

    public var healings: Int;

    public function new() {
        super();
        this.healings = super.get_game().data.healings;
    }

    public function get_maxHealings(): Int {
        var data2: tool.GameData = super.get_game().data;
        if (data2.cgData != null && super.get_game().data.cgData.numMaxPotions >= 0) {
            return super.get_game().data.cgData.numMaxPotions;
        }
        return super.get_user().itemMeta.getHealingsCount();
    }

    public override function getCLID(): Int {
        return tool.mainSkills.blackboards.HealBlackBoard.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var healings2: Int = this.healings;
        if (healings2 >= 0 && healings2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = healings2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), healings2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("healings");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.blackboards.HealBlackBoard.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.healings = var8;
    }
}
