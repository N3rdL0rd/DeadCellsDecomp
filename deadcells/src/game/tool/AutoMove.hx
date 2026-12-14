// This file has been completely decompiled.
package tool;

class AutoMove implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.AutoMove);

    public var speed: Float;
    public var parent: Entity;
    public var __uid: Int;

    public function new(entity: Entity) {
        var var7: Int = hxbit.Serializer.SEQ << 24;
        var var10: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var10;
        this.__uid = var7 | var10;
        this.speed = 1.0;
        this.parent = entity;
        this.init();
    }

    public function goto(cx: Int, cy: Int): Bool {
        throw "Not implemented";
    }

    public function gotoPixel(x: Float, y: Float, linearSpeed: Bool = false): Bool {
        throw "Not implemented";
    }

    public function stop(): Void {
        throw "Not implemented";
    }

    public function update(): Void {
        throw "Not implemented";
    }

    public function canGoto(cx: Int, cy: Int): Bool {
        throw "Not implemented";
    }

    public function hasTarget(): Bool {
        throw "Not implemented";
    }

    public function getNextPoint(): tool.CPoint {
        throw "Not implemented";
    }

    public function init(): Void {
    }

    public function getCLID(): Int {
        return tool.AutoMove.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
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
        __ctx.addKnownRef(this.parent);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("parent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.AutoMove.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.speed = 1.0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        this.parent = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }
}
