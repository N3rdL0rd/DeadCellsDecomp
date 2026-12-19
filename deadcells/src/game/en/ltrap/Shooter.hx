// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.slib.HSprite;
class Shooter extends en.LevelTrap {
    public static var __eclids: Array<Int> = [16132, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.Shooter);

    public var shootAng: Float;
    public var sk: OldSkill;
    public var coolDown: Float;
    public var cPointCheck: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, shootAng: Float, coolDown: Null<Float>) {
        super(lvl, x, y);
        var var10: Float;
        if (coolDown == null) {
            var10 = cast 1;
        } else {
            var10 = cast(coolDown, Float);
        }
        this.coolDown = var10;
        this.shootAng = shootAng;
        super.set_team(this._level.teamMob);
        this.xr = this.yr = 0.5;
        this.hei = 0.0;
        var sx: Float = this.cx;
        var sy: Float = this.cy;
        while (true) {
            var var14: LevelMap;
            if (this._level == null) {
                var14 = null;
            } else {
                var14 = this._level.map;
            }
            var var32: Int = Std.int(sx + Math.cos(shootAng));
            var var9: Int = Std.int(sy + Math.sin(shootAng));
            var var13: Bool = var32 < 0 || var32 >= var14.wid || var9 < 0 || var9 >= var14.hei || var14.collisions[var32 + var9 * var14.wid] & 1 != 0;
            if (var13) {
                break;
            }
            sx += Math.cos(shootAng);
            sy += Math.sin(shootAng);
        }
        this.cPointCheck = new tool.CPoint(Std.int(sx), Std.int(sy));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "sawRotor", 0.5, 0.5, Const.DP_FOREGROUND + 1, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.shootAng;
    }

    public override function init(): Void {
        super.init();
        this.sk = new OldSkill("shootSaw", this, (_arg) -> this.trigger());
        this.sk.setTimers(0.0, this.coolDown + (Main.ME.options.assistMode.easyTrap ? this.coolDown : 0.0), null);
    }

    public function trigger(): Void {
        if (this.cd._hasSetF(662700032, 1.0, false)) {
            return;
        }
        this.sk.startCooldown(null);
        var var16: Array<Float> = [15.0];
        var var76: Float;
        if (var16.length == 1) {
            if (Cdb.NO_RANDOM) {
                var76 = var16[0];
            } else {
                var var79: Float;
                var79 = var16[0];
                var var85: Float;
                if (null == null) {
                    var85 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var90: Float;
                    var90 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var90;
                    var85 = 0.9 + ((Std.int(var90) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var102: Float;
                var102 = var79 * var85;
                var var116: Float;
                if (Type.typeof(var16[0]) == Type.ValueType.TInt) {
                    var116 = Std.int((var102 > 0.0 ? var102 + 0.5 : (var102 < 0.0 ? var102 - 0.5 : 0.0)));
                } else {
                    var116 = var102;
                }
                var76 = var116;
            }
        } else {
            if (null == null) {
                var var119: Float;
                var119 = var16[0];
                var76 = var119 + Math.random() * (var16[1] - var119);
            } else {
                var var135: Float;
                var135 = var16[0];
                var var143: Float;
                var143 = (null.seed * 16807.0) % 2147483647.0;
                null.seed = var143;
                var76 = var135 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * (var16[1] - var135);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var76, null);
        atk.addTag(19);
        (new en.bu.Saw(this, atk, this.shootAng, 0.5)).init();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_shot.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 16132) : Array<en.ltrap.Shooter>)) {
            if (e.cy == this.cy && (e.cx == this.cx - 1 || e.cx == this.cx + 1)) {
                e.trigger();
            }
        }
    }

    public override function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level && this._level.viewport != null) {
            if (this.cx < this.cPointCheck.cx) {
                var viewport2: Viewport;
                viewport2 = this._level.viewport;
                var var24: Float;
                var24 = (this.cx + this.xr) * 24.0;
                var var34: Float;
                var34 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
                if (!(viewport2.x + (viewport2.wid >> 1) + (cast 100) < var24) && !(var24 + ((this.cPointCheck.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0) < viewport2.x - (viewport2.wid >> 1) - (cast 100))) {
                    if (!(viewport2.y + (viewport2.hei >> 1) + (cast 100) < var34) && !(var34 + 24.0 < viewport2.y - (viewport2.hei >> 1) - (cast 100))) {
                        return true;
                    }
                    return false;
                }
                return false;
            }
            var viewport3: Viewport;
            viewport3 = this._level.viewport;
            var var91: Float;
            var91 = (this.cPointCheck.cx + 0.5) * 24.0;
            var var103: Float;
            var103 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
            if (!(viewport3.x + (viewport3.wid >> 1) + (cast 100) < var91) && !(var91 + ((this.cx + this.xr) * 24.0 - (this.cPointCheck.cx + 0.5) * 24.0) < viewport3.x - (viewport3.wid >> 1) - (cast 100))) {
                if (!(viewport3.y + (viewport3.hei >> 1) + (cast 100) < var103) && !(var103 + 24.0 < viewport3.y - (viewport3.hei >> 1) - (cast 100))) {
                    return true;
                }
                return false;
            }
            return false;
        } else {
            return false;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.sk.prepare(null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Shooter.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.Shooter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var shootAng2: Float = this.shootAng;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), shootAng2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, shootAng2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var coolDown2: Float = this.coolDown;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), coolDown2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, coolDown2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        __ctx.addKnownRef(this.cPointCheck);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("shootAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("coolDown");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("cPointCheck");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.Shooter.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shootAng = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.coolDown = float2;
        this.cPointCheck = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
    }
}
