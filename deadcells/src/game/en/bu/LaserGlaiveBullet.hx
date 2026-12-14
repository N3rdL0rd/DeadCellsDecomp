// This file has been completely decompiled.
package en.bu;
class LaserGlaiveBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [46795, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.LaserGlaiveBullet);

    public var hitEntities: Array<Entity>;
    public var bounceCount: Int;
    public var speed: Float;
    public var bounceDmgMul: Float;
    public var critBounce: Int;
    public var currentHitFrame: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, speed: Float, bounceDmgMul: Float, critBounce: Int, pierceCount: Int) {
        this.bounceCount = 0;
        super(from, atk, ang, speed, null);
        this.switchToMagicOnPierce = false;
        this.pierceCount += pierceCount;
        this.speed = speed;
        this.bounceDmgMul = bounceDmgMul;
        this.critBounce = critBounce;
        this.hitEntities = ([] : Array<Entity>);
        this.hitFrequency = 0.15;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "laserGlaive", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.bulletRotation += 0.4 * this.dir * super.get_tmod();
    }

    public override function onTouch(e: Entity): Void {
        if (this.currentHitFrame == hxd.Timer.frameCount) {
            return;
        }
        super.onTouch(e);
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        this.currentHitFrame = hxd.Timer.frameCount;
        if (this.atk.isSuccess()) {
            this._level.fx.playWeaponFx(e, "fxAtkALaserGlaive_hit", 1.0, null, null, null);
            if (this.pierceCount > 0) {
                this.hitEntities.remove(e);
                this.hitEntities.push(e);
                this.bounce();
                this.ignoreWalls = true;
            } else {
                super.destroy();
            }
        }
    }

    public override function onCooldownEnd(cooldownName: String, subIndex: Int): Void {
        if (cooldownName == "laserGlaiveFreeze") {
            this.isFreeze = false;
        }
    }

    public function bounce(): Void {
        var ang: Float;
        var atk2: tool.atk.AttackData;
        var cdInst: tool.Cooldown.CdInst;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.removeIf(function(e: Entity): Bool {
        var var8: Entity;
        if (!Std.is(e, en.inter.Door) && !Std.is(e, en.inter.HiddenBlock)) {
            var arg0HitEntities: Array<Dynamic> = this.hitEntities;
            var8 = arg0HitEntities[arg0HitEntities.length - 1];
        } else {
            return true;
        }
        return e == var8;
    });
        th.filterByDistance(this.maxDist * 0.041666666666666664, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, false, null);
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        for (ent in this.hitEntities) {
            th.scoreOne(ent, -1000.0);
        }
        var t: Entity = th.getBest();
        if (t == null) {
            super.destroy();
            return;
        }
        if (t == null) {
            ang = 0.0;
        } else {
            ang = Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (t.cx + t.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.dx = Math.cos(ang) * 0.9 * this.speed;
        this.dy = Math.sin(ang) * 0.9 * this.speed;
        this.bounceCount++;
        if (this.bounceCount == this.critBounce) {
            this.atk.addTag(2);
        } else {
            if (this.bounceCount >= this.critBounce + 1) {
                atk2 = this.atk;
                atk2.critMul *= this.bounceDmgMul;
            }
        }
        this.isFreeze = true;
        var cd2: tool.Cooldown = this.cd;
        var var109: Float = Math.ffloor(3.0 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1367343104);
        if (get2 == null || var109 >= get2.frames || !false) {
            if (var109 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var109;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1367343104, var109);
                    cd2.fastCheck.set(1367343104, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.LaserGlaiveBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.LaserGlaiveBullet.__clid;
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
        var hitEntities2: Array<Entity> = cast this.hitEntities;
        if (hitEntities2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var24: Int = hitEntities2.length + 1;
            if (var24 >= 0 && var24 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var24;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var24);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in hitEntities2) {
                __ctx.addKnownRef(var11);
            }
        }
        var bounceCount2: Int = this.bounceCount;
        if (bounceCount2 >= 0 && bounceCount2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = bounceCount2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), bounceCount2);
            @:privateAccess out8.pos += 4;
        }
        var speed2: Float = this.speed;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var bounceDmgMul2: Float = this.bounceDmgMul;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), bounceDmgMul2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, bounceDmgMul2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var critBounce2: Int = this.critBounce;
        if (critBounce2 >= 0 && critBounce2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = critBounce2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out12.b);
            var pos8: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos8 + 1;
            b8[pos8] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), critBounce2);
            @:privateAccess out13.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hitEntities");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.fieldsNames.push("bounceCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bounceDmgMul");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("critBounce");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.LaserGlaiveBullet.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.bounceCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<Entity>;
        var e0: Entity;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var21: Int = input2.get(inPos2);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var21 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<Entity>);
            var var32: Int = var21 - 1;
            for (var11 in 0...var32) {
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var8[var11] = e0;
            }
        }
        this.hitEntities = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var36: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var38: Int = input3.get(inPos3);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bounceCount = var38;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bounceDmgMul = float2;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var58: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var60: Int = input4.get(inPos4);
        if (var60 == 128) {
            var60 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.critBounce = var60;
    }
}
