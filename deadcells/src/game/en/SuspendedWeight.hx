// This file has been completely decompiled.
package en;

import shader.NormalMap;
class SuspendedWeight extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.SuspendedWeight);
    public static var __eclids: Array<Int> = [39158, 38538];

    public var bounces: Int;
    public var rot: Float;
    public var scaleFade: Float;
    public var source: Entity;
    public var weightName: String;
    public var canHit: Bool;
    public var detached: Bool;
    public var triggered: Bool;
    public var alreadyHitEntities: Array<Int>;

    public function new(lvl: pr.Level, cx: Int, cy: Int, _source: Entity) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.triggered = false;
        this.detached = false;
        this.canHit = false;
        super(lvl, cx, cy);
        this.bounces = 2 + Std.random(2);
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.weightName = "BoxWeight";
        var rand: Int = Std.random(3);
        switch (rand) {
            case 0:
                this.weightName = "cage";
                this.radius = 72.0;
                this.hei = 132.0;
            case 1:
                this.weightName = "fishBag";
                this.radius = 48.0;
                this.hei = 127.19999999999999;
            default:
                this.weightName = "BoxWeight";
                this.radius = 48.0;
                this.hei = 97.19999999999999;
        }
        this.gravity *= 1.5;
        this.baseWeight = 999.0;
        this.source = _source;
        var cd2: tool.Cooldown = this.cd;
        var var49: Float = Math.ffloor(Math.random() * 0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(400556032);
        if (get2 == null || var49 >= get2.frames || !false) {
            if (var49 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var49;
                } else {
                    cdInst = new tool.Cooldown.CdInst(400556032, var49);
                    cd2.fastCheck.set(400556032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var77: Float = Math.ffloor((10.0 + Math.random() * 5.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(132120576);
        if (get3 == null || var77 >= get3.frames || !false) {
            if (var77 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var77;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(132120576, var77);
                    cd3.fastCheck.set(132120576, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.detectsWater = false;
    }

    public function overrideSource(_source: Entity): Void {
        this.source = _source;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        var weightName2: String = this.weightName;
        switch (weightName2) {
            case "BoxWeight":
                super.initSprite(Assets.gameElements, this.weightName, 0.51, 0.89, Const.DP_ROOM_MAIN, null, null, null);
            case "cage":
                super.initSprite(Assets.gameElements, this.weightName, 0.5, 0.95, Const.DP_ROOM_MAIN, null, null, null);
            case "fishBag":
                super.initSprite(Assets.gameElements, this.weightName, 0.525, 0.935, Const.DP_ROOM_MAIN, null, null, null);
            default:
                throw "not existing weightName";
        }
        this.nrmShader = new NormalMap(this.spr.lib.getNormalMapFromSprite(this.spr));
        (cast this.spr.addShader(this.nrmShader) : NormalMap);
        this.spr.blendMode = h2d.BlendMode.None;
    }

    public function trigger(): Void {
        this.triggered = true;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        this.alreadyHitEntities = null;
    }

    public override function onTouch(e: Entity): Void {
        var var6: Int;
        var var7: Int;
        var var8: Int;
        var var13: Bool;
        var var19: Array<Float>;
        var var60: Float;
        var var63: Float;
        var var24: Float;
        var var73: Float;
        var var85: Float;
        var var98: Float;
        var var101: Float;
        var var117: Float;
        var var125: Float;
        var a: tool.atk.AttackData;
        var var160: Array<Float>;
        var var172: Float;
        var var175: Float;
        var var184: Float;
        var var189: Float;
        var var202: Float;
        var var218: Float;
        var var221: Float;
        var var237: Float;
        var var245: Float;
        var var274: Array<Float>;
        var var286: Float;
        var var289: Float;
        var var298: Float;
        var var303: Float;
        var var316: Float;
        var var332: Float;
        var var335: Float;
        var var351: Float;
        var var359: Float;
        super.onTouch(e);
        if (this.canHit) {
            if (this.alreadyHitEntities != null) {
                var6 = e.__uid;
                var7 = -1;
                var8 = -1;
                for (var10 in this.alreadyHitEntities) {
                    var8++;
                    if (var10 == var6) {
                        var7 = var8;
                        break;
                    }
                }
                var13 = var7 >= 0;
            } else {
                var13 = false;
            }
            if (var13) {
                return;
            }
            if (e._team == this._level.teamMob && Std.is(e, en.Mob)) {
                var19 = [30.0];
                if (var19.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var60 = var19[0];
                    } else {
                        var63 = var19[0];
                        if (null == null) {
                            var24 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var73 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var73;
                            var24 = 0.9 + ((Std.int(var73) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var85 = var63 * var24;
                        if (Type.typeof(var19[0]) == Type.ValueType.TInt) {
                            var98 = Std.int((var85 > 0.0 ? var85 + 0.5 : (var85 < 0.0 ? var85 - 0.5 : 0.0)));
                        } else {
                            var98 = var85;
                        }
                        var60 = var98;
                    }
                } else {
                    if (null == null) {
                        var101 = var19[0];
                        var60 = var101 + Math.random() * (var19[1] - var101);
                    } else {
                        var117 = var19[0];
                        var125 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var125;
                        var60 = var117 + ((Std.int(var125) & 1073741823) : Int) % 10007 / 10007.0 * (var19[1] - var117);
                    }
                }
                a = tool.atk.AttackUtils.createFromHeroAndHit(this, var60, null, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, cast 4, 0.0, null);
                }
            } else {
                if (this.source != null && Std.is(this.source, en.Mob) && Std.is(e, en.Hero)) {
                    var160 = [10.0];
                    if (var160.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var172 = var160[0];
                        } else {
                            var175 = var160[0];
                            if (null == null) {
                                var184 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var189 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var189;
                                var184 = 0.9 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var202 = var175 * var184;
                            if (Type.typeof(var160[0]) == Type.ValueType.TInt) {
                                var218 = Std.int((var202 > 0.0 ? var202 + 0.5 : (var202 < 0.0 ? var202 - 0.5 : 0.0)));
                            } else {
                                var218 = var202;
                            }
                            var172 = var218;
                        }
                    } else {
                        if (null == null) {
                            var221 = var160[0];
                            var172 = var221 + Math.random() * (var160[1] - var221);
                        } else {
                            var237 = var160[0];
                            var245 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var245;
                            var172 = var237 + ((Std.int(var245) & 1073741823) : Int) % 10007 / 10007.0 * (var160[1] - var237);
                        }
                    }
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, var172, null, e);
                }
            }
            if (Std.is(e, en.inter.BreakableTile)) {
                var274 = [30.0];
                if (var274.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var286 = var274[0];
                    } else {
                        var289 = var274[0];
                        if (null == null) {
                            var298 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var303 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var303;
                            var298 = 0.9 + ((Std.int(var303) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var316 = var289 * var298;
                        if (Type.typeof(var274[0]) == Type.ValueType.TInt) {
                            var332 = Std.int((var316 > 0.0 ? var316 + 0.5 : (var316 < 0.0 ? var316 - 0.5 : 0.0)));
                        } else {
                            var332 = var316;
                        }
                        var286 = var332;
                    }
                } else {
                    if (null == null) {
                        var335 = var274[0];
                        var286 = var335 + Math.random() * (var274[1] - var335);
                    } else {
                        var351 = var274[0];
                        var359 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var359;
                        var286 = var351 + ((Std.int(var359) & 1073741823) : Int) % 10007 / 10007.0 * (var274[1] - var351);
                    }
                }
                a = tool.atk.AttackUtils.createFromMobAndHit(this, var286, null, e);
                (cast e : en.inter.BreakableTile).applyAttackResult(a);
                this._level.fx.simpleSmoke((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1447446);
            }
            if (this.alreadyHitEntities == null) {
                this.alreadyHitEntities = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
            }
            this.alreadyHitEntities.push(e.__uid);
        }
    }

    public override function onTouchGround(): Void {
        var var12: Bool;
        var var42: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.bounces > 0) {
            this.dy = -this.dy * (0.3 + Math.random() * 0.3);
            var cd2: tool.Cooldown = this.cd;
            var var36: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(404750336)) {
                var12 = true;
            } else {
                var42 = Math.ffloor(var36 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(404750336);
                if (get2 == null || var42 >= get2.frames || !false) {
                    if (var42 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var42;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(404750336, var42);
                            cd2.fastCheck.set(404750336, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                this.dx += (0.03 + Math.random() * 0.22) * (Std.random(2) * 2 - 1);
            } else {
                this.dx += (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
            }
            this.frict = 0.7;
            if (this.weightName == "cage") {
                this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/lighthouse_weight_landing_metal.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
            } else {
                if (this.weightName == "fishBag") {
                    this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/lighthouse_weight_landing_wet.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
                } else {
                    this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/lighthouse_weight_landing.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
                }
            }
            this._level.fx.etheralDoorExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 6702080, 2.0, null);
            this._level.fx.etheralDoorExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -1, 6702080, 2.0, null);
        } else {
            this.dy = 0.0;
        }
        this.bounces--;
        if (this.bounces == 0) {
            this.canHit = false;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!(Math.abs(this.dx) + Math.abs(this.dy) < 0.3) && this.triggered != false) {
            this.canHit = true;
        } else {
            this.canHit = false;
        }
        this.hasGravity = !this.cd.fastCheck.exists(400556032) && this.detached;
    }

    public override function getCLID(): Int {
        return en.SuspendedWeight.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out8: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out9: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out10: haxe.io.BytesBuffer;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out16: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out17: haxe.io.BytesBuffer;
        var out18: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out19: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out20: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var bounces2: Int = this.bounces;
        if (bounces2 >= 0 && bounces2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = bounces2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), bounces2);
            @:privateAccess out4.pos += 4;
        }
        var rot2: Float = this.rot;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), rot2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, rot2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var scaleFade2: Float = this.scaleFade;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), scaleFade2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, scaleFade2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        __ctx.addKnownRef(this.source);
        var weightName2: String = this.weightName;
        if (weightName2 == null) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(weightName2, null);
            var var107: Int = ofString2.length + 1;
            if (var107 >= 0 && var107 < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b5 = (@:privateAccess out8.b);
                pos5 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos5 + 1;
                b5[pos5] = var107;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b6 = (@:privateAccess out9.b);
                pos6 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos6 + 1;
                b6[pos6] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var107);
                @:privateAccess out10.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var var142: Int = (this.canHit ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out11.b);
        var pos7: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos7 + 1;
        b7[pos7] = var142;
        var var152: Int = (this.detached ? 1 : 0);
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
            (@:privateAccess out12.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out12.b);
        var pos8: Int = (@:privateAccess out12.pos);
        @:privateAccess out12.pos = pos8 + 1;
        b8[pos8] = var152;
        var var162: Int = (this.triggered ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out13.b);
        var pos9: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos9 + 1;
        b9[pos9] = var162;
        var alreadyHitEntities2: Array<Int> = this.alreadyHitEntities;
        if (alreadyHitEntities2 == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out14.b);
            var pos10: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos10 + 1;
            b10[pos10] = 0;
        } else {
            var var182: Int = alreadyHitEntities2.length + 1;
            if (var182 >= 0 && var182 < 128) {
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b11 = (@:privateAccess out15.b);
                pos11 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos11 + 1;
                b11[pos11] = var182;
            } else {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b12 = (@:privateAccess out16.b);
                pos12 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos12 + 1;
                b12[pos12] = 128;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var182);
                @:privateAccess out17.pos += 4;
            }
            for (var216 in alreadyHitEntities2) {
                if (var216 >= 0 && var216 < 128) {
                    out18 = __ctx.out;
                    if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                        (@:privateAccess out18.__expand(0));
                    }
                    b13 = (@:privateAccess out18.b);
                    pos13 = (@:privateAccess out18.pos);
                    @:privateAccess out18.pos = pos13 + 1;
                    b13[pos13] = var216;
                } else {
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    b14 = (@:privateAccess out19.b);
                    pos14 = (@:privateAccess out19.pos);
                    @:privateAccess out19.pos = pos14 + 1;
                    b14[pos14] = 128;
                    out20 = __ctx.out;
                    if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                        (@:privateAccess out20.__expand(0));
                    }
                    (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), var216);
                    @:privateAccess out20.pos += 4;
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bounces");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("scaleFade");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("source");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("weightName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("canHit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("detached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("triggered");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("alreadyHitEntities");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.SuspendedWeight.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.canHit = false;
        this.detached = false;
        this.triggered = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var15: String;
        var var20: Array<Int>;
        var input8: haxe.io.Bytes;
        var inPos3: Int;
        var var24: Int;
        var e0: Int;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var28: Int = input2.get(inPos2);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bounces = var28;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rot = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.scaleFade = float2;
        this.source = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var48: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var50: Int = input3.get(inPos4);
        if (var50 == 128) {
            var50 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var50 == 0) {
            var15 = null;
        } else {
            var15 = __ctx.input.getString(__ctx.inPos, var50 - 1, null);
            __ctx.inPos += var50 - 1;
        }
        this.weightName = var15;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.canHit = input4.get(inPos5) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.detached = input5.get(inPos6) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.triggered = input6.get(inPos7) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var85: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var87: Int = input7.get(inPos8);
        if (var87 == 128) {
            var87 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var87 == 0) {
            var20 = null;
        } else {
            var20 = ([] : Array<Int>);
            var var100: Int = var87 - 1;
            for (var22 in 0...var100) {
                input8 = __ctx.input;
                inPos3 = __ctx.inPos;
                var24 = inPos3;
                __ctx.inPos = inPos3 + 1;
                e0 = input8.get(inPos3);
                if (e0 == 128) {
                    e0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var20[var22] = e0;
            }
        }
        this.alreadyHitEntities = var20;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SuspendedWeight.__eclids;
    }
}
