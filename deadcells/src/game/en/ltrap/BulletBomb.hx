// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import libs.heaps.slib.HSprite;
class BulletBomb extends en.LevelTrap {
    public static var __eclids: Array<Int> = [17203, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.BulletBomb);

    public var shootSkill: OldSkill;
    public var scount: Int;
    public var baseAng: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.baseAng = 0.0;
        this.scount = 0;
        super(lvl, x, y);
        this.xr = this.yr = 0.5;
        this.radius = 24.0 * (cast 4);
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "spikeBall", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
    }

    public override function init(): Void {
        super.init();
        this.shootSkill = new OldSkill("shoot", this, null);
        this.shootSkill.setTimers(0.75, 2.5, null);
        this.shootSkill.dynOnChargeStart = function() {
        this._level.fx.bombTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16711680);
        this.baseAng = Math.random() * 6.28;
    };
        this.shootSkill.dynOnCharging = (r) -> this._level.fx.bombTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 3443659);
        this.shootSkill.dynOnExecute = (_arg) -> this.scount = Std.int(cast 5);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public function shoot(): Void {
        var var19: Array<Float>;
        var var124: Float;
        var var127: Float;
        var var25: Float;
        var var137: Float;
        var var149: Float;
        var var162: Float;
        var var165: Float;
        var var181: Float;
        var var189: Float;
        var a: tool.atk.AttackData;
        var b: en.bu.MagicMissile;
        var var232: Float;
        var ang: Float = this.baseAng + 6.28 / (cast 10) * (1.0 - this.scount / Std.int(cast 5));
        var n: Int = Std.int(cast 10);
        var var55: Float = this.scount / Std.int(cast 5);
        var var58: Float = 16044299 >>> 16;
        var var65: Float = var58 + ((16273415 >>> 16) - var58) * var55;
        var var71: Float = 16044299 >>> 8 & 255;
        var var11: Float = var71 + ((16273415 >>> 8 & 255) - var71) * var55;
        var var82: Float = 16044299 & 255;
        var var13: Float = var82 + ((16273415 & 255) - var82) * var55;
        var c: Int = Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0))) << 16 | Std.int((var11 > 0.0 ? var11 + 0.5 : (var11 < 0.0 ? var11 - 0.5 : 0.0))) << 8 | Std.int((var13 > 0.0 ? var13 + 0.5 : (var13 < 0.0 ? var13 - 0.5 : 0.0)));
        for (i in 0...n) {
            var19 = [15.0];
            if (var19.length == 1) {
                if (Cdb.NO_RANDOM) {
                    var124 = var19[0];
                } else {
                    var127 = var19[0];
                    if (null == null) {
                        var25 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var137 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var137;
                        var25 = 0.9 + ((Std.int(var137) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var149 = var127 * var25;
                    if (Type.typeof(var19[0]) == Type.ValueType.TInt) {
                        var162 = Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0)));
                    } else {
                        var162 = var149;
                    }
                    var124 = var162;
                }
            } else {
                if (null == null) {
                    var165 = var19[0];
                    var124 = var165 + Math.random() * (var19[1] - var165);
                } else {
                    var181 = var19[0];
                    var189 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var189;
                    var124 = var181 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * (var19[1] - var181);
                }
            }
            a = tool.atk.AttackUtils.createFromMob(this, var124, null);
            a.addTag(19);
            b = new en.bu.MagicMissile(this, a, ang + 6.28 * i / n, 0.7, c, i % 2 == 0);
            b.init();
            b.maxDist = (cast 11) * 4.0 * 24.0;
            var232 = 0.3 * i / (n - 1);
            b.bulletDelayF = (0.03 + var232 <= 0.0 ? 0.0 : 60.0 * (0.03 + var232));
            b.onBulletDelayDone = () -> this._level.fx.bombTrapShoot((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), c);
        }
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var var28: tool.Team;
        var e1: Entity;
        var var8: Float;
        var var35: Float;
        var var43: Float;
        var var49: Float;
        var var57: Float;
        var var22: Bool;
        var var80: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var96: Bool;
        super.fixedUpdate();
        if (this.shootSkill.isReady()) {
            if (this._team == null) {
                e = null;
            } else {
                var28 = this._team;
                e = var28.opponentsIterator.reset(var28);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1 == null) {
                    var8 = 99999.0;
                } else {
                    var35 = (this.cx + this.xr) * 24.0;
                    var43 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var49 = (e1.cx + e1.xr) * 24.0;
                    var57 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var8 = Math.sqrt((var35 - var49) * (var35 - var49) + (var43 - var57) * (var43 - var57));
                }
                if (this.radius + e1.radius >= var8) {
                    this.shootSkill.prepare(null);
                    break;
                }
            }
        }
        if (this.scount > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var73: Float = 0.3 * this.cd.baseFps;
            if (cd2.fastCheck.exists(966787072)) {
                var22 = true;
            } else {
                var80 = Math.ffloor(var73 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(966787072);
                if (get2 == null || var80 >= get2.frames || !false) {
                    if (var80 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var80;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(966787072, var80);
                            cd2.fastCheck.set(966787072, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var22 = false;
            }
            var96 = !var22;
        } else {
            var96 = false;
        }
        if (var96) {
            this.shoot();
            this.scount--;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.BulletBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.BulletBomb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var scount2: Int = this.scount;
        if (scount2 >= 0 && scount2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = scount2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), scount2);
            @:privateAccess out4.pos += 4;
        }
        var baseAng2: Float = this.baseAng;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), baseAng2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseAng2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("scount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("baseAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.BulletBomb.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.scount = 0;
        this.baseAng = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.scount = var9;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseAng = float;
    }
}
