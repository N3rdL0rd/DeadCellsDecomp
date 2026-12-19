// This file has been completely decompiled.
package en.bu;

class Homing extends en.Bullet {
    public static var __eclids: Array<Int> = [19797, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Homing);

    public var target: Entity;
    public var baseSpeed: Float;
    public var speed: Float;
    public var ang: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, t: Entity) {
        this.baseSpeed = 0.045;
        super(from, atk, 0.0, null, null);
        this.parent = from;
        super.set_team(from._team);
        this.target = t;
        this.ignoreWalls = true;
        this.frict = 1.0;
        this.speed = this.baseSpeed;
        this.radius = 24.0;
        if (this.target == null) {
            this.ang = -(Math.random() * 3.14);
            this.disabled = true;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "smallArrow", cast 1, 0.5, null, null, null, null);
    }

    public override function defaultCanHit(e: Entity): Bool {
        if (super.defaultCanHit(e)) {
            return this.target == null || e == this.target;
        }
        return false;
    }

    public function canHome(): Bool {
        if (!this.disabled && this.target != null && this.target.life > 0 && this.target._targetable) {
            return this.target.canBeHit();
        }
        return false;
    }

    public function onCantHome(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.canHome()) {
            var target2: Entity = this.target;
            var var4: Float;
            if (target2 == null) {
                var4 = 0.0;
            } else {
                var4 = Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target2.cx + target2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            this.ang = var4;
        } else {
            this.onCantHome();
        }
        this.dx = Math.cos(this.ang) * this.speed;
        this.dy = Math.sin(this.ang) * this.speed;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Homing.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Homing.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
        var baseSpeed2: Float = this.baseSpeed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), baseSpeed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseSpeed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var speed2: Float = this.speed;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), speed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, speed2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var ang2: Float = this.ang;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), ang2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, ang2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("baseSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.Homing.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.baseSpeed = 0.045;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseSpeed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float3;
    }
}
