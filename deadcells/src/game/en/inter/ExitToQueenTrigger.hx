// This file has been completely decompiled.
package en.inter;

import cine.ExitToQueen;
class ExitToQueenTrigger extends en.Interactive {
    public static var __eclids: Array<Int> = [8263, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ExitToQueenTrigger);

    public var used: Bool;
    public var r: { var h: Float; var w: Float; var x: Float; var y: Float; };
    public var levelId: String;

    public function new(lvl: pr.Level, ox: Float, oy: Int, w: Int, h: Int, levelId: String) {
        super(lvl, 0, 0);
        this.levelId = levelId;
        super.setPosPixel((ox + w * 0.5) * 24.0, (oy + h) * 24 - 1);
        this.r = { x: ox * 24.0, y: oy * 24, w: w * 24, h: h * 24 };
        this.hei = h * 24;
        this.radius = w * 0.5 * 24.0;
        this.used = false;
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "destroy") {
            this.destroy();
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function trigger(by: Entity): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (!this.used) {
            this.used = true;
            new ExitToQueen(this._level.game, this._level.game.hero, this.levelId);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(52428800, this.cd.baseFps, false);
        }
    }

    public override function destroy(): Void {
        super.destroy();
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        for (e in this._team.members) {
            if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && (e.cy + e.yr) * 24.0 - e.hei * 0.5 <= this.r.y + this.r.h) {
                this.trigger(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in this._team.members) {
            if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && (e.cy + e.yr) * 24.0 - e.hei * 0.5 <= this.r.y + this.r.h) {
                this.trigger(e);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExitToQueenTrigger.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ExitToQueenTrigger.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.used ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var v: { var h: Float; var w: Float; var x: Float; var y: Float; } = this.r;
        if (v == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var fbits: Int = 0;
            var var33: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var33;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var33);
                @:privateAccess out6.pos += 4;
            }
            var vH: Float = v.h;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            if ((@:privateAccess out7.pos) & 3 == 0) {
                (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), vH);
            } else {
                var bytesAlignBuffer: hl.Bytes;
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vH);
                ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out7.pos += 4;
            var vW: Float = v.w;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), vW);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vW);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
            var vX: Float = v.x;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vX);
            } else {
                var bytesAlignBuffer3: hl.Bytes;
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vX);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            var vY: Float = v.y;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            if ((@:privateAccess out10.pos) & 3 == 0) {
                (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), vY);
            } else {
                var bytesAlignBuffer4: hl.Bytes;
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vY);
                ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out10.pos += 4;
        }
        var levelId2: String = this.levelId;
        if (levelId2 == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out11.b);
            var pos6: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(levelId2, null);
            var var177: Int = ofString2.length + 1;
            if (var177 >= 0 && var177 < 128) {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out12.b);
                var pos7: Int;
                pos7 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos7 + 1;
                b7[pos7] = var177;
            } else {
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out13.b);
                var pos8: Int;
                pos8 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos8 + 1;
                b8[pos8] = 128;
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var177);
                @:privateAccess out14.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("used");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("r");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var7[0] = cast { name: "h", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "w", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("levelId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ExitToQueenTrigger.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.used = __ctx.input.get(__ctx.inPos++) != 0;
        var var23: Int = __ctx.input.get(__ctx.inPos++);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var23;
        if (var23 == 0) {
            this.r = null;
        } else {
            fbits--;
            var h: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var w: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var x: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var y: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.r = { h: h, w: w, x: x, y: y };
        }
        var var55: Int = __ctx.input.get(__ctx.inPos++);
        if (var55 == 128) {
            var55 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var55 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var55 - 1, null);
            __ctx.inPos += var55 - 1;
        }
        this.levelId = v0;
    }
}
