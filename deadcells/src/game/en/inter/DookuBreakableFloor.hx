// This file has been completely decompiled.
package en.inter;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class DookuBreakableFloor extends en.inter.FloatingPlatform {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.DookuBreakableFloor);
    public static var __eclids: Array<Int> = [24137, 35390, 47977, 38538];

    public var killRespawnOffset: Int;
    public var respawnTimeBase: Int;
    public var savedSnappeds: Array<Entity>;
    public var targetTween: Tween;
    public var brightLerp: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, customId: String, spawnYOffset: Null<Int> = 0, waitTime: Null<Float> = 0.0) {
        var cdInst: tool.Cooldown.CdInst;
        this.brightLerp = 0.0;
        this.respawnTimeBase = 7;
        this.killRespawnOffset = 20;
        super(lvl, x, y, customId, 3.0);
        if (customId == "platformCenter") {
            super.initSize(3, 10, 3, 2);
        }
        if (customId == "platformLeft" || customId == "platformRight") {
            super.initSize(3, 8, 2, 2);
        }
        if (customId == "platformTemporaryLittle") {
            super.initSize(2, 4, 1, 2);
        }
        if (customId == "platformTemporaryMedium") {
            super.initSize(2, 6, 1, 2);
        }
        if (customId == "platformTemporaryBig") {
            super.initSize(2, 8, 1, 2);
        }
        if (spawnYOffset != 0) {
            super.clearCol();
            this.cy += cast(spawnYOffset, Int);
        }
        if (waitTime != (cast 0)) {
            var cd2: tool.Cooldown = this.cd;
            var var74: Float = Math.ffloor(cast(waitTime, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(786432000);
            if (get2 == null || var74 >= get2.frames || !false) {
                if (var74 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var74;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(786432000, var74);
                        cd2.fastCheck.set(786432000, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        this.savedSnappeds = new Array();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.blendMode = h2d.BlendMode.None;
    }

    public function target(duration: Float): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        super.setAsNotAStablePos(true);
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.brightLerp;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.brightLerp = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(tw2, var7, var9, cast 0, 0.8, duration * 0.9 * 1000.0);
        this.targetTween = _tween;
    }

    public function killPf(overrideRespawnTime: Null<Float>, variance: Int = 2, force: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        if ((this._level.game.hero == null || this.cd.fastCheck.exists(834666496)) && !force) {
            return;
        }
        var snappeds2: Array<Entity> = cast this.snappeds;
        for (e in snappeds2) {
            if (e == null) {
                break;
            }
            if (Std.is(e, en.inter.DarknessRemover)) {
                this.savedSnappeds.push(e);
                e.disableAllPhysics(true);
                e.setPosCase(e.cx, 0, e.xr, cast 1);
            }
        }
        var respawnTime: Float = 1.0;
        if (overrideRespawnTime != null) {
            respawnTime = cast(overrideRespawnTime, Float) + Std.random(variance);
        } else {
            respawnTime = this.respawnTimeBase + Std.random(variance);
        }
        this._level.fx.wallFragmentExplosion(super.get_pfCenterX(), super.get_rFootY(), super.get_rFootY() + 1.0, 1997013);
        this._level.fx.stoneExplosion(super.get_pfCenterX(), super.get_rFootY(), 120.0, 1841690, null, null);
        this._level.fx.dispShockWave(super.get_pfCenterX(), super.get_rFootY(), 120.0, null, null);
        this._level.fx.shockwave(super.get_pfCenterX(), super.get_rFootY(), 120.0);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_purpleDLC_dookuBeast_platform_destroyed.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        super.clearCol();
        super.setAsNotAStablePos(true);
        this.enabled = false;
        this.spr.set_visible(false);
        super.setPosCase(this.cx, this.cy + this.killRespawnOffset, null, null);
        if (this.targetTween != null) {
            this.targetTween.endWithoutCallbacks();
        }
        this.targetTween = null;
        this.brightLerp = 0.0;
        var sprColor: h3d.Vector = this.spr.color;
        var var100: Null<Float> = 1.0;
        if (var100 == null) {
            var100 = 1.0;
        }
        var var110: Int = Std.int(cast(var100, Float) * 255.0) << 24 | 16777215;
        sprColor.x = (var110 >> 16 & 255) / 255.0;
        sprColor.y = (var110 >> 8 & 255) / 255.0;
        sprColor.z = (var110 & 255) / 255.0;
        sprColor.w = (var110 >>> 24) / 255.0;
        if (respawnTime != 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var var143: Float = Math.ffloor(respawnTime * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(834666496);
            if (get2 == null || var143 >= get2.frames || !false) {
                if (var143 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var143;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(834666496, var143);
                        cd2.fastCheck.set(834666496, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            this.respawn();
        }
        for (pf in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<en.inter.DookuBreakableFloor>)) {
            if (pf.enabled) {
                return;
            }
        }
        var middlePF: en.inter.DookuBreakableFloor = (pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<Dynamic>)[1];
        var middlePFCd: tool.Cooldown = middlePF.cd;
        var get3: tool.Cooldown.CdInst = middlePFCd.fastCheck.get(834666496);
        if (get3 != null) {
            middlePFCd.cdList.remove(get3);
            get3.frames = 0.0;
            middlePFCd.fastCheck.remove(get3.k);
        }
        middlePF.respawn();
    }

    public function respawn(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1623195648);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1623195648, var24);
                    cd2.fastCheck.set(1623195648, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(834666496);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        super.setAsNotAStablePos(false);
        this.enabled = true;
        this.spr.set_visible(true);
        for (e in this.savedSnappeds) {
            if (e != null) {
                e.enableAllPhysics();
                e.cy = super.get_floorY() - 1;
                e.yr = this.yr;
            }
        }
    }

    public function laserImpactFeedback(): Void {
        this._level.fx.dispShockWave(super.get_pfCenterX(), super.get_rFootY(), 120.0, null, null);
        this._level.fx.shockwave(super.get_pfCenterX(), super.get_rFootY(), 120.0);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "respawn") {
            this.respawn();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.targetTween != null) {
            var brightLerp2: Float = this.brightLerp;
            var var7: Float = 16777215 >>> 16;
            var var8: Float = var7 + ((0 >>> 16) - var7) * brightLerp2;
            var var31: Float = 16777215 >>> 8 & 255;
            var var10: Float = var31 + ((0 >>> 8 & 255) - var31) * brightLerp2;
            var var42: Float = 16777215 & 255;
            var var12: Float = var42 + ((0 & 255) - var42) * brightLerp2;
            var var69: Int = Std.int((var8 > 0.0 ? var8 + 0.5 : (var8 < 0.0 ? var8 - 0.5 : 0.0))) << 16 | Std.int((var10 > 0.0 ? var10 + 0.5 : (var10 < 0.0 ? var10 - 0.5 : 0.0))) << 8 | Std.int((var12 > 0.0 ? var12 + 0.5 : (var12 < 0.0 ? var12 - 0.5 : 0.0)));
            var sprColor: h3d.Vector = this.spr.color;
            var var17: Null<Float> = 1.0;
            if (var17 == null) {
                var17 = 1.0;
            }
            var var78: Int = Std.int(cast(var17, Float) * 255.0) << 24 | var69;
            sprColor.x = (var78 >> 16 & 255) / 255.0;
            sprColor.y = (var78 >> 8 & 255) / 255.0;
            sprColor.z = (var78 & 255) / 255.0;
            sprColor.w = (var78 >>> 24) / 255.0;
            super.addForce(Math.random() * 0.06 * (Std.random(2) * 2 - 1));
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.targetTween != null) {
            this.targetTween.endWithoutCallbacks();
        }
    }

    public function targetedOrBroken(): Bool {
        if (this.targetTween == null) {
            return this.cd.fastCheck.exists(834666496);
        }
        return true;
    }

    public override function getCLID(): Int {
        return en.inter.DookuBreakableFloor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var killRespawnOffset2: Int = this.killRespawnOffset;
        if (killRespawnOffset2 >= 0 && killRespawnOffset2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = killRespawnOffset2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), killRespawnOffset2);
            @:privateAccess out4.pos += 4;
        }
        var respawnTimeBase2: Int = this.respawnTimeBase;
        if (respawnTimeBase2 >= 0 && respawnTimeBase2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = respawnTimeBase2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), respawnTimeBase2);
            @:privateAccess out7.pos += 4;
        }
        var savedSnappeds2: Array<Entity> = cast this.savedSnappeds;
        if (savedSnappeds2 == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var var81: Int = savedSnappeds2.length + 1;
            if (var81 >= 0 && var81 < 128) {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b7 = (@:privateAccess out9.b);
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = var81;
            } else {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b8 = (@:privateAccess out10.b);
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 128;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), var81);
                @:privateAccess out11.pos += 4;
            }
            for (var10 in savedSnappeds2) {
                __ctx.addKnownRef(var10);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("killRespawnOffset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("respawnTimeBase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("savedSnappeds");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.DookuBreakableFloor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.killRespawnOffset = 20;
        this.respawnTimeBase = 7;
        this.brightLerp = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var10: Array<Entity>;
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
        this.killRespawnOffset = var21;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var30: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var32: Int = input3.get(inPos3);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.respawnTimeBase = var32;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var41: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var43: Int = input4.get(inPos4);
        if (var43 == 128) {
            var43 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var43 == 0) {
            var10 = null;
        } else {
            var10 = ([] : Array<Entity>);
            var var54: Int = var43 - 1;
            for (var13 in 0...var54) {
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var10[var13] = e0;
            }
        }
        this.savedSnappeds = var10;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DookuBreakableFloor.__eclids;
    }
}
