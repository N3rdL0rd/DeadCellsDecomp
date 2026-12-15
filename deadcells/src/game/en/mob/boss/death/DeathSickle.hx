// This file has been completely decompiled.
package en.mob.boss.death;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class DeathSickle extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.death.DeathSickle);
    public static var __eclids: Array<Int> = [6565, 38538];

    public var move: tool.mv.MvFly;
    public var target: Entity;
    public var baseSpeed: Float;
    public var speedMul: Float;

    public function new(lvl: pr.Level, x: Float, y: Float, parent: en.Mob, target: Entity) {
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        this.speedMul = 1.0;
        this.baseSpeed = 0.2;
        super(lvl, 0, 0);
        this.target = target;
        this.parent = parent;
        this.radius = 19.200000000000003;
        super.set_team(parent._team);
        super.disableAllPhysics();
        super.setPosPixel(x, y);
        this.frict = 1.0;
        this.move = new tool.mv.MvFly(this);
        this.move.speed = this.baseSpeed * this.speedMul;
        this.move.onTargetReached = function() {
        var cdInst: tool.Cooldown.CdInst;
        this.move.stop();
        this.dx = 0.0;
        this.dy = 0.0;
        var arg0Cd: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor((0.8 + Math.random() * 0.8) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
        if (get2 == null || !(var25 < get2.frames) || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var25);
                    arg0Cd.fastCheck.set(748683264, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    };
        var cd2: tool.Cooldown = this.cd;
        var var46: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(750780416);
        if (get3 == null || !(var46 < get3.frames) || !false) {
            if (var46 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var46;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(750780416, var46);
                    cd2.fastCheck.set(750780416, cdInst2);
                    cd2.cdList.push(cdInst2);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var73: Float = Math.ffloor((1.1 + Math.random() * 0.19999999999999996) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(748683264);
        if (get4 == null || !(var73 < get4.frames) || !false) {
            if (var73 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var73;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(748683264, var73);
                    cd3.fastCheck.set(748683264, cdInst3);
                    cd3.cdList.push(cdInst3);
                }
            }
        }
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/purpleDLC_Death_scytheSmall_spawn.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
    }

    public override function init(): Void {
        var var13: (Void -> Float);
        var var15: ((Float) -> Void);
        var var18: Float;
        super.init();
        if (this.cd.fastCheck.exists(750780416)) {
            this.spr.alpha = 0.0;
            super.set_sprAlpha(0.0);
            var tw2: Tweenie = this.tw;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(750780416);
            var var12: (Void -> Dynamic) = () -> this.sprAlpha;
            if (var12 == null) {
                var13 = null;
            } else {
                var13 = () -> cast(var12(), Float);
            }
            var var14: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
            var15 = var14;
            var var17: TType = TType.TEaseOut;
            if (get2 == null) {
                var18 = 0.0;
            } else {
                var18 = get2.frames;
            }
            var _tween: Tween = tw2.create_(var13, var15, null, 1.0, var17, var18 / this.cd.baseFps * 1000.0);
        }
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AdeleSytheProjectile.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        this.initSprite(get2, "lanceFaux", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AdeleSytheProjectile0_n.png", hxd.res.Image) : hxd.res.Image)));
        var setFrame2: AnimManager = this.spr.get_anim().play("lanceFaux", null, null).loop(null).setFrame(Std.random((this.spr.lib.groups.get("lanceFaux") : LibGroup).anim.length - 1));
        var var54: Float = 0.8 + Math.random() * 0.3999999999999999;
        if (!setFrame2.destroyed && setFrame2.stack.length > 0) {
            setFrame2.stack[setFrame2.stack.length - 1].speed = var54;
        }
        var deathInf: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("Death");
        super.setGlowColor(cast(deathInf.glowInnerColor, Int), deathInf.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent == null || this.parent.life <= 0) {
            super.destroy();
        }
        if (this.move.hasTarget()) {
            this.move.update();
            return;
        }
        if (!this.cd.fastCheck.exists(748683264) && this.target != null && this.target.life > 0) {
            var target5: Entity = this.target;
            var target2: Entity = this.target;
            var toTarget: tool.FPoint = new tool.FPoint((target5.cx + target5.xr) * 24.0 - (this.cx + this.xr) * 24.0, (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
            toTarget.normalize();
            var move2: tool.mv.MvFly = this.move;
            var target3: Entity = this.target;
            var var64: Float = target3.cx + target3.xr;
            var toTargetX: Float = toTarget.x;
            var var70: Float = 2.5 + Math.random();
            var target4: Entity = this.target;
            move2.gotoPixel(var64 * 24.0 + toTargetX * var70 * 24.0, (target4.cy + target4.yr) * 24.0 - target4.hei * 0.5 + toTarget.y * (2.5 + Math.random()) * 24.0, true);
            return;
        }
    }

    public override function onTouch(e: Entity): Void {
        var var11: Bool;
        var var30: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var43: Bool;
        var var20: LevelMap;
        super.onTouch(e);
        if (e._targetable && super.isOpponent(e) && this.canHit(e)) {
            var cd2: tool.Cooldown = this.cd;
            var var26: Int = 402653184 | (e.__uid & 2097151);
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(var26)) {
                var11 = true;
            } else {
                var30 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(var26);
                if (get2 == null || !(var30 < get2.frames) || !false) {
                    if (var30 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var30;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var26, var30);
                            cd2.fastCheck.set(var26, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var43 = !var11;
        } else {
            var43 = false;
        }
        if (var43) {
            var var46: Dynamic = 10;
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var46, var20.mobDmgTier);
            tool.atk.AttackUtils.hit(atk, e);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.kill();
        this._level.fx.deathSickleDestroy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/purpleDLC_Death_scytheSmall_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "appearing") {
            super.set_targetable(true);
            this.hasEntityTouchChecks = true;
        }
    }

    public function canHit(e: Entity): Bool {
        if (!this.destroyed && e.canBeHitBy(this) && this.parent != null) {
            var parent2: Entity = this.parent;
            if (parent2.life > 0) {
                return !parent2.destroyed;
            }
            return false;
        }
        return false;
    }

    public override function getCLID(): Int {
        return en.mob.boss.death.DeathSickle.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.move);
        __ctx.addKnownRef(this.target);
        var baseSpeed2: Float = this.baseSpeed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), baseSpeed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseSpeed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var speedMul2: Float = this.speedMul;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), speedMul2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, speedMul2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("move");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.mv.MvFly"));
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("baseSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("speedMul");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.death.DeathSickle.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.baseSpeed = 0.2;
        this.speedMul = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.move = (cast __ctx.getRef(tool.mv.MvFly, tool.mv.MvFly.__clid) : tool.mv.MvFly);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseSpeed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speedMul = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.DeathSickle.__eclids;
    }
}
