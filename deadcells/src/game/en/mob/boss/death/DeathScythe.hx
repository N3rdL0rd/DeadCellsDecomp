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
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AdeleSythe.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "lanceFaux", 0.5, 0.625, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AdeleSythe0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("lanceFaux", null, null).loop(null);
        this.scytheFx = new HSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "FXAtkCharge_Faux");
        this._level.scroller.addChildAt(this.scytheFx, Const.DP_ROOM_BACK_FX);
        var scytheFxPivot: SpritePivot = this.scytheFx.pivot;
        scytheFxPivot.centerFactorX = 0.5;
        scytheFxPivot.centerFactorY = 0.55;
        scytheFxPivot.usingFactor = true;
        scytheFxPivot.isUndefined = false;
        this.scytheFx.get_anim().play("FXAtkCharge_Faux", null, null).loop(null);
        var scytheFx2: HSprite = this.scytheFx;
        scytheFx2.posChanged = true;
        var var66: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        scytheFx2.x = var66;
        scytheFx2.posChanged = true;
        var var74: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        scytheFx2.y = var74;
        var deathInf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("Death");
        super.setGlowColor(cast(deathInf.glowInnerColor, Int), deathInf.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent == null || this.parent.life <= 0) {
            super.destroy();
        }
        if (this.move.hasTarget()) {
            this.move.update();
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var30: tool.Team = this._team;
            e = var30.opponentsIterator.reset(var30);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var56: Bool;
            if (e1._targetable && this.canHit(e1)) {
                var cd2: tool.Cooldown = this.cd;
                var var39: Int = 402653184 | (e1.__uid & 2097151);
                var cdBaseFps: Float = this.cd.baseFps;
                var var15: Bool;
                if (cd2.fastCheck.exists(var39)) {
                    var15 = true;
                } else {
                    cd2._setF(var39, cdBaseFps, false);
                    var15 = false;
                }
                var56 = !var15;
            } else {
                var56 = false;
            }
            if (var56) {
                var power2: Dynamic = this.power;
                var var24: LevelMap = (this._level == null ? null : this._level.map);
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, var24.mobDmgTier);
                atk.addTag(7);
                tool.atk.AttackUtils.hit(atk, e1);
                this.onHit(e1, atk);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var scytheFx2: HSprite = this.scytheFx;
        scytheFx2.posChanged = true;
        var var4: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        scytheFx2.x = var4;
        scytheFx2.posChanged = true;
        var var15: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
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
                        var var11: Float;
                        if (dmgArea2.relativeTo == null) {
                            var11 = dmgArea2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = dmgArea2.relativeTo;
                            var11 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                        }
                        var var15: Bool;
                        if (var11 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var59: Float;
                            if (dmgArea2.relativeTo == null) {
                                var59 = dmgArea2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = dmgArea2.relativeTo;
                                var59 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                            }
                            var15 = var59 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var15 = false;
                        }
                        var var19: Bool;
                        if (var15) {
                            var var90: Float;
                            if (dmgArea2.relativeTo == null) {
                                var90 = dmgArea2.y;
                            } else {
                                if (dmgArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = dmgArea2.relativeTo;
                                    var90 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = dmgArea2.relativeTo;
                                    var90 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dmgArea2.y;
                                }
                            }
                            var19 = var90 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        var var147: Float;
                        if (var19) {
                            if (dmgArea2.relativeTo == null) {
                                var147 = dmgArea2.y;
                            } else {
                                if (dmgArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = dmgArea2.relativeTo;
                                    var147 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = dmgArea2.relativeTo;
                                    var147 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dmgArea2.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return var147 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + dmgArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    }
                    var var209: Float;
                    if (dmgArea2.relativeTo == null) {
                        var209 = dmgArea2.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = dmgArea2.relativeTo;
                        var209 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var var260: Bool;
                    if (var209 >= (e.cx + e.xr) * 24.0 - e.radius - dmgArea2.widPx * 0.5) {
                        var var235: Float;
                        if (dmgArea2.relativeTo == null) {
                            var235 = dmgArea2.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = dmgArea2.relativeTo;
                            var235 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                        }
                        var260 = var235 < (e.cx + e.xr) * 24.0 + e.radius + dmgArea2.widPx * 0.5;
                    } else {
                        var260 = false;
                    }
                    var var315: Bool;
                    if (var260) {
                        var var262: Float;
                        if (dmgArea2.relativeTo == null) {
                            var262 = dmgArea2.y;
                        } else {
                            if (dmgArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = dmgArea2.relativeTo;
                                var262 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = dmgArea2.relativeTo;
                                var262 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dmgArea2.y;
                            }
                        }
                        var315 = var262 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - dmgArea2.heiPx * 0.5;
                    } else {
                        var315 = false;
                    }
                    var var317: Float;
                    if (var315) {
                        if (dmgArea2.relativeTo == null) {
                            var317 = dmgArea2.y;
                        } else {
                            if (dmgArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = dmgArea2.relativeTo;
                                var317 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                            } else {
                                var relativeTo13: Entity;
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
                    var var10: Float;
                    if (dmgArea2.relativeTo == null) {
                        var10 = dmgArea2.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = dmgArea2.relativeTo;
                        var10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var var390: Float;
                    if (dmgArea2.relativeTo == null) {
                        var390 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = dmgArea2.relativeTo;
                            var390 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = dmgArea2.relativeTo;
                            var390 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dmgArea2.y;
                        }
                    }
                    var var432: Float;
                    var432 = (e.cx + e.xr) * 24.0;
                    var var442: Float;
                    var442 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    return (var10 - var432) * (var10 - var432) + (var390 - var442) * (var390 - var442) <= (dmgArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (dmgArea2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                }
                var var470: Float;
                if (dmgArea2.relativeTo == null) {
                    var470 = dmgArea2.x;
                } else {
                    var relativeTo17: Entity;
                    relativeTo17 = dmgArea2.relativeTo;
                    var470 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                }
                var var528: Bool;
                if ((e.cx + e.xr) * 24.0 >= var470 - dmgArea2.widPx * 0.5 - e.radius * 0.75) {
                    var var500: Float;
                    if (dmgArea2.relativeTo == null) {
                        var500 = dmgArea2.x;
                    } else {
                        var relativeTo18: Entity;
                        relativeTo18 = dmgArea2.relativeTo;
                        var500 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dmgArea2.x * dmgArea2.relativeTo.dir;
                    }
                    var528 = (e.cx + e.xr) * 24.0 < var500 + dmgArea2.widPx * 0.5 + e.radius * 0.75;
                } else {
                    var528 = false;
                }
                var var586: Bool;
                if (var528) {
                    var var531: Float;
                    if (dmgArea2.relativeTo == null) {
                        var531 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo19: Entity;
                            relativeTo19 = dmgArea2.relativeTo;
                            var531 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            var relativeTo20: Entity;
                            relativeTo20 = dmgArea2.relativeTo;
                            var531 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dmgArea2.y;
                        }
                    }
                    var586 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var531 - dmgArea2.heiPx * 0.5 - e.radius * 0.75;
                } else {
                    var586 = false;
                }
                var var589: Float;
                if (var586) {
                    if (dmgArea2.relativeTo == null) {
                        var589 = dmgArea2.y;
                    } else {
                        if (dmgArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo21: Entity;
                            relativeTo21 = dmgArea2.relativeTo;
                            var589 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dmgArea2.relativeTo.hei * 0.5 + dmgArea2.y;
                        } else {
                            var relativeTo22: Entity;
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
