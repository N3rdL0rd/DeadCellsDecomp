// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.HSprite;
class HomingBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [7948, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.HomingBullet);

    public var target: Entity;
    public var speed: Float;
    public var ang: Float;

    public function new(from: Entity, target: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float = 1.0, spriteName: String = "smallArrow", lifeDuration: Float) {
        var cdInst: tool.Cooldown.CdInst;
        super(from, atk, ang, 0.0, spriteName);
        this.target = target;
        this.speed = spd;
        this.ang = ang;
        this.hasGravity = false;
        this.maxDist = 99999.0;
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = Math.ffloor(lifeDuration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(700448768);
        if (get2 == null || !(var29 < get2.frames) || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(700448768, var29);
                    cd2.fastCheck.set(700448768, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var targetAng: Float;
        var var13: Float;
        super.fixedUpdate();
        if (this.disabled || this.target == null || this.target.life <= 0) {
            return;
        }
        var curAng: Float = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
        var target2: Entity = this.target;
        if (target2 == null) {
            targetAng = 0.0;
        } else {
            targetAng = Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target2.cx + target2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var diffAng: Float = this.normalizeAngle(targetAng - curAng);
        var var54: Float = -Math.PI;
        var var56: Float = Math.PI;
        if (diffAng < var54) {
            var13 = var54;
        } else {
            if (var56 < diffAng) {
                var13 = var56;
            } else {
                var13 = diffAng;
            }
        }
        this.ang = curAng + var13;
        this.dx += Math.cos(this.ang) * this.speed * 0.05;
        this.dy += Math.sin(this.ang) * this.speed * 0.05;
        var totalSpeed: Float = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
        if (this.speed < totalSpeed) {
            this.dx *= this.speed / totalSpeed;
            this.dy *= this.speed / totalSpeed;
        }
    }

    public override function setSpriteTransform(): Void {
        var var11: Float;
        if (this.spr == null) {
            return;
        }
        var spr2: HSprite = this.spr;
        if (this.dir > 0) {
            var11 = Math.atan2(this.dy, this.dx);
        } else {
            var11 = Math.atan2(this.dy, this.dx) + Math.PI;
        }
        spr2.posChanged = true;
        spr2.rotation = var11 + this.bulletRotation;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "life") {
            super.vanish();
        }
    }

    public function normalizeAngle(ang: Float): Float {
        if (Math.PI < ang) {
            return ang - 2.0 * Math.PI;
        }
        if (-Math.PI >= ang) {
            return ang + 2.0 * Math.PI;
        }
        return ang;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.HomingBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.HomingBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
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
        var ang2: Float = this.ang;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), ang2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ang2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.HomingBullet.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float2;
    }
}
