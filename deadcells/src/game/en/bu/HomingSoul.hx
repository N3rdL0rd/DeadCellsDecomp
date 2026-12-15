// This file has been completely decompiled.
package en.bu;
class HomingSoul extends en.Bullet {
    public static var __eclids: Array<Int> = [3370, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.HomingSoul);

    public var target: Entity;
    public var speed: Float;
    public var ang: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, target: Entity, ang: Float, baseSpeed: Float, lifeDuration: Float) {
        var cdInst: tool.Cooldown.CdInst;
        super(from, atk, 0.0, null, null);
        this.parent = from;
        super.set_team(from._team);
        this.target = target;
        this.speed = baseSpeed;
        this.ang = ang;
        this.frict = 0.95;
        this.radius = 7.199999999999999;
        this.hasGravity = false;
        this.hitFrequency = 0.1;
        this.ignoreWalls = true;
        this.maxDist = 99999.0;
        super.initOrigin(from.get_shootX(), from.get_shootY());
        this.dx = Math.cos(ang) * this.speed;
        this.dy = Math.sin(ang) * this.speed;
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(lifeDuration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(700448768);
        if (get2 == null || !(var43 < get2.frames) || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(700448768, var43);
                    cd2.fastCheck.set(700448768, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "FXAmesChercheuse", 0.5, 0.5, Const.DP_FOREGROUND, false, null, null);
        this.spr.get_anim().play("FXAmesChercheuse", null, null).loop(null);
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
        var var57: Float = -2.0 * Math.PI / 3.0;
        var var62: Float = 2.0 * Math.PI / 3.0;
        if (diffAng < var57) {
            var13 = var57;
        } else {
            if (var62 < diffAng) {
                var13 = var62;
            } else {
                var13 = diffAng;
            }
        }
        this.ang = curAng + var13;
        this.dx += Math.cos(this.ang) * this.speed * 0.12;
        this.dy += Math.sin(this.ang) * this.speed * 0.12;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "life") {
            this.vanish();
        }
    }

    public override function vanish(): Void {
        this._level.fx.electricHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 44799);
        super.vanish();
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var d: Float = 8.0 + Math.random() * 4.0;
        this._level.fx.electricHit((e.cx + e.xr) * 24.0 + Math.cos(a) * d, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.sin(a) * d, 44799);
        super.onTouchValidTarget(e);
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
        return en.bu.HomingSoul.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.HomingSoul.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.HomingSoul.__clid);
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

    public override dynamic function onBlock(byEntity: Bool): Void {
    }
}
