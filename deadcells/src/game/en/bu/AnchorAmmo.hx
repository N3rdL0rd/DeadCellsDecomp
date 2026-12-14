// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.HSprite;
class AnchorAmmo extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.AnchorAmmo);
    public static var __eclids: Array<Int> = [5181, 38538];

    public var dr: Float;
    public var ang: Float;
    public var shakeRotSpd: Float;
    public var baseAng: Float;
    public var snapOff: { var dir: Int; var ox: Float; var oy: Float; };
    public var stuckInWall: Bool;
    public var fromMob: en.mob.AnchorGuy;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, from: Entity, innerColor: Int, outerColor: Int) {
        this.stuckInWall = false;
        this.shakeRotSpd = 0.07;
        this.ang = 0.0;
        this.dr = 0.0;
        super(lvl, x, y);
        super.cancelVelocities();
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.isAlwaysUpdated = true;
        this.fromMob = (cast from : en.mob.AnchorGuy);
        if (this.fromMob == null) {
            super.destroy();
            return;
        }
        this.fromMob.anchorAmmo = this;
        this.fromMob.anchorBullet = null;
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "AnchorWeapon", (Const.DP_ROOM_FRONT : Float), null, null, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.ang;
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
    }

    public function stickInWall(b: en.Bullet): Void {
        var var11: LevelMap;
        var var13: Bool;
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        super.disableAllPhysics();
        super.cancelVelocities();
        this.baseAng = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var tries: Int = 72;
        while (true) {
            var var35: Int = tries;
            tries--;
            if (var35 > 0) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var13 = cx2 < 0 || cx2 >= var11.wid || cy2 < 0 || cy2 >= var11.hei || var11.collisions[cx2 + cy2 * var11.wid] & 1 != 0;
            } else {
                var13 = false;
            }
            if (!var13) {
                break;
            }
            this.xr += Math.cos(this.baseAng + 3.14) * 0.1;
            this.yr += Math.sin(this.baseAng + 3.14) * 0.1;
            while (this.xr > 1.0) {
                this.cx++;
                this.xr -= 1.0;
            }
            while (this.xr < 0.0) {
                this.cx--;
                this.xr += 1.0;
            }
            while (this.yr > 1.0) {
                this.cy++;
                this.yr -= 1.0;
            }
            while (this.yr < 0.0) {
                this.cy--;
                this.yr += 1.0;
            }
        }
        if (tries <= 0) {
            super.setPosCase(b.lastStablePt.cx, b.lastStablePt.cy, null, null);
        }
        this.xr += Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.yr += Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.stuckInWall = true;
    }

    public override function onTouchGround(): Void {
        if (this.hasGravity) {
            var var5: Float = this.ang;
            while (var5 < -3.141592653589793) {
                var5 += 6.283185307179586;
            }
            while (var5 > 3.141592653589793) {
                var5 -= 6.283185307179586;
            }
            var var20: Float = 0.0;
            while (var20 < -3.141592653589793) {
                var20 += 6.283185307179586;
            }
            while (var20 > 3.141592653589793) {
                var20 -= 6.283185307179586;
            }
            var var26: Float = var5 - var20;
            while (var26 < -3.141592653589793) {
                var26 += 6.283185307179586;
            }
            while (var26 > 3.141592653589793) {
                var26 -= 6.283185307179586;
            }
            var horiz: Float = ((var26 < 0.0 ? -var26 : var26) <= 1.57 ? 0.0 : 3.14);
            this.dr *= 0.7;
            this.dy = 0.0;
            this.dr = 0.0;
            this.ang = horiz + Math.random() * 0.05 * (Std.random(2) * 2 - 1);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1889533952);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        if (!this.hasGravity) {
            var ang2: Float = this.ang;
            var var22: Float = this.baseAng;
            while (var22 < -3.141592653589793) {
                var22 += 6.283185307179586;
            }
            while (var22 > 3.141592653589793) {
                var22 -= 6.283185307179586;
            }
            var var28: Float = ang2;
            while (var28 < -3.141592653589793) {
                var28 += 6.283185307179586;
            }
            while (var28 > 3.141592653589793) {
                var28 -= 6.283185307179586;
            }
            var var34: Float = var22 - var28;
            while (var34 < -3.141592653589793) {
                var34 += 6.283185307179586;
            }
            while (var34 > 3.141592653589793) {
                var34 -= 6.283185307179586;
            }
            if (var34 > 0.1) {
                this.dr += this.shakeRotSpd * super.get_tmod();
            }
            var ang3: Float = this.ang;
            var var47: Float = this.baseAng;
            while (var47 < -3.141592653589793) {
                var47 += 6.283185307179586;
            }
            while (var47 > 3.141592653589793) {
                var47 -= 6.283185307179586;
            }
            var var53: Float = ang3;
            while (var53 < -3.141592653589793) {
                var53 += 6.283185307179586;
            }
            while (var53 > 3.141592653589793) {
                var53 -= 6.283185307179586;
            }
            var var59: Float = var47 - var53;
            while (var59 < -3.141592653589793) {
                var59 += 6.283185307179586;
            }
            while (var59 > 3.141592653589793) {
                var59 -= 6.283185307179586;
            }
            if (var59 < -0.1) {
                this.dr -= this.shakeRotSpd * super.get_tmod();
            }
            this.shakeRotSpd *= Math.pow(0.94, super.get_tmod());
            this.dr *= Math.pow(0.93, super.get_tmod());
        }
        this.ang += this.dr * super.get_tmod();
        this.dr *= Math.pow(0.98, super.get_tmod());
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.rotation = this.ang;
        if (this.fromMob == null) {
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.destroyed) {
            return;
        }
    }

    public override function getCLID(): Int {
        return en.bu.AnchorAmmo.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out7: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out8: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out9: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out11: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out12: haxe.io.BytesBuffer;
        var bytesAlignBuffer5: hl.Bytes;
        var bytesAlignBuffer6: hl.Bytes;
        super.serialize(__ctx);
        var dr2: Float = this.dr;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), dr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dr2);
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
        var shakeRotSpd2: Float = this.shakeRotSpd;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), shakeRotSpd2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, shakeRotSpd2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var baseAng2: Float = this.baseAng;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), baseAng2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, baseAng2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var v: { var dir: Int; var ox: Float; var oy: Float; } = this.snapOff;
        if (v == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out6.b);
            var pos2: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            var var125: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b3 = (@:privateAccess out7.b);
                pos3 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos3 + 1;
                b3[pos3] = var125;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b4 = (@:privateAccess out8.b);
                pos4 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos4 + 1;
                b4[pos4] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var125);
                @:privateAccess out9.pos += 4;
            }
            var vDir: Int = v.dir;
            if (vDir >= 0 && vDir < 128) {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b5 = (@:privateAccess out10.b);
                pos5 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos5 + 1;
                b5[pos5] = vDir;
            } else {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b6 = (@:privateAccess out11.b);
                pos6 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos6 + 1;
                b6[pos6] = 128;
                out12 = __ctx.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), vDir);
                @:privateAccess out12.pos += 4;
            }
            var vOx: Float = v.ox;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            if ((@:privateAccess out13.pos) & 3 == 0) {
                (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), vOx);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, vOx);
                ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out13.pos += 4;
            var vOy: Float = v.oy;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            if ((@:privateAccess out14.pos) & 3 == 0) {
                (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), vOy);
            } else {
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, vOy);
                ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out14.pos += 4;
        }
        var var239: Int = (this.stuckInWall ? 1 : 0);
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
            (@:privateAccess out15.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out15.b);
        var pos7: Int = (@:privateAccess out15.pos);
        @:privateAccess out15.pos = pos7 + 1;
        b7[pos7] = var239;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shakeRotSpd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("baseAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("snapOff");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "dir", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[1] = cast { name: "ox", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "oy", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("stuckInWall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.AnchorAmmo.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.dr = 0.0;
        this.ang = 0.0;
        this.shakeRotSpd = 0.07;
        this.stuckInWall = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shakeRotSpd = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseAng = float4;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var37: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var39: Int = input2.get(inPos2);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var39;
        if (var39 == 0) {
            this.snapOff = null;
        } else {
            fbits--;
            var input3: haxe.io.Bytes = __ctx.input;
            var inPos3: Int = __ctx.inPos;
            var var48: Int = inPos3;
            __ctx.inPos = inPos3 + 1;
            var dir: Int = input3.get(inPos3);
            if (dir == 128) {
                dir = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var ox: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var oy: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.snapOff = { dir: dir, ox: ox, oy: oy };
        }
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.stuckInWall = input4.get(inPos4) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.AnchorAmmo.__eclids;
    }
}
