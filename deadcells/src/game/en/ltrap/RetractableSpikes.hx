// This file has been completely decompiled.
package en.ltrap;
class RetractableSpikes extends en.ltrap.Spikes {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.RetractableSpikes);
    public static var __eclids: Array<Int> = [19444, 22462, 41441, 38538];

    public var tIn: Float;
    public var tOut: Float;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float = 0.0, spikeDirection: Int, natural: Null<Bool> = false, variant: String, tIn: Float = -1.0, tOut: Float = -1.0) {
        var var16: Float;
        super(l, x, y, ang, spikeDirection, natural, true, variant);
        if (tIn != -1.0) {
            var16 = tIn;
        } else {
            var16 = cast 1;
        }
        this.tIn = var16;
        this.tOut = (tOut != -1.0 ? tOut : 0.4);
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.goOut(instant, ignoreOnOut);
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = Math.ffloor(this.tIn * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(165675008);
        if (get2 == null || !(var22 < get2.frames) || !false) {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    cdInst = new tool.Cooldown.CdInst(165675008, var22);
                    cd2.fastCheck.set(165675008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.inGround && this.checkHeroPositionInCase() && !this.cd.fastCheck.exists(167772160)) {
            this._level.fx.prepareRSpikes(this, 0.3, 16777215);
            var cd2: tool.Cooldown = this.cd;
            var var32: Float = Math.ffloor((this.tOut + (Main.ME.options.assistMode.easyTrap ? 0.3 : 0.0)) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(167772160);
            if (get2 == null || !(var32 < get2.frames) || !false) {
                if (var32 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var32;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(167772160, var32);
                        cd2.fastCheck.set(167772160, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function checkHeroPositionInCase(): Bool {
        var hero4: en.Hero;
        var var80: Bool;
        var hero6: en.Hero;
        var var124: Bool;
        if (this.ang == 0.0) {
            var hero2: en.Hero = pr.Game.ME.hero;
            return hero2.cx == this.cx && hero2.cy == this.cy && pr.Game.ME.hero.yr >= 0.6;
        }
        if (this.ang == -Math.PI) {
            return Std.int(pr.Game.ME.hero.get_headX() * 0.041666666666666664) == this.cx && Std.int(pr.Game.ME.hero.get_headY() * 0.041666666666666664) == this.cy && pr.Game.ME.hero.yr <= 0.4;
        }
        if (this.ang == Math.PI * 0.5) {
            var hero3: en.Hero = pr.Game.ME.hero;
            if (Std.int((hero3.cx + hero3.xr) * 24.0 * 0.041666666666666664) == this.cx) {
                hero4 = pr.Game.ME.hero;
                var80 = Std.int(((hero4.cy + hero4.yr) * 24.0 - hero4.hei * 0.5) * 0.041666666666666664) == this.cy;
            } else {
                var80 = false;
            }
            return var80 && pr.Game.ME.hero.xr >= 0.4;
        }
        if (this.ang == -Math.PI * 0.5) {
            var hero5: en.Hero = pr.Game.ME.hero;
            if (Std.int((hero5.cx + hero5.xr) * 24.0 * 0.041666666666666664) == this.cx) {
                hero6 = pr.Game.ME.hero;
                var124 = Std.int(((hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5) * 0.041666666666666664) == this.cy;
            } else {
                var124 = false;
            }
        } else {
            return false;
        }
        return var124 && pr.Game.ME.hero.xr <= 0.6;
    }

    public override function getCLID(): Int {
        return en.ltrap.RetractableSpikes.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var tIn2: Float = this.tIn;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), tIn2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tIn2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var tOut2: Float = this.tOut;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), tOut2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, tOut2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tIn");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tOut");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.RetractableSpikes.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tIn = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tOut = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RetractableSpikes.__eclids;
    }
}
