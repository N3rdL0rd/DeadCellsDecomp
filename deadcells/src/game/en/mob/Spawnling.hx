// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_14119;
class Spawnling extends en.Mob {
    public static var __eclids: Array<Int> = [13170, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Spawnling);

    public var arrived: Bool;
    public var source: en.mob.Spawner;
    public var oldDir: Int;
    public var volteAnim: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        var var56: Float;
        this.volteAnim = 1.0;
        this.oldDir = 0;
        this.arrived = false;
        super(lvl, x, y, "Spawnling", dmgTier, lifeTier);
        this.hei = 30.0;
        this.radius = 16.799999999999997;
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(125829120);
        if (get2 == null || var36 >= get2.frames || !false) {
            if (var36 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(125829120, var36);
                    cd2.fastCheck.set(125829120, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(125829120);
        if (get3 == null) {
            var56 = 0.0;
        } else {
            var56 = get3.frames;
        }
        super.lockAiS(var56 / this.cd.baseFps);
        this.oldDir = this.dir;
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_spawner_pop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spawnling {
        var e: en.mob.Spawnling = new en.mob.Spawnling(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/limon.atlas");
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/limon.atlas"), null, 0.5, 0.5, null, true, null, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var arg0Dx: Float = this.dx;
        return (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) > 0.0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(2.0, 1.0, 0.5, null, null);
        atk.dynOnAttackAnim = (__anon_28757).bind(__ClosureCtx_14119.Ctx(atk, this));
        atk.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(125829120)) {
            var r: Float = 1.0 - this.cd._getRatio(125829120);
            this.spr.alpha = 0.5 + 0.5 * r;
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = this.sprScaleX * this.dir * (0.5 + 0.5 * r);
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.scaleY = this.sprScaleY * r;
        }
        if (this.oldDir != this.dir) {
            this.volteAnim = 0.0;
            this.oldDir = this.dir;
        }
        if (this.volteAnim < 1.0) {
            var spr4: HSprite = this.spr;
            var scaleX2: Float = spr4.scaleX;
            var var43: Float = Math.sin(1.57 + this.volteAnim * 3.14);
            spr4.posChanged = true;
            spr4.scaleX = scaleX2 * -var43;
            this.volteAnim += 0.16 * super.get_tmod();
        }
    }

    public override function behaviourAi(): Void {
        var var5: LevelMap;
        var var43: LevelMap;
        var cx2: Int;
        var var45: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var68: LevelMap;
        var var70: Int;
        var var71: Int;
        var var86: Bool;
        var var91: LevelMap;
        var var94: LevelMap;
        var cx3: Int;
        var var99: Int;
        var yr3: Float;
        var var119: LevelMap;
        var groundYr2: Float;
        var var151: Bool;
        var var131: LevelMap;
        var var133: Int;
        var var134: Int;
        var var156: Float;
        var var157: Float;
        var var164: Float;
        var var177: Float;
        var var35: Bool;
        var var185: Int;
        var var36: Bool;
        var var199: Int;
        super.behaviourAi();
        if (!this.destroyed && this.source != null && !this.source.destroyed) {
            if (this._level != null) {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        var43 = this._level.map;
                    }
                    cx2 = this.cx;
                    var45 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var43.wid || var45 < 0 || var45 >= var43.hei || var43.collisions[cx2 + var45 * var43.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var68 = null;
                                } else {
                                    var68 = this._level.map;
                                }
                                var70 = this.cx;
                                var71 = this.cy;
                                var20 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var68 = null;
                            } else {
                                var68 = this._level.map;
                            }
                            var70 = this.cx;
                            var71 = this.cy;
                            var20 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
            var86 = !var20;
        } else {
            var86 = true;
        }
        if (var86 || this.source.get_pf() == null) {
            return;
        }
        if (this._level != null) {
            if (this._level == null) {
                var91 = null;
            } else {
                var91 = this._level.map;
            }
            if (var91 != null) {
                if (this._level == null) {
                    var94 = null;
                } else {
                    var94 = this._level.map;
                }
                cx3 = this.cx;
                var99 = this.cy + 1;
                if (cx3 < 0 || cx3 >= var94.wid || var99 < 0 || var99 >= var94.hei || var94.collisions[cx3 + var99 * var94.wid] & 1 != 0) {
                    yr3 = this.yr;
                    if (this._level == null) {
                        var119 = null;
                    } else {
                        var119 = this._level.map;
                    }
                    groundYr2 = var119.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= groundYr2 && this.dy == 0.0) {
                        var151 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var131 = null;
                            } else {
                                var131 = this._level.map;
                            }
                            var133 = this.cx;
                            var134 = this.cy;
                            var151 = var133 >= 0 && var133 < var131.wid && var134 >= 0 && var134 < var131.hei && var131.collisions[var133 + var134 * var131.wid] & 512 != 0;
                        } else {
                            var151 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var131 = null;
                        } else {
                            var131 = this._level.map;
                        }
                        var133 = this.cx;
                        var134 = this.cy;
                        var151 = var133 >= 0 && var133 < var131.wid && var134 >= 0 && var134 < var131.hei && var131.collisions[var133 + var134 * var131.wid] & 512 != 0;
                    } else {
                        var151 = false;
                    }
                }
            } else {
                var151 = false;
            }
        } else {
            var151 = false;
        }
        if (var151 && this.source.get_pf() == super.get_pf()) {
            var source2: en.mob.Spawner = this.source;
            if (source2 == null) {
                var156 = 99999.0;
            } else {
                if (source2 == null) {
                    var157 = 99999.0;
                } else {
                    var164 = this.cx + this.xr - (source2.cx + source2.xr);
                    var177 = this.cy + this.yr - 0.020833333333333332 * this.hei - (source2.cy + source2.yr - 0.020833333333333332 * source2.hei);
                    var157 = var164 * var164 + var177 * var177;
                }
                var156 = Math.sqrt(var157);
            }
            var35 = var156 >= 8.0;
        } else {
            var35 = false;
        }
        if (var35 && this.aTarget == null) {
            var source3: en.mob.Spawner = this.source;
            var dir2: Int = this.dir;
            if (source3 == null) {
                var185 = this.dir;
            } else {
                var185 = ((source3.cx + source3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var36 = dir2 != var185;
        } else {
            var36 = false;
        }
        if (var36) {
            this.move.stop();
            var source4: en.mob.Spawner = this.source;
            if (source4 == null) {
                var199 = this.dir;
            } else {
                var199 = ((source4.cx + source4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            super.setDirDelayed(var199);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.arrived) {
            this.arrived = true;
            super.lockAiS(this.spr.get_anim().getDurationS(60.0));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spawnling.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Spawnling.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.arrived ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.source);
        var oldDir2: Int = this.oldDir;
        if (oldDir2 >= 0 && oldDir2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = oldDir2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), oldDir2);
            @:privateAccess out5.pos += 4;
        }
        var volteAnim2: Float = this.volteAnim;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), volteAnim2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, volteAnim2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("arrived");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("source");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Spawner"));
        schema.fieldsNames.push("oldDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("volteAnim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Spawnling.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.arrived = false;
        this.oldDir = 0;
        this.volteAnim = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.arrived = input2.get(inPos2) != 0;
        this.source = (cast __ctx.getRef(en.mob.Spawner, en.mob.Spawner.__clid) : en.mob.Spawner);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.oldDir = var21;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.volteAnim = float;
    }

    public static function __anon_28757(atk: __ClosureCtx_14119): Void {
        (switch (atk) { case __ClosureCtx_14119.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_14119.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }
}
