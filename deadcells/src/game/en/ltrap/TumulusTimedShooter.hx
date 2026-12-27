// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import tool.skill.OldSkill;
import level.LevelAudio.Event;
class TumulusTimedShooter extends en.LevelTrap {
    public static var __eclids: Array<Int> = [1621, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(TumulusTimedShooter);

    public var ang: Float;
    public var tickS: Float;
    public var offsetF: Float;
    public var oldTime: Float;
    public var end: tool.CPoint;
    public var shoot: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, a: Float, tick: Float, offsetS: Null<Float> = 0.0) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.oldTime = this._level.game.ftime;
        this.tickS = tick;
        this.offsetF = cast(offsetS, Float) * 60.0;
        this.ang = a;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.end = new tool.CPoint(this.cx, this.cy);
        var limit: Int = 10;
        while (true) {
            var var17: LevelMap = (this._level == null ? null : this._level.map);
            var endCx: Int = this.end.cx;
            var endCy: Int = this.end.cy;
            if (var17.hasColl(endCx, endCy)) {
                break;
            }
            var var51: Int = limit;
            limit--;
            if (var51 <= 0) {
                break;
            }
            var end3: tool.CPoint = this.end;
            var cx2: Int = end3.cx;
            var var56: Float = Math.cos(this.ang);
            end3.cx = cx2 + Std.int((var56 > 0.0 ? var56 + 0.5 : (var56 < 0.0 ? var56 - 0.5 : 0.0)));
            var end2: tool.CPoint = this.end;
            var cy2: Int = end2.cy;
            var var65: Float = Math.sin(this.ang);
            end2.cy = cy2 + Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0)));
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "sawRotor", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * 10.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * 10.0;
    }

    public override function init(): Void {
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        this.shoot.setTimers(0.4, 0.0, null);
        this.shoot.dynOnChargeStart = () -> this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_shot_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.shoot.dynOnCharging = function(r: Float) {
        var fx2: Fx = this._level.fx;
        var var10: Float = Math.sin(this.ang);
        fx2.warningTumulusTrap(this, (cast 1) * 24.0, (cast 10) * 24.0, var10, r, 16755097);
    };
        this.shoot.dynOnExecute = function(_arg: Float) {
        var var76: Float;
        var var2: Array<Float> = [15.0];
        var rand: libs.Rand = null;
        if (var2.length == 1) {
            if (Cdb.NO_RANDOM) {
                var76 = var2[0];
            } else {
                var var79: Float;
                var79 = var2[0];
                var var85: Float;
                if (rand == null) {
                    var85 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var90: Float;
                    var90 = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = var90;
                    var85 = 0.9 + ((Std.int(var90) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var102: Float;
                var102 = var79 * var85;
                var var116: Float = (Type.typeof(var2[0]) == Type.ValueType.TInt ? Std.int((var102 > 0.0 ? var102 + 0.5 : (var102 < 0.0 ? var102 - 0.5 : 0.0))) : var102);
                var76 = var116;
            }
        } else {
            if (rand == null) {
                var var119: Float;
                var119 = var2[0];
                var var120: Float;
                var120 = var2[1];
                var76 = var119 + Math.random() * (var120 - var119);
            } else {
                var var135: Float;
                var135 = var2[0];
                var var143: Float;
                var143 = (rand.seed * 16807.0) % 2147483647.0;
                rand.seed = var143;
                var76 = var135 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * (var2[1] - var135);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var76, null);
        atk.addTag(19);
        (new en.bu.Saw(this, atk, this.ang, 0.5)).init();
        var audioRecv: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_shot.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    };
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function _isOnScreen(): Bool {
        var viewport3: Viewport;
        var var6: Int;
        var var27: Float;
        if (pr.Game.ME.curLevel == this._level && this._level.viewport != null) {
            viewport3 = this._level.viewport;
            var6 = 100;
            var var26: Float = (this.cx + this.xr) * 24.0 - viewport3.x;
            var27 = (var26 < 0.0 ? -var26 : var26);
        } else {
            return false;
        }
        var var15: Bool;
        if ((viewport3.wid >> 1) + var6 >= var27) {
            var var42: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport3.y;
            var15 = (var42 < 0.0 ? -var42 : var42) <= ((viewport3.hei >> 1) + var6 : Float);
        } else {
            var15 = false;
        }
        var viewport2: Viewport;
        var var51: Int;
        var var61: Float;
        if (!var15) {
            viewport2 = this._level.viewport;
            var51 = 100;
            var var59: Float = (this.end.cx + 0.5) * 24.0 - viewport2.x;
            var61 = (var59 < 0.0 ? -var59 : var59);
        } else {
            return true;
        }
        var var75: Float;
        if ((viewport2.wid >> 1) + var51 >= var61) {
            var var74: Float = (this.end.cy + 0.5) * 24.0 - viewport2.y;
            var75 = (var74 < 0.0 ? -var74 : var74);
        } else {
            return false;
        }
        return var75 <= (viewport2.hei >> 1) + var51;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (this.cx + this.xr) * 24.0;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var spr4: HSprite = this.spr;
        spr4.posChanged = true;
        spr4.rotation = this.ang;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.oldTime = this._level.game.ftime;
        if (this.isOutOfGame) {
            this.shoot.interrupt();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var oldTimeRatio: Int = Std.int((this.oldTime - this.offsetF) / (this.tickS * 60.0));
        var currentTimeRatio: Int = Std.int((this._level.game.ftime - this.offsetF) / (this.tickS * 60.0));
        if (!this.isOutOfGame && this.shoot.isReady() && oldTimeRatio != currentTimeRatio) {
            this.shoot.prepare(null);
        }
        this.oldTime = this._level.game.ftime;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return TumulusTimedShooter.__eclids;
    }

    public override function getCLID(): Int {
        return TumulusTimedShooter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var ang2: Float = this.ang;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), ang2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ang2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var tickS2: Float = this.tickS;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), tickS2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, tickS2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var offsetF2: Float = this.offsetF;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), offsetF2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, offsetF2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var oldTime2: Float = this.oldTime;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), oldTime2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, oldTime2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        __ctx.addKnownRef(this.end);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tickS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offsetF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("oldTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("end");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(TumulusTimedShooter.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tickS = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.offsetF = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.oldTime = float4;
        this.end = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
    }
}
