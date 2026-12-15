// This file has been completely decompiled.
package en.mob.boss.death;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class DeathScythe extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.death.DeathScythe);
    public static var __eclids: Array<Int> = [45691, 38538];

    public var move: tool.mv.MvFly;
    public var target: tool.FPoint;
    public var baseSpeed: Float;
    public var power: Dynamic;
    public var dmgArea: tool.Area;
    public var scytheFx: HSprite;

    public function new(lvl: pr.Level, x: Float, y: Float, parent: en.Mob, target: tool.FPoint, power: Dynamic, speedMul: Float) {
        this.baseSpeed = 1.2;
        super(lvl, 0, 0);
        this.target = target;
        this.parent = parent;
        this.power = power;
        this.radius = 120.0;
        this.hei = 96.0;
        super.set_team(parent._team);
        super.disableAllPhysics(true);
        super.setPosPixel(x, y);
        this.frict = 1.0;
        this.colLayer = 32;
        this.move = new tool.mv.MvFly(this);
        this.move.speed = this.baseSpeed * speedMul;
        this.move.onTargetReached = function() {
        this.move.stop();
        this.dx = 0.0;
        this.dy = 0.0;
    };
    }

    public override function init(): Void {
        super.init();
        this.move.gotoPixel(this.target.x, this.target.y, true);
        this.dmgArea = new tool.Area(this.radius * 2.0, this.hei);
        this.dmgArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function initGfx(): Void {
        var var66: Float;
        var var74: Float;
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AdeleSythe.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "lanceFaux", 0.5, 0.625, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AdeleSythe0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("lanceFaux", null, null).loop(null);
        this.scytheFx = new HSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "FXAtkCharge_Faux", 0, null);
        this._level.scroller.addChildAt(this.scytheFx, Const.DP_ROOM_BACK_FX);
        var scytheFxPivot: SpritePivot = this.scytheFx.pivot;
        scytheFxPivot.centerFactorX = 0.5;
        scytheFxPivot.centerFactorY = 0.55;
        scytheFxPivot.usingFactor = true;
        scytheFxPivot.isUndefined = false;
        this.scytheFx.get_anim().play("FXAtkCharge_Faux", null, null).loop(null);
        var scytheFx2: HSprite = this.scytheFx;
        scytheFx2.posChanged = true;
        if (this.spr != null) {
            var66 = this.spr.x;
        } else {
            var66 = (this.cx + this.xr) * 24.0;
        }
        scytheFx2.x = var66;
        scytheFx2.posChanged = true;
        if (this.spr != null) {
            var74 = this.spr.y;
        } else {
            var74 = (this.cy + this.yr) * 24.0;
        }
        scytheFx2.y = var74;
        var deathInf: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("Death");
        super.setGlowColor(cast(deathInf.glowInnerColor, Int), deathInf.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var15: Bool;
        var var43: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var56: Bool;
        var var24: LevelMap;
        super.fixedUpdate();
        if (this.parent == null || this.parent.life <= 0) {
            super.destroy();
        }
        if (this.move.hasTarget()) {
            this.move.update();
        }
        if (this._team == null) {
            e = null;
        } else {
            var var30: tool.Team = this._team;
            e = var30.opponentsIterator.reset(var30);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1._targetable && this.canHit(e1)) {
                var cd2: tool.Cooldown = this.cd;
                var var39: Int = 402653184 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                if (cd2.fastCheck.exists(var39)) {
                    var15 = true;
                } else {
                    var43 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(var39);
                    if (get2 == null || !(var43 < get2.frames) || !false) {
                        if (var43 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var43;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var39, var43);
                                cd2.fastCheck.set(var39, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var15 = false;
                }
                var56 = !var15;
            } else {
                var56 = false;
            }
            if (var56) {
                var power2: Dynamic = this.power;
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var24.mobDmgTier);
                atk.addTag(7);
                tool.atk.AttackUtils.hit(atk, e1);
                this.onHit(e1, atk);
            }
        }
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var15: Float;
        super.postUpdate();
        var scytheFx2: HSprite = this.scytheFx;
        scytheFx2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        scytheFx2.x = var4;
        scytheFx2.posChanged = true;
        if (this.spr != null) {
            var15 = this.spr.y;
        } else {
            var15 = (this.cy + this.yr) * 24.0;
        }
        scytheFx2.y = var15;
        var scytheFx3: HSprite = this.scytheFx;
        scytheFx3.posChanged = true;
        scytheFx3.scaleX = this.spr.scaleX;
        var scytheFx4: HSprite = this.scytheFx;
        scytheFx4.posChanged = true;
        scytheFx4.scaleY = this.spr.scaleY;
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.scytheFx != null) {
            var scytheFx2: HSprite = this.scytheFx;
            if (scytheFx2 != null && scytheFx2.parent != null) {
                scytheFx2.parent.removeChild(scytheFx2);
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function canHit(e: Entity): Bool {
        var var24: Bool;
        var var11: Float;
        var relativeTo2: Entity;
        var var59: Float;
        var relativeTo3: Entity;
        var var15: Bool;
        var var90: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var19: Bool;
        var var147: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var209: Float;
        var relativeTo8: Entity;
        var var235: Float;
        var relativeTo9: Entity;
        var var260: Bool;
        var var262: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var315: Bool;
        var var317: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var10: Float;
        var relativeTo14: Entity;
        var var390: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var432: Float;
        var var442: Float;
        var var470: Float;
        var relativeTo17: Entity;
        var var500: Float;
        var relativeTo18: Entity;
        var var528: Bool;
        var var531: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var586: Bool;
        var var589: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (!this.destroyed && e.canBeHitBy(this) && this.parent != null) {
            var parent2: Entity = this.parent;
            var24 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var24 = false;
        }
        if (var24) {
            var dmgArea2: tool.Area = this.dmgArea;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (dmgArea2.isCircle) {
                        if (dmgArea2.relativeTo == null) {
                            var11 = dmgArea2.x;
                        } else {
                            relativeTo2 = dmgArea2.relativeTo;
                            var11 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                        }
                        if (var11 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (dmgArea2.relativeTo == null) {
                                var59 = dmgArea2.x;
                            } else {
                                relativeTo3 = dmgArea2.relativeTo;
                                var59 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                            }
                            var15 = var59 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var15 = false;
                        }
                        if (var15) {
                            if (dmgArea2.relativeTo == null) {
                                var90 = dmgArea2.y;
                            } else {
                                if (dmgArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = dmgArea2.relativeTo;
                                    var90 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                                } else {
                                    relativeTo5 = dmgArea2.relativeTo;
                                    var90 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dmgArea2.y;
                                }
                            }
                            var19 = var90 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (dmgArea2.relativeTo == null) {
                                var147 = dmgArea2.y;
                            } else {
                                if (dmgArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = dmgArea2.relativeTo;
                                    var147 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                                } else {
                                    relativeTo7 = dmgArea2.relativeTo;
                                    var147 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dmgArea2.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return var147 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    }
                    if (dmgArea2.relativeTo == null) {
                        var209 = dmgArea2.x;
                    } else {
                        relativeTo8 = dmgArea2.relativeTo;
                        var209 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    if (var209 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea2.widPx * 0.5) {
                        if (dmgArea2.relativeTo == null) {
                            var235 = dmgArea2.x;
                        } else {
                            relativeTo9 = dmgArea2.relativeTo;
                            var235 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                        }
                        var260 = var235 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea2.widPx * 0.5;
                    } else {
                        var260 = false;
                    }
                    if (var260) {
                        if (dmgArea2.relativeTo == null) {
                            var262 = dmgArea2.y;
                        } else {
                            if (dmgArea2.relativeTo.affects[0].length > 0) {
                                relativeTo10 = dmgArea2.relativeTo;
                                var262 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                            } else {
                                relativeTo11 = dmgArea2.relativeTo;
                                var262 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dmgArea2.y;
                            }
                        }
                        var315 = var262 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea2.heiPx * 0.5;
                    } else {
                        var315 = false;
                    }
                    if (var315) {
                        if (dmgArea2.relativeTo == null) {
                            var317 = dmgArea2.y;
                        } else {
                            if (dmgArea2.relativeTo.affects[0].length > 0) {
                                relativeTo12 = dmgArea2.relativeTo;
                                var317 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                            } else {
                                relativeTo13 = dmgArea2.relativeTo;
                                var317 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dmgArea2.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return var317 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea2.heiPx * 0.5;
                }
                if (dmgArea2.isCircle) {
                    if (dmgArea2.relativeTo == null) {
                        var10 = dmgArea2.x;
                    } else {
                        relativeTo14 = dmgArea2.relativeTo;
                        var10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    if (dmgArea2.relativeTo == null) {
                        var390 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            relativeTo15 = dmgArea2.relativeTo;
                            var390 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            relativeTo16 = dmgArea2.relativeTo;
                            var390 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dmgArea2.y;
                        }
                    }
                    var432 = (e.cx + e.xr) * 24.0;
                    var442 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    return (var10 - var432) * (var10 - var432) + (var390 - var442) * (var390 - var442) <= (dmgArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (dmgArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                }
                if (dmgArea2.relativeTo == null) {
                    var470 = dmgArea2.x;
                } else {
                    relativeTo17 = dmgArea2.relativeTo;
                    var470 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                }
                if ((e.cx + e.xr) * 24.0 >= var470 - dmgArea2.widPx * 0.5 - e.radius * 0.75) {
                    if (dmgArea2.relativeTo == null) {
                        var500 = dmgArea2.x;
                    } else {
                        relativeTo18 = dmgArea2.relativeTo;
                        var500 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var528 = (e.cx + e.xr) * 24.0 < var500 + dmgArea2.widPx * 0.5 + e.radius * 0.75;
                } else {
                    var528 = false;
                }
                if (var528) {
                    if (dmgArea2.relativeTo == null) {
                        var531 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            relativeTo19 = dmgArea2.relativeTo;
                            var531 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            relativeTo20 = dmgArea2.relativeTo;
                            var531 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dmgArea2.y;
                        }
                    }
                    var586 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var531 - dmgArea2.heiPx * 0.5 - e.radius * 0.75;
                } else {
                    var586 = false;
                }
                if (var586) {
                    if (dmgArea2.relativeTo == null) {
                        var589 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            relativeTo21 = dmgArea2.relativeTo;
                            var589 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            relativeTo22 = dmgArea2.relativeTo;
                            var589 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dmgArea2.y;
                        }
                    }
                } else {
                    return false;
                }
                return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var589 + dmgArea2.heiPx * 0.5 + e.radius * 0.75;
            }
            return false;
        } else {
            return false;
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.death.DeathScythe.__clid;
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
        __ctx.addDynamic(this.power);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("move");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.mv.MvFly"));
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("baseSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("power");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PDynamic);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.death.DeathScythe.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.baseSpeed = 1.2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.move = (cast __ctx.getRef(tool.mv.MvFly, tool.mv.MvFly.__clid) : tool.mv.MvFly);
        this.target = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseSpeed = float;
        this.power = __ctx.getDynamic();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.DeathScythe.__eclids;
    }

    public dynamic function onHit(e: Entity, a: tool.atk.AttackData): Void {
    }
}
