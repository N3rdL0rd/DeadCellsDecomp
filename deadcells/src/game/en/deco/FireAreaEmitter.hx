// This file has been completely decompiled.
package en.deco;
class FireAreaEmitter extends en.Deco {
    public static var __eclids: Array<Int> = [22709, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.FireAreaEmitter);

    public var width: Int;
    public var blue: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int, w: Int, blueFire: Bool) {
        super(lvl, cx, cy);
        this.width = w;
        this.blue = blueFire;
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.updateFire();
    }

    public function updateFire(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var posX: Int;
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = 0.09 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            var var23: Float = Math.ffloor(var20 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 == null || var23 >= get2.frames || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(423624704, var23);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
            return;
        }
        var width2: Int = this.width;
        for (x in 0...width2) {
            posX = (this.cx + x) * 24;
            this.doFireTick(posX, (this.cy + this.yr) * 24.0, x);
        }
    }

    public function doFireTick(posX: Float, posY: Float, i: Int): Void {
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        this._level.fx.aoeFire(posX, posY, this.blue);
        var cd2: tool.Cooldown = this.cd;
        var var30: Int = 922746880 | (i & 2097151);
        var var34: Float = (0.2 + Math.random() * 0.2) * this.cd.baseFps;
        if (cd2.fastCheck.exists(var30)) {
            var17 = true;
        } else {
            var var39: Float = Math.ffloor(var34 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var30);
            if (get2 == null || var39 >= get2.frames || !false) {
                if (var39 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var39;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var30, var39);
                        cd2.fastCheck.set(var30, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17) {
            var color: Int = (this.blue ? 7809494 : 14823709);
            FlashLight.create(this._level, posX, posY - 12.0 - Math.random() * 20.0, color, 70.0 + Math.random() * 30.0, 1.5 + Math.random() * 0.5, 0.6 + Math.random() * 0.4, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.FireAreaEmitter.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.FireAreaEmitter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var width2: Int = this.width;
        if (width2 >= 0 && width2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = width2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), width2);
            @:privateAccess out4.pos += 4;
        }
        var var35: Int = (this.blue ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var35;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("width");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("blue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.FireAreaEmitter.__clid);
        return schema;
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
        this.width = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.blue = input3.get(inPos3) != 0;
    }
}
